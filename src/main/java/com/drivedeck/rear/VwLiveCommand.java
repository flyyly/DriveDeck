package com.drivedeck.rear;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.UiAutomation;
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
            AccessibilityNodeInfo root=(AccessibilityNodeInfo)rootMethod.invoke(null,automation,Integer.parseInt(args[1]),"com.dssomobile.oneApp");if(readOnly){JSONObject data=new JSONObject();JSONObject actions=new JSONObject();scan(root,data,actions,0);data.put("actions",actions);System.out.println("OK:"+data.toString());status=0;return;}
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
            if(value.startsWith("车内温度")){int count=0;for(int i=0;i<node.getChildCount();i++){AccessibilityNodeInfo child=node.getChild(i);if(child!=null&&child.isVisibleToUser()&&child.isClickable()&&child.isEnabled()&&"android.widget.ImageView".contentEquals(String.valueOf(child.getClassName())))count++;}actions.put("air",count==1);}
        }
        for(int i=0;i<node.getChildCount();i++)scan(node.getChild(i),data,actions,depth+1);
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
