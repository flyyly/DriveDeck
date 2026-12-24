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
import java.util.LinkedHashMap;
import java.util.Map;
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

    private static final String PACKAGE="com.dssomobile.oneApp";
    private static final Map<String,String> CONTROL_IDS=new LinkedHashMap<>();
    private static final Map<String,String> CONTROL_LABELS=new LinkedHashMap<>();
    static {
        CONTROL_IDS.put("lock","CarControlSwitchComponent_door");CONTROL_LABELS.put("lock","车锁");
        CONTROL_IDS.put("window","CarControlSwitchComponent_window");CONTROL_LABELS.put("window","车窗");
        CONTROL_IDS.put("trunk","CarControlSwitchComponent_trunk");CONTROL_LABELS.put("trunk","后备箱");
        CONTROL_IDS.put("find","CarControlSwitchComponent_honk");CONTROL_LABELS.put("find","鸣笛");
        CONTROL_IDS.put("flash","CarControlSwitchComponent_flash");CONTROL_LABELS.put("flash","闪灯");
    }

    private static void worker(String[] args){
        UiAutomation automation=null;HandlerThread thread=new HandlerThread("deck-action");int status=1;
        try{
            thread.start();Class<?> dump=Class.forName("com.drivedeck.rear.UiDump");
            Method connect=dump.getDeclaredMethod("connect",android.os.Looper.class);connect.setAccessible(true);
            automation=(UiAutomation)connect.invoke(null,thread.getLooper());
            AccessibilityServiceInfo info=automation.getServiceInfo();info.flags|=82;automation.setServiceInfo(info);
            Class<?> snap=Class.forName("com.drivedeck.rear.DebugSnapshot");
            Method method=snap.getDeclaredMethod("root",UiAutomation.class,int.class,String.class);method.setAccessible(true);
            int display=Integer.parseInt(args[1]);
            Session session=new Session(automation,method,display);
            JSONObject result;
            switch(args[0]){
                case "vw-read": result=read(session,args.length>2&&"climate".equals(args[2]));break;
                case "vw-action": result=action(session,args[2]);break;
                case "vw-confirm": result=officialSafety(session,true);break;
                case "vw-cancel": result=officialSafety(session,false);break;
                default: throw new IllegalArgumentException("unsupported");
            }
            System.out.println("OK:"+result);status=0;
        }catch(Throwable e){System.out.println("FAIL:not_available");}
        finally{
            if(automation!=null)try{UiAutomation.class.getMethod("disconnect").invoke(automation);}catch(Throwable ignored){}
            thread.quitSafely();System.out.flush();System.exit(status);
        }
    }

    private static final class Session {
        final UiAutomation automation;final Method method;final int display;
        Session(UiAutomation automation,Method method,int display){this.automation=automation;this.method=method;this.display=display;}
        AccessibilityNodeInfo root()throws Exception{
            return (AccessibilityNodeInfo)method.invoke(null,automation,display,PACKAGE);
        }
        boolean tap(AccessibilityNodeInfo target)throws Exception{
            if(display<=1||target==null||!target.isVisibleToUser()||!target.isClickable()||!PACKAGE.equals(String.valueOf(target.getPackageName())))return false;
            Rect bounds=new Rect();target.getBoundsInScreen(bounds);
            if(bounds.width()<24||bounds.height()<24)return false;
            // Normal touchscreen input lets the OEM app handle its own authorization and interlocks.
            int x=bounds.centerX(),y=bounds.centerY();
            if("android.widget.CheckBox".equals(String.valueOf(target.getClassName()))){y=bounds.top+Math.min(bounds.height()/2,bounds.width()/2);}
            if(label(target).startsWith("充电中心")){x=bounds.left+bounds.width()/3;y=bounds.top+Math.min(45,bounds.height()/3);}
            return new ProcessBuilder("input","-d",Integer.toString(display),"tap",Integer.toString(x),Integer.toString(y)).start().waitFor()==0;
        }
        void back()throws Exception{
            if(display>1)new ProcessBuilder("input","-d",Integer.toString(display),"keyevent","4").start().waitFor();
        }
        boolean scroll(AccessibilityNodeInfo root,boolean down)throws Exception{
            if(display<=1||root==null||!mainPage(root))return false;
            Rect b=new Rect();root.getBoundsInScreen(b);if(b.width()<200||b.height()<400)return false;
            int x=b.centerX(),from=b.top+(int)(b.height()*(down?.79f:.32f)),to=b.top+(int)(b.height()*(down?.58f:.62f));
            return new ProcessBuilder("input","-d",Integer.toString(display),"swipe",Integer.toString(x),Integer.toString(from),Integer.toString(x),Integer.toString(to),"380").start().waitFor()==0;
        }
    }

    private static JSONObject read(Session session,boolean detail)throws Exception{
        JSONObject data=new JSONObject(),actions=new JSONObject();
        AccessibilityNodeInfo root=session.root();scan(root,data,actions,0);
        if(session.display>1&&mainPage(root)){
            AccessibilityNodeInfo card=climateCard(root);
            // Vehicle-state banners can push the power button below the viewport.
            // When the user is already below the control area, return toward the controls.
            for(int attempt=0;attempt<2&&(card==null||powerButton(card)==null);attempt++){
                if(!session.scroll(root,climateBelow(root,card)))break;
                SystemClock.sleep(650);root=session.root();
                if(!mainPage(root))break;
                scan(root,data,actions,0);card=climateCard(root);
            }
            if(card!=null&&powerButton(card)!=null){
                String power=powerState(card);data.put("climatePower",power);
                Float cabin=temperature(label(card)),target=targetTemperature(card);
                if(target!=null)data.put("targetTemp",target);
                if(cabin!=null)data.put("cabinTemp",cabin);
                if("on".equals(power)&&data.optString("climate").isEmpty()&&detail){
                    String mode=detailMode(session.automation,session.method,session.display,card);
                    if(!mode.isEmpty())data.put("climate",mode);
                }
            }
        }
        data.put("actions",actions);return data;
    }

    private static boolean climateBelow(AccessibilityNodeInfo root,AccessibilityNodeInfo card){
        if(card!=null){
            Rect bounds=new Rect(),screen=new Rect();card.getBoundsInScreen(bounds);root.getBoundsInScreen(screen);
            return bounds.centerY()>screen.top+screen.height()*.48f;
        }
        return findId(root,CONTROL_IDS.get("lock"),0)!=null;
    }

    private static boolean mainPage(AccessibilityNodeInfo root){
        if(root==null)return false;
        if(findId(root,"_CarMileagePowerState_cruisingRange",0)!=null)return true;
        if(findId(root,CONTROL_IDS.get("lock"),0)!=null)return true;
        return findDescription(root,"剩余电量",false,0)!=null;
    }

    /** Flutter marks these checkboxes disabled even while their normal touchscreen handlers work.
        Match the exact visible ID, class, and label; the OEM still decides whether to act. */
    private static boolean shortcut(AccessibilityNodeInfo node,String key){
        return node!=null&&node.isVisibleToUser()&&node.isClickable()
                &&PACKAGE.equals(String.valueOf(node.getPackageName()))
                &&"android.widget.CheckBox".equals(String.valueOf(node.getClassName()))
                &&CONTROL_IDS.get(key).equals(node.getViewIdResourceName())
                &&CONTROL_LABELS.get(key).equals(label(node));
    }

    private static void scan(AccessibilityNodeInfo node,JSONObject data,JSONObject actions,int depth)throws Exception{
        if(node==null||depth>60||!node.isVisibleToUser())return;
        if(PACKAGE.equals(String.valueOf(node.getPackageName()))){
            String id=String.valueOf(node.getViewIdResourceName()),value=label(node);
            if(id.equals("_CarMileagePowerState_cruisingRange")&&value.matches("[0-9]{1,4}"))data.put("range",value);
            if(id.equals("_CarMileagePowerState_unit")&&value.length()<6)data.put("unit",value);
            if(id.equals("_CarMileagePowerState_soc")){Matcher m=Pattern.compile("(?:100|[0-9]{1,2})\\s*[%％]").matcher(value);if(m.find())data.put("battery",m.group());}
            // The collapsed scroll header exposes the same real readings in a combined description.
            Matcher compact=Pattern.compile("^\\s*([0-9]{1,4})\\s*km\\s*剩余电量\\s*((?:100|[0-9]{1,2})\\s*[%％])",Pattern.CASE_INSENSITIVE).matcher(value);
            if(compact.find()){data.put("range",compact.group(1));data.put("unit","km");data.put("battery",compact.group(2));}
            for(String key:CONTROL_IDS.keySet())if(CONTROL_IDS.get(key).equals(id)){
                boolean visible=shortcut(node,key);actions.put(key,visible);
                if("lock".equals(key)){actions.put("unlock",visible);if(visible)data.put("doorUnlocked",node.isChecked());}
                if("window".equals(key)&&visible)data.put("windowOpen",node.isChecked());
                if("trunk".equals(key)&&visible)data.put("trunkOpen",node.isChecked());
            }
            if(value.startsWith("车内温度")){
                String mode=climateMode(node,0);if(!mode.isEmpty())data.put("climate",mode);
                actions.put("air",powerButton(node)!=null);
            }
            if(value.startsWith("充电中心")&&node.isClickable()&&node.isEnabled())actions.put("charge",true);
        }
        for(int i=0;i<node.getChildCount();i++)scan(node.getChild(i),data,actions,depth+1);
    }

    private static Float temperature(String label){
        Matcher m=TEMP.matcher(label);return m.find()?Float.parseFloat(m.group(1)):null;
    }
    private static final Pattern TEMP=Pattern.compile("(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:℃|°C)");
    private static Float targetTemperature(AccessibilityNodeInfo card){
        for(int i=0;i<card.getChildCount();i++){
            AccessibilityNodeInfo child=card.getChild(i);if(child==null)continue;
            String value=label(child).trim();Matcher m=TEMP.matcher(value);
            if(m.matches())return Float.parseFloat(m.group(1));
        }
        return null;
    }

    private static AccessibilityNodeInfo climateCard(AccessibilityNodeInfo root){
        List<AccessibilityNodeInfo> cards=new ArrayList<>();climateCards(root,cards,0);return cards.size()==1?cards.get(0):null;
    }
    private static AccessibilityNodeInfo powerButton(AccessibilityNodeInfo card){
        if(card==null)return null;
        AccessibilityNodeInfo found=null;
        for(int i=0;i<card.getChildCount();i++){
            AccessibilityNodeInfo child=card.getChild(i);
            if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".equals(String.valueOf(child.getClassName()))&&PACKAGE.equals(String.valueOf(child.getPackageName()))){
                Rect b=new Rect();child.getBoundsInScreen(b);
                if(b.width()<24||b.height()<24)continue;
                if(found!=null)return null;found=child;
            }
        }
        return found;
    }

    private static AccessibilityNodeInfo findDescription(AccessibilityNodeInfo node,String value,boolean exact,int depth){
        if(node==null||depth>60||!node.isVisibleToUser())return null;
        String text=label(node);
        if(PACKAGE.equals(String.valueOf(node.getPackageName()))&&(exact?value.equals(text):text.contains(value)))return node;
        for(int i=0;i<node.getChildCount();i++){AccessibilityNodeInfo found=findDescription(node.getChild(i),value,exact,depth+1);if(found!=null)return found;}
        return null;
    }

    private static AccessibilityNodeInfo exactButton(AccessibilityNodeInfo root,String title){
        AccessibilityNodeInfo node=findDescription(root,title,true,0);
        return node!=null&&node.isEnabled()&&node.isClickable()?node:null;
    }
    private static JSONObject result(String state,String message)throws Exception{
        return new JSONObject().put("status",state).put("message",message);
    }

    private static AccessibilityNodeInfo locate(Session session,String key)throws Exception{
        AccessibilityNodeInfo root=session.root();
        if(!mainPage(root))return null;
        for(int i=0;i<7;i++){
            AccessibilityNodeInfo target;
            if("air".equals(key))target=powerButton(climateCard(root));
            else if("charge".equals(key)){
                target=findDescription(root,"充电中心",false,0);
                if(target!=null&&(!target.isClickable()||!target.isEnabled()))target=null;
            }else{
                String mapped="unlock".equals(key)?"lock":key;
                target=findId(root,CONTROL_IDS.get(mapped),0);
                if(!shortcut(target,mapped))target=null;
            }
            boolean down=("air".equals(key)||"charge".equals(key))&&climateBelow(root,climateCard(root));
            if(target!=null){
                Rect b=new Rect(),screen=new Rect();target.getBoundsInScreen(b);root.getBoundsInScreen(screen);
                int safeTop=screen.top+Math.round(screen.height()*.15f),safeBottom=screen.bottom-Math.round(screen.height()*.085f);
                if(b.height()>=35&&b.width()>=35&&b.top>=safeTop&&b.bottom<=safeBottom)return target;
                down=b.top>=safeTop;
            }
            if(!session.scroll(root,down))return null;
            SystemClock.sleep(650);root=session.root();
            if(!mainPage(root))return null;
        }
        return null;
    }

    private static JSONObject action(Session session,String key)throws Exception{
        if(session.display<=1)return result("unavailable","车控后台尚未连接");
        if(!CONTROL_IDS.containsKey(key)&&!"unlock".equals(key)&&!"air".equals(key)&&!"charge".equals(key))return result("unavailable","官方 App 未提供此功能");
        AccessibilityNodeInfo target;
        try{target=locate(session,key);}
        catch(Exception noRoot){return result("not_ready","官方车辆页尚未连接");}
        if(target==null)return result("unavailable","请先打开官方车辆页");
        boolean before=target.isChecked();
        boolean unlocking=("lock".equals(key)||"unlock".equals(key))&&!before;
        if("unlock".equals(key)&&target.isChecked())return result("already","车辆已解锁");
        if("charge".equals(key))return charge(session,target);
        if(!session.tap(target))return result("unavailable","官方车控控件当前无法操作");
        if(unlocking){
            for(int i=0;i<8;i++){
                SystemClock.sleep(150);AccessibilityNodeInfo root=session.root();
                if(findDescription(root,"远程解锁，是否同时启动车辆？",true,0)!=null){
                    AccessibilityNodeInfo only=exactButton(root,"仅解锁");
                    if(only!=null&&session.tap(only))return receipt(session,"unlock",before);
                    return result("unavailable","请在官方 App 完成解锁操作");
                }
                String feedback=feedback(root,"unlock");
                if(!feedback.isEmpty())return result(feedback.contains("失败")?"failed":"success",feedback);
            }
        }
        return receipt(session,key,before);
    }

    private static final String[] SAFETY_PROMPTS={"请确认周边安全，是否开启？","请确认周边安全，是否关闭？"};
    private static String safetyPrompt(AccessibilityNodeInfo root){
        for(String prompt:SAFETY_PROMPTS)if(findDescription(root,prompt,true,0)!=null)return prompt;
        return "";
    }

    private static JSONObject officialSafety(Session session,boolean confirm)throws Exception{
        if(session.display<=1)return result("unavailable","官方车控连接已失效");
        AccessibilityNodeInfo root=session.root();
        String prompt=safetyPrompt(root);
        if(prompt.isEmpty())return result("unavailable","官方安全提示已失效");
        AccessibilityNodeInfo button=exactButton(root,confirm?"确认":"取消");
        if(button==null||!session.tap(button))return result("unavailable","官方安全提示当前不可操作");
        if(confirm){SystemClock.sleep(300);return receipt(session,"trunk",prompt.contains("关闭"));}
        return result("cancelled","已取消");
    }

    private static JSONObject receipt(Session session,String key,Boolean before)throws Exception{
        for(int i=0;i<30;i++){
            SystemClock.sleep(180);AccessibilityNodeInfo root=session.root();
            String safety=safetyPrompt(root);if(!safety.isEmpty())return result("confirm",safety);
            String message=feedback(root,key);
            if(!message.isEmpty())return result(message.contains("失败")||message.contains("无法")||message.contains("超时")?"failed":"success",message);
            if(findDescription(root,"操作密码",false,0)!=null||findDescription(root,"请输入密码",false,0)!=null)return result("authorization","请在官方 App 完成安全验证");
            if(before!=null&&("lock".equals(key)||"unlock".equals(key)||"window".equals(key)||"trunk".equals(key))){
                String mapped="unlock".equals(key)?"lock":key;
                AccessibilityNodeInfo control=findId(root,CONTROL_IDS.get(mapped),0);
                if(shortcut(control,mapped)&&control.isChecked()!=before){
                    if("window".equals(key))return result("success",control.isChecked()?"车窗已开启通风":"车窗已关闭");
                    if("trunk".equals(key))return result("success",control.isChecked()?"后备箱已开启":"后备箱已关闭");
                    return result("success",control.isChecked()?"车辆解锁成功":"车辆上锁成功");
                }
            }
        }
        return result("submitted","已提交官方车控，等待车辆反馈");
    }

    private static String feedback(AccessibilityNodeInfo root,String key){
        if(root==null)return "";
        String[] terms;
        switch(key){
            case "lock":case "unlock":terms=new String[]{"车辆解锁成功","车辆上锁成功","车辆解锁失败","车辆上锁失败"};break;
            case "air":terms=new String[]{"空调已开启","空调已关闭","空调开启失败","空调关闭失败"};break;
            case "window":terms=new String[]{"车窗已开启通风","车窗已关闭","车窗开启失败","车窗关闭失败","车窗关闭成功"};break;
            case "trunk":terms=new String[]{"后备箱已开启","后备箱已关闭","后备箱开启成功","后备箱关闭成功","后备箱开启失败","后备箱关闭失败","后备箱控制失败","后备箱已解锁","后备箱解锁成功","后备箱解锁失败"};break;
            case "find":terms=new String[]{"鸣笛成功","车辆鸣笛成功","鸣笛失败","车辆鸣笛失败","车辆已鸣笛","鸣笛已开启","寻车成功"};break;
            case "flash":terms=new String[]{"闪灯成功","车辆闪灯成功","闪灯失败","车辆闪灯失败","车辆已闪灯","闪灯已开启"};break;
            case "charge":terms=new String[]{"充电已开启","充电已停止","充电开启失败","充电停止失败"};break;
            default:return "";
        }
        for(String term:terms)if(findDescription(root,term,true,0)!=null)return term;
        return officialFeedback(root,key,0);
    }

    private static String officialFeedback(AccessibilityNodeInfo node,String key,int depth){
        if(node==null||depth>60||!node.isVisibleToUser())return "";
        String value=label(node).trim();
        String subject="air".equals(key)?"空调":"charge".equals(key)?"充电":("lock".equals(key)||"unlock".equals(key))?"车辆":CONTROL_LABELS.get(key);
        if(subject!=null&&value.length()<=45&&value.contains(subject)&&
                (value.contains("成功")||value.contains("失败")||value.contains("已启动")||value.contains("已停止")||value.contains("无法")||value.contains("超时")))return value;
        for(int i=0;i<node.getChildCount();i++){String found=officialFeedback(node.getChild(i),key,depth+1);if(!found.isEmpty())return found;}
        return "";
    }

    private static JSONObject charge(Session session,AccessibilityNodeInfo card)throws Exception{
        if(!session.tap(card))return result("unavailable","无法打开官方充电中心");
        int pages=1;
        try{
            for(int i=0;i<10;i++){
                SystemClock.sleep(180);AccessibilityNodeInfo root=session.root();
                AccessibilityNodeInfo manager=exactButton(root,"充电管理");
                if(manager==null)continue;
                if(!session.tap(manager))return result("unavailable","无法打开官方充电管理");
                pages=2;break;
            }
            if(pages!=2)return result("unavailable","官方充电管理当前无法打开");
            for(int i=0;i<10;i++){
                SystemClock.sleep(180);AccessibilityNodeInfo root=session.root();
                if(findDescription(root,"充电管理",true,0)==null)continue;
                AccessibilityNodeInfo button=exactButton(root,"开始充电");
                if(button==null)button=exactButton(root,"停止充电");
                if(button!=null&&session.tap(button))return receipt(session,"charge",null);
                if(findDescription(root,"充电限值",false,0)!=null)return result("unavailable","官方未提供充电启停按钮，请检查车辆是否接入充电桩");
            }
            return result("unavailable","官方充电管理当前未提供启停操作");
        }finally{
            for(int i=0;i<pages;i++){session.back();SystemClock.sleep(180);}
        }
    }

    private static String label(AccessibilityNodeInfo node){
        CharSequence text=node.getText(),desc=node.getContentDescription();
        if(text!=null&&text.length()>0)return text.toString();
        return desc==null?"":desc.toString();
    }

    private static void climateCards(AccessibilityNodeInfo node,List<AccessibilityNodeInfo> cards,int depth){
        if(node==null||depth>60||!node.isVisibleToUser())return;
        if(PACKAGE.equals(String.valueOf(node.getPackageName()))&&label(node).startsWith("车内温度")&&node.isClickable()&&node.isEnabled()){
            cards.add(node);return;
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
}
