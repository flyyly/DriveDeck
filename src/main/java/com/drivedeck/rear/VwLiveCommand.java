package com.drivedeck.rear;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.UiAutomation;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import android.os.HandlerThread;
import android.view.accessibility.AccessibilityNodeInfo;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;
import java.util.regex.Pattern;
import java.util.regex.Matcher;

/** Shell-side entry point. Re-resolves the exact enabled OEM control before requesting a click. */
public final class VwLiveCommand {
    public static void run(String[] args){
        if(android.os.Looper.getMainLooper()==null)android.os.Looper.prepareMainLooper();
        new Thread(()->worker(args),"deck-shell-ui").start();
        android.os.Looper.loop();
    }

    private static void worker(String[] args){
        UiAutomation automation=null;HandlerThread thread=new HandlerThread("deck-action");int status=1;
        try{
            boolean readOnly="vw-read".equals(args[0]);String key=readOnly?"read":args[2],id;
            switch(key){case "read":id="read";break;case "air":id="climate_power";break;case "lock":id="CarControlSwitchComponent_door";break;case "window":id="CarControlSwitchComponent_window";break;case "trunk":id="CarControlSwitchComponent_trunk";break;case "find":id="CarControlSwitchComponent_honk";break;case "flash":id="CarControlSwitchComponent_flash";break;default:throw new IllegalArgumentException("unsupported");}
            thread.start();Class<?> dump=Class.forName("com.drivedeck.rear.UiDump");Method connect=dump.getDeclaredMethod("connect",android.os.Looper.class);connect.setAccessible(true);automation=(UiAutomation)connect.invoke(null,thread.getLooper());
            AccessibilityServiceInfo info=automation.getServiceInfo();info.flags|=82;automation.setServiceInfo(info);
            Class<?> snap=Class.forName("com.drivedeck.rear.DebugSnapshot");Method rootMethod=snap.getDeclaredMethod("root",UiAutomation.class,int.class,String.class);rootMethod.setAccessible(true);
            int display=Integer.parseInt(args[1]);
            AccessibilityNodeInfo root=(AccessibilityNodeInfo)rootMethod.invoke(null,automation,display,"com.dssomobile.oneApp");
            if(readOnly){
                JSONObject data=new JSONObject(),actions=new JSONObject();
                scan(root,data,actions,0);
                if(display>1&&actions.optBoolean("air")){
                    List<AccessibilityNodeInfo> cards=new ArrayList<>();
                    climateCards(root,cards,0);
                    if(cards.size()==1){
                        AccessibilityNodeInfo card=cards.get(0);
                        String power=powerState(card);
                        data.put("climatePower",power);
                        if("on".equals(power)&&data.optString("climate").isEmpty()&&args.length>2&&"climate".equals(args[2])){
                            String mode=detailMode(automation,rootMethod,display,card);
                            if(!mode.isEmpty())data.put("climate",mode);
                        }
                    }
                }
                data.put("actions",actions);System.out.println("OK:"+data.toString());status=0;return;
            }
            List<AccessibilityNodeInfo> matches=new ArrayList<>();find(root,id,matches,0);
            if(matches.size()==1&&matches.get(0).performAction(AccessibilityNodeInfo.ACTION_CLICK)){System.out.println("OK:action");status=0;}else System.out.println("FAIL:not_available");
        }catch(Throwable e){System.out.println("FAIL:not_available");}finally{if(automation!=null)try{UiAutomation.class.getMethod("disconnect").invoke(automation);}catch(Throwable ignored){}thread.quitSafely();System.out.flush();System.exit(status);}
    }
    private static void scan(AccessibilityNodeInfo node,JSONObject data,JSONObject actions,int depth)throws Exception{
        if(node==null||depth>60||!node.isVisibleToUser())return;
        if("com.dssomobile.oneApp".contentEquals(String.valueOf(node.getPackageName()))){
            String id=String.valueOf(node.getViewIdResourceName());String value=node.getText()!=null?node.getText().toString():String.valueOf(node.getContentDescription());
            if(id.equals("_CarMileagePowerState_cruisingRange")&&value.matches("[0-9]{1,4}"))data.put("range",value);
            if(id.equals("_CarMileagePowerState_unit")&&value.length()<6)data.put("unit",value);
            if(id.equals("_CarMileagePowerState_soc")){Matcher m=Pattern.compile("(?:100|[0-9]{1,2})\\s*[%％]").matcher(value);if(m.find())data.put("battery",m.group());}
            String key=null;switch(id){case "CarControlSwitchComponent_door":key="lock";break;case "CarControlSwitchComponent_window":key="window";break;case "CarControlSwitchComponent_trunk":key="trunk";break;case "CarControlSwitchComponent_honk":key="find";break;case "CarControlSwitchComponent_flash":key="flash";break;}
            if(key!=null)actions.put(key,node.isClickable()&&node.isEnabled());
            if(value.startsWith("车内温度")){
                String mode=climateMode(node,0);if(!mode.isEmpty())data.put("climate",mode);
                int count=0;for(int i=0;i<node.getChildCount();i++){AccessibilityNodeInfo child=node.getChild(i);if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".contentEquals(String.valueOf(child.getClassName())))count++;}actions.put("air",count==1);}
        }
        for(int i=0;i<node.getChildCount();i++)scan(node.getChild(i),data,actions,depth+1);
    }
    private static String label(AccessibilityNodeInfo node){
        CharSequence text=node.getText(),desc=node.getContentDescription();
        if(text!=null&&text.length()>0)return text.toString();
        return desc==null?"":desc.toString();
    }

    private static void climateCards(AccessibilityNodeInfo node,List<AccessibilityNodeInfo> cards,int depth){
        if(node==null||depth>60||!node.isVisibleToUser())return;
        if("com.dssomobile.oneApp".equals(String.valueOf(node.getPackageName()))&&label(node).startsWith("车内温度")&&node.isClickable()&&node.isEnabled()){
            int controls=0;
            for(int i=0;i<node.getChildCount();i++){
                AccessibilityNodeInfo child=node.getChild(i);
                if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".equals(String.valueOf(child.getClassName())))controls++;
            }
            if(controls==1){cards.add(node);return;}
        }
        for(int i=0;i<node.getChildCount();i++)climateCards(node.getChild(i),cards,depth+1);
    }

    /** Capture only the dedicated official-app display and inspect its power icon crop. */
    private static String powerState(AccessibilityNodeInfo card){
        Bitmap screenshot=null;
        try{
            Rect bounds=new Rect();
            for(int i=0;i<card.getChildCount();i++){
                AccessibilityNodeInfo child=card.getChild(i);
                if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".equals(String.valueOf(child.getClassName()))){
                    child.getBoundsInScreen(bounds);break;
                }
            }
            if(bounds.isEmpty())return "unknown";
            Process list=new ProcessBuilder("dumpsys","SurfaceFlinger","--display-id").redirectErrorStream(true).start();
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();
            try(InputStream input=list.getInputStream()){
                byte[] buffer=new byte[2048];int n;
                while((n=input.read(buffer))!=-1){bytes.write(buffer,0,n);if(bytes.size()>65536)break;}
            }
            if(list.waitFor()!=0)return "unknown";
            String displays=new String(bytes.toByteArray(),StandardCharsets.UTF_8);
            Matcher match=Pattern.compile("(?m)^Display ([0-9]+) \\(Virtual display\\): displayName=\"DriveDeckWaker\"\\s*$").matcher(displays);
            if(!match.find())return "unknown";
            String token=match.group(1);if(match.find())return "unknown";
            Process cap=new ProcessBuilder("screencap","-d",token,"-p").start();
            try(InputStream input=cap.getInputStream()){screenshot=BitmapFactory.decodeStream(input);}
            if(cap.waitFor()!=0||screenshot==null)return "unknown";
            if(!bounds.intersect(0,0,screenshot.getWidth(),screenshot.getHeight()))return "unknown";
            int white=0,gold=0;
            for(int y=bounds.top;y<bounds.bottom;y++){
                for(int x=bounds.left;x<bounds.right;x++){
                    int pixel=screenshot.getPixel(x,y);
                    int r=(pixel>>16)&255,g=(pixel>>8)&255,b=pixel&255;
                    if(r>170&&g>130&&b<175&&r-b>45&&g-b>25)gold++;
                    if(Math.min(r,Math.min(g,b))>175&&Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<35)white++;
                }
            }
            int minimum=Math.max(12,bounds.width()*bounds.height()/180);
            if(gold>=minimum&&gold>white*2)return "on";
            if(white>=minimum&&white>gold*2)return "off";
        }catch(Exception ignored){}finally{if(screenshot!=null)screenshot.recycle();}
        return "unknown";
    }

    private static AccessibilityNodeInfo findId(AccessibilityNodeInfo node,String id,int depth){
        if(node==null||depth>60||!node.isVisibleToUser())return null;
        if(id.equals(node.getViewIdResourceName()))return node;
        for(int i=0;i<node.getChildCount();i++){
            AccessibilityNodeInfo found=findId(node.getChild(i),id,depth+1);if(found!=null)return found;
        }
        return null;
    }

    private static void collectTemperatures(AccessibilityNodeInfo node,List<Float> target,int depth){
        if(node==null||depth>40||!node.isVisibleToUser())return;
        Matcher matcher=Pattern.compile("^\\s*(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:℃|°C)\\s*$").matcher(label(node));
        if(matcher.matches())target.add(Float.parseFloat(matcher.group(1)));
        for(int i=0;i<node.getChildCount();i++)collectTemperatures(node.getChild(i),target,depth+1);
    }

    /** Opening the climate card itself is read-only. Its child power control is never touched here. */
    private static String detailMode(UiAutomation automation,Method rootMethod,int display,AccessibilityNodeInfo card){
        boolean opened=false;
        try{
            Matcher temp=Pattern.compile("(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:℃|°C)").matcher(label(card));
            Float cabin=temp.find()?Float.parseFloat(temp.group(1)):null;
            opened=card.performAction(AccessibilityNodeInfo.ACTION_CLICK);
            if(!opened)return "";
            for(int attempt=0;attempt<6;attempt++){
                SystemClock.sleep(160);
                AccessibilityNodeInfo detail=(AccessibilityNodeInfo)rootMethod.invoke(null,automation,display,"com.dssomobile.oneApp");
                AccessibilityNodeInfo warm=findId(detail,"_CarHvacModeState__quickWarm",0),cool=findId(detail,"_CarHvacModeState__quickCool",0);
                if(warm==null||cool==null)continue;
                if(warm.isChecked()&&!cool.isChecked())return "heat";
                if(cool.isChecked()&&!warm.isChecked())return "cool";
                List<Float> target=new ArrayList<>();collectTemperatures(detail,target,0);
                if(cabin!=null&&target.size()==1){
                    float difference=target.get(0)-cabin;
                    if(difference>0.5f)return "heat";
                    if(difference<-0.5f)return "cool";
                }
                return "";
            }
        }catch(Exception ignored){}finally{
            if(opened)try{
                // Back is directed exclusively to the dedicated background display.
                new ProcessBuilder("input","-d",Integer.toString(display),"keyevent","4").start().waitFor();
            }catch(Exception ignored){}
        }
        return "";
    }

    private static String climateMode(AccessibilityNodeInfo node,int depth){
        if(node==null||depth>8||!node.isVisibleToUser())return "";
        String label=String.valueOf(node.getText())+" "+String.valueOf(node.getContentDescription())+" "+String.valueOf(node.getStateDescription());
        String mode=VwLiveBridge.climateMode(label);
        if(!mode.isEmpty())return mode;
        for(int i=0;i<node.getChildCount();i++){
            mode=climateMode(node.getChild(i),depth+1);
            if(!mode.isEmpty())return mode;
        }
        return "";
    }
    private static void find(AccessibilityNodeInfo node,String target,List<AccessibilityNodeInfo> result,int depth){
        if(node==null||depth>60||!node.isVisibleToUser()||result.size()>1)return;
        if("com.dssomobile.oneApp".contentEquals(String.valueOf(node.getPackageName()))&&target.equals(node.getViewIdResourceName())&&node.isEnabled()&&node.isClickable()){result.add(node);return;}
        if("climate_power".equals(target)&&node.isEnabled()){
            String desc=String.valueOf(node.getContentDescription()),text=String.valueOf(node.getText());
            if(desc.startsWith("车内温度")||text.startsWith("车内温度")){
                for(int i=0;i<node.getChildCount();i++){AccessibilityNodeInfo child=node.getChild(i);if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".contentEquals(String.valueOf(child.getClassName()))&&"com.dssomobile.oneApp".contentEquals(String.valueOf(child.getPackageName())))result.add(child);}
                return;
            }
        }
        for(int i=0;i<node.getChildCount();i++)find(node.getChild(i),target,result,depth+1);
    }
}
