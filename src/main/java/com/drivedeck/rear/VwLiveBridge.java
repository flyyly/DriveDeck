package com.drivedeck.rear;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.Toast;
import org.json.JSONArray;
import org.json.JSONObject;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import java.util.function.Consumer;

/** Reads the OEM vehicle page using the existing authorized Shizuku UI service. No vehicle network API is used. */
final class VwLiveBridge {
    private static final String PACKAGE=VwWidgetAdapter.PACKAGE;
    private static volatile Snapshot snapshot;
    private static volatile boolean busy;
    private static final android.os.Handler MAIN=new android.os.Handler(android.os.Looper.getMainLooper());
    private static long lastRead,lastWake;
    private static final Map<String,String> ACTIONS=new HashMap<>();
    static {ACTIONS.put("lock","CarControlSwitchComponent_door");ACTIONS.put("window","CarControlSwitchComponent_window");ACTIONS.put("trunk","CarControlSwitchComponent_trunk");ACTIONS.put("find","CarControlSwitchComponent_honk");ACTIONS.put("flash","CarControlSwitchComponent_flash");}
    private static final class Snapshot {
        final int display;
        final JSONObject data;
        final Map<String,Boolean> available;
        final long time=SystemClock.elapsedRealtime();
        Snapshot(int display,JSONObject data,Map<String,Boolean> available){this.display=display;this.data=data;this.available=available;}
    }
    private VwLiveBridge(){}
    private static Object helper(Context context,String... args)throws Exception{
        Class<?> type=Class.forName("com.drivedeck.rear.Shizuku");Method m=type.getDeclaredMethod("helper",Context.class,String[].class);m.setAccessible(true);return m.invoke(null,context.getApplicationContext(),args);
    }
    private static String output(Object result)throws Exception{return (String)DriveDeckUi.field(result,"out");}
    private static boolean success(Object result)throws Exception{return ((Integer)DriveDeckUi.field(result,"code"))==0;}
    private static boolean isTarget(FrameLayout root){try{return PACKAGE.equals(DriveDeckUi.call(DriveDeckUi.field(root,"panel"),"castPackage",new Class<?>[0]));}catch(Exception e){return false;}}
    private static int display(Object panel){try{Object waker=DriveDeckUi.field(panel,"waker");Object display=DriveDeckUi.field(waker,"display");return display==null?-1:(Integer)DriveDeckUi.field(display,"id");}catch(Exception e){return -1;}}
    private static Snapshot read(Context context,int display)throws Exception{
        if(display<0)return null;
        Object result=helper(context,"vw-read",Integer.toString(display));if(!success(result)){Log.d("DriveDeckVW","read display "+display+" unavailable: "+DriveDeckUi.field(result,"code"));return null;}
        String value=output(result);int start=value.indexOf("OK:{");if(start<0)return null;
        JSONObject tree=new JSONObject(value.substring(start+3).trim());
        String range=tree.optString("range"),unit=tree.optString("unit","km"),battery=tree.optString("battery");
        Map<String,Boolean> available=new HashMap<>();JSONObject actions=tree.optJSONObject("actions");if(actions!=null){java.util.Iterator<String> keys=actions.keys();while(keys.hasNext()){String key=keys.next();available.put(key,actions.optBoolean(key));}}
        if(range.isEmpty()&&battery.isEmpty())return null;
        JSONArray facts=new JSONArray();if(!battery.isEmpty())facts.put(new JSONObject().put("name","电量").put("text",battery).put("icon","battery"));
        JSONObject resultData=new JSONObject().put("range",range).put("unit",unit).put("readings",facts).put("updated","");
        return new Snapshot(display,resultData,available);
    }
    static JSONObject data(FrameLayout root){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<60000?s.data:null;}
    static boolean available(FrameLayout root,String key){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<12000&&Boolean.TRUE.equals(s.available.get(key));}
    static void refresh(FrameLayout root){lastRead=0;poll(root);}
    static void poll(FrameLayout root){
        if(!isTarget(root)||busy||SystemClock.elapsedRealtime()-lastRead<5000)return;
        lastRead=SystemClock.elapsedRealtime();busy=true;
        new Thread(()->{
            Snapshot found=null;
            try{Object panel=DriveDeckUi.field(root,"panel");int hidden=display(panel);found=read(root.getContext(),hidden);if(found==null)found=read(root.getContext(),0);}catch(Exception error){Log.w("DriveDeckVW","read official vehicle screen",error);}
            final Snapshot reading=found;
            MAIN.post(()->{
                busy=false;if(!root.isAttachedToWindow()||!isTarget(root))return;
                if(reading!=null){snapshot=reading;Log.i("DriveDeckVW","official UI readings available; actions="+reading.available.keySet().size());DriveDeckUi.afterUpdate(root,null);}
                else if(SystemClock.elapsedRealtime()-lastWake>20000){lastWake=SystemClock.elapsedRealtime();try{Object panel=DriveDeckUi.field(root,"panel"),waker=DriveDeckUi.field(panel,"waker");DriveDeckUi.call(waker,"wake",new Class<?>[]{String.class,Consumer.class},PACKAGE,(Consumer<Boolean>)ok->{if(ok){lastRead=0;MAIN.postDelayed(()->{if(root.isAttachedToWindow())poll(root);},1500);}});}catch(Exception ex){Log.w("DriveDeckVW","prepare official background page",ex);}}
            });
        },"deck-car-read").start();
    }
    static void confirm(FrameLayout root,String key,String label){
        if(!available(root,key)){Toast.makeText(root.getContext(),"原车控车暂不可用",Toast.LENGTH_SHORT).show();return;}
        Activity activity=(Activity)root.getContext();new AlertDialog.Builder(activity).setTitle("确认"+label).setMessage("执行官方 App 的车辆控制操作？").setNegativeButton("取消",null).setPositiveButton("确认",(d,w)->{
            try{
                Object panel=DriveDeckUi.field(root,"panel");SharedPreferences prefs=(SharedPreferences)DriveDeckUi.field(panel,"prefs");Class<?> pinType=Class.forName("com.drivedeck.rear.PinPad");Method needed=pinType.getDeclaredMethod("needed",SharedPreferences.class);needed.setAccessible(true);
                if((Boolean)needed.invoke(null,prefs)){Object pin=DriveDeckUi.field(panel,"pinPad");if(pin==null)return;DriveDeckUi.call(pin,"ask",new Class<?>[]{Runnable.class},(Runnable)()->execute(root,key));}else execute(root,key);
            }catch(Exception error){Log.w("DriveDeckVW","control permission",error);}
        }).show();
    }
    private static void execute(FrameLayout root,String key){
        if(!available(root,key))return;
        Snapshot s=snapshot;new Thread(()->{
            boolean ok=false;try{Object result=helper(root.getContext(),"vw-action",Integer.toString(s.display),key);ok=success(result)&&output(result).contains("OK:action");}catch(Exception e){Log.w("DriveDeckVW","official vehicle control",e);}
            final boolean sent=ok;MAIN.post(()->{Toast.makeText(root.getContext(),sent?"已提交给官方车控，请留意原车确认或反馈":"官方车控当前不可执行",Toast.LENGTH_SHORT).show();lastRead=0;poll(root);});
        },"deck-car-action").start();
    }
}
