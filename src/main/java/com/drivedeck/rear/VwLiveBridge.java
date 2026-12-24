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
    private static volatile boolean busy, actionInProgress;
    private static final android.os.Handler MAIN=new android.os.Handler(android.os.Looper.getMainLooper());
    private static long lastRead,lastWake,lastClimateRead;
    private static final String[] SUPPORTED={"lock","unlock","window","trunk","find","flash","air","charge"};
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
        boolean detail=display>1&&SystemClock.elapsedRealtime()-lastClimateRead>=15000;
        Object result=detail?helper(context,"vw-read",Integer.toString(display),"climate"):helper(context,"vw-read",Integer.toString(display));if(!success(result)){Log.d("DriveDeckVW","read display "+display+" unavailable: "+DriveDeckUi.field(result,"code"));return null;}
        String value=output(result);int start=value.indexOf("OK:{");if(start<0)return null;
        JSONObject tree=new JSONObject(value.substring(start+3).trim());
        String range=tree.optString("range"),unit=tree.optString("unit","km"),battery=tree.optString("battery");
        Map<String,Boolean> available=new HashMap<>();JSONObject actions=tree.optJSONObject("actions");if(actions!=null){java.util.Iterator<String> keys=actions.keys();while(keys.hasNext()){String key=keys.next();available.put(key,actions.optBoolean(key));}}
        if(range.isEmpty()&&battery.isEmpty())return null;
        JSONArray facts=new JSONArray();if(!battery.isEmpty())facts.put(new JSONObject().put("name","电量").put("text",battery).put("icon","battery"));
        String mode=tree.optString("climate"),power=tree.optString("climatePower");
        Snapshot prior=snapshot;
        boolean sameSession=prior!=null&&prior.display==display;
        double target=tree.optDouble("targetTemp",Double.NaN),cabin=tree.optDouble("cabinTemp",Double.NaN);
        boolean targetChanged=sameSession&&tree.has("targetTemp")&&target!=prior.data.optDouble("targetTemp",Double.NaN);
        if("on".equals(power)){
            if(detail&&!mode.isEmpty())lastClimateRead=SystemClock.elapsedRealtime();
            else if(targetChanged)lastClimateRead=0;
            if(mode.isEmpty()&&!targetChanged&&sameSession&&SystemClock.elapsedRealtime()-lastClimateRead<15000)mode=prior.data.optString("climate");
            if(mode.isEmpty()&&Double.isFinite(target)&&Double.isFinite(cabin)){
                if(target-cabin>0.5)mode="heat";else if(cabin-target>0.5)mode="cool";
            }
        }else if("off".equals(power)){mode="";lastClimateRead=0;}
        else if(sameSession&&SystemClock.elapsedRealtime()-prior.time<12000){
            mode=prior.data.optString("climate");power=prior.data.optString("climatePower");
        }
        JSONObject resultData=new JSONObject().put("range",range).put("unit",unit).put("readings",facts).put("climate",mode).put("climatePower",power).put("updated","");
        for(String name:new String[]{"doorUnlocked","windowOpen","trunkOpen","targetTemp","cabinTemp"})if(tree.has(name))resultData.put(name,tree.get(name));
        return new Snapshot(display,resultData,available);
    }
    static JSONObject data(FrameLayout root){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<60000?s.data:null;}
    static boolean available(FrameLayout root,String key){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<12000&&Boolean.TRUE.equals(s.available.get(key));}
    static boolean supports(FrameLayout root,String key){
        if(!isTarget(root))return false;
        for(String supported:SUPPORTED)if(supported.equals(key))return true;
        return false;
    }
    static boolean unlocked(FrameLayout root){
        JSONObject data=data(root);return data!=null&&data.optBoolean("doorUnlocked");
    }
    static void refresh(FrameLayout root){lastRead=0;lastClimateRead=0;poll(root);}
    static void poll(FrameLayout root){
        if(!isTarget(root)||busy||actionInProgress||SystemClock.elapsedRealtime()-lastRead<5000)return;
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
    static String climate(FrameLayout root){
        JSONObject data=data(root);return data==null?"":data.optString("climate");
    }

    /** Only an explicit active mode can change the icon color. */
    static String climateMode(String value){
        if(value==null)return "";
        String label=value.toLowerCase(java.util.Locale.ROOT);
        if(label.contains("制冷中")||label.contains("正在制冷")||label.contains("冷风运行")||label.contains("cooling active")||label.contains("cooling on"))return "cool";
        if(label.contains("制热中")||label.contains("正在制热")||label.contains("暖风运行")||label.contains("预热中")||label.contains("heating active")||label.contains("heating on"))return "heat";
        return "";
    }

    static void confirm(FrameLayout root,String key,String label){
        if(!supports(root,key)||actionInProgress){
            Toast.makeText(root.getContext(),actionInProgress?"正在执行车控，请稍候":"官方车控暂不可用",Toast.LENGTH_SHORT).show();return;
        }
        try{
            Object panel=DriveDeckUi.field(root,"panel");
            SharedPreferences prefs=(SharedPreferences)DriveDeckUi.field(panel,"prefs");
            Class<?> pinType=Class.forName("com.drivedeck.rear.PinPad");
            Method needed=pinType.getDeclaredMethod("needed",SharedPreferences.class);needed.setAccessible(true);
            if((Boolean)needed.invoke(null,prefs)){
                Object pin=DriveDeckUi.field(panel,"pinPad");
                if(pin!=null)DriveDeckUi.call(pin,"ask",new Class<?>[]{Runnable.class},(Runnable)()->execute(root,key));
            }else execute(root,key);
        }catch(Exception error){Log.w("DriveDeckVW","control permission",error);}
    }

    private static void execute(FrameLayout root,String key){
        if(!supports(root,key)||actionInProgress)return;
        actionInProgress=true;
        Snapshot current=snapshot;
        if(current!=null&&current.display==0){prepareAction(root,key);return;}
        executeOnce(root,key,true);
    }

    private static void prepareAction(FrameLayout root,String key){
        try{
            Object panel=DriveDeckUi.field(root,"panel"),waker=DriveDeckUi.field(panel,"waker");
            DriveDeckUi.call(waker,"wake",new Class<?>[]{String.class,Consumer.class},PACKAGE,(Consumer<Boolean>)ok->{
                if(ok&&root.isAttachedToWindow())MAIN.postDelayed(()->executeOnce(root,key,false),1000);
                else finishAction(root,key,-1,null);
            });
        }catch(Exception error){Log.w("DriveDeckVW","prepare car action",error);finishAction(root,key,-1,null);}
    }

    private static void executeOnce(FrameLayout root,String key,boolean retryBeforeTouch){
        new Thread(()->{
            JSONObject response=null;int display=-1;
            try{
                // The reader and action share the accessibility connection.
                for(int i=0;busy&&i<50;i++)SystemClock.sleep(100);
                Object panel=DriveDeckUi.field(root,"panel");display=display(panel);
                if(!busy&&display>1)response=command(root,"vw-action",display,key);
            }catch(Exception e){Log.w("DriveDeckVW","official vehicle control",e);}
            final JSONObject result=response;final int actionDisplay=display;
            MAIN.post(()->{
                // Only a missing display or explicit pre-touch result is retried.
                if(retryBeforeTouch&&root.isAttachedToWindow()&&(actionDisplay<=1||(result!=null&&"not_ready".equals(result.optString("status"))))){
                    prepareAction(root,key);return;
                }
                finishAction(root,key,actionDisplay,result);
            });
        },"deck-car-action").start();
    }

    private static JSONObject command(FrameLayout root,String operation,int display,String key)throws Exception{
        Object result=helper(root.getContext(),operation,Integer.toString(display),key);
        String value=output(result);int start=value.indexOf("OK:{");
        return success(result)&&start>=0?new JSONObject(value.substring(start+3).trim()):null;
    }

    private static void finishAction(FrameLayout root,String key,int display,JSONObject result){
        String status=result==null?"unavailable":result.optString("status");
        String message=result==null?"车控后台尚未连接":result.optString("message","官方车控当前不可用");
        Log.i("DriveDeckVW","vehicle action "+key+": "+status+" "+message);
        if("confirm".equals(status)&&root.isAttachedToWindow()&&"trunk".equals(key)){
            // Present the manufacturer's safety prompt, without adding a DriveDeck confirmation.
            Activity activity=(Activity)root.getContext();
            AlertDialog dialog=new AlertDialog.Builder(activity).setTitle("后备箱").setMessage(message)
                    .setPositiveButton("确认",(d,w)->resolveSafety(root,key,display,true))
                    .setNegativeButton("取消",(d,w)->resolveSafety(root,key,display,false)).create();
            dialog.setOnCancelListener(d->resolveSafety(root,key,display,false));
            dialog.show();
            android.graphics.drawable.GradientDrawable background=new android.graphics.drawable.GradientDrawable();
            background.setColor(0xff14242a);background.setCornerRadius(DriveDeckUi.dp(activity,20));background.setStroke(1,0xff355358);
            if(dialog.getWindow()!=null)dialog.getWindow().setBackgroundDrawable(background);
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setTextColor(0xff68e1c5);
            dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setTextColor(0xffafc7c1);
            return;
        }
        actionInProgress=false;lastClimateRead=0;lastRead=0;
        if(root.isAttachedToWindow()){
            Toast.makeText(root.getContext(),message,Toast.LENGTH_SHORT).show();
            poll(root);
        }
    }

    private static void resolveSafety(FrameLayout root,String key,int display,boolean confirm){
        new Thread(()->{
            JSONObject response=null;
            try{response=command(root,confirm?"vw-confirm":"vw-cancel",display,key);}
            catch(Exception error){Log.w("DriveDeckVW","official safety reply",error);}
            final JSONObject result=response;MAIN.post(()->finishAction(root,key,display,result));
        },"deck-car-confirm").start();
    }
}
