package com.drivedeck.rear;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import org.json.JSONArray;
import org.json.JSONObject;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import java.util.function.Consumer;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import android.view.Display;

/** Reads the OEM vehicle page using the existing authorized Shizuku UI service. No vehicle network API is used. */
final class VwLiveBridge {
    private static final String PACKAGE=VwWidgetAdapter.PACKAGE;
    private static volatile Snapshot snapshot;
    private static volatile LockReceipt lastLockReceipt;
    private static final class LockReceipt {
        final boolean unlocked;
        final long time=SystemClock.elapsedRealtime();
        LockReceipt(boolean unlocked){this.unlocked=unlocked;}
    }

    private static LockReceipt recentLockReceipt(){
        LockReceipt receipt=lastLockReceipt;
        return receipt!=null&&SystemClock.elapsedRealtime()-receipt.time<4000?receipt:null;
    }
    private static boolean busy;
    private static volatile boolean actionInProgress;
    private static final android.os.Handler MAIN=new android.os.Handler(android.os.Looper.getMainLooper());
    private static final ExecutorService WORKER=Executors.newSingleThreadExecutor(r->new Thread(r,"deck-car-io"));
    static final long POLL_INTERVAL=12000;
    private static final long CLIMATE_INTERVAL=45000;
    private static long lastRead,lastWake;
    private static volatile long lastClimateProbe,lastActionFinished;
    private static long actionStartedAt;
    private static Method shellHelper;
    private static final class Snapshot {
        final int display;
        final JSONObject data;
        final Map<String,Boolean> available;
        final long time=SystemClock.elapsedRealtime();
        Snapshot(int display,JSONObject data,Map<String,Boolean> available){this.display=display;this.data=data;this.available=available;}
    }
    private VwLiveBridge(){}
    private static Object helper(Context context,String... args)throws Exception{
        if(shellHelper==null){
            Class<?> type=Class.forName("com.drivedeck.rear.Shizuku");
            shellHelper=type.getDeclaredMethod("helper",Context.class,String[].class);
            shellHelper.setAccessible(true);
        }
        return shellHelper.invoke(null,context.getApplicationContext(),args);
    }
    private static String output(Object result)throws Exception{return (String)DriveDeckUi.field(result,"out");}
    private static boolean success(Object result)throws Exception{return ((Integer)DriveDeckUi.field(result,"code"))==0;}
    static boolean isTarget(FrameLayout root){try{return PACKAGE.equals(DriveDeckUi.call(DriveDeckUi.field(root,"panel"),"castPackage",new Class<?>[0]));}catch(Exception e){return false;}}
    private static int display(Object panel){try{Object waker=DriveDeckUi.field(panel,"waker");Object display=DriveDeckUi.field(waker,"display");return display==null?-1:(Integer)DriveDeckUi.field(display,"id");}catch(Exception e){return -1;}}
    private static Snapshot read(Context context,int display)throws Exception{
        if(display<0)return null;
        long now=SystemClock.elapsedRealtime();
        boolean detail=display>1&&now-lastClimateProbe>=CLIMATE_INTERVAL
                &&(lastActionFinished==0||now-lastActionFinished>=5000);
        if(detail)lastClimateProbe=now;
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
        if(!"on".equals(power)&&!"off".equals(power)&&sameSession){
            power=prior.data.optString("climatePower");
            if(mode.isEmpty())mode=prior.data.optString("climate");
        }
        if("on".equals(power)&&mode.isEmpty()){
            if(sameSession&&Double.compare(target,prior.data.optDouble("targetTemp",Double.NaN))==0)
                mode=prior.data.optString("climate");
            if(mode.isEmpty()&&Double.isFinite(target)&&Double.isFinite(cabin)){
                if(target-cabin>0.5)mode="heat";else if(cabin-target>0.5)mode="cool";
            }
        }
        if("off".equals(power))mode="";
        JSONObject resultData=new JSONObject().put("range",range).put("unit",unit).put("readings",facts)
                .put("climate",mode).put("climatePower",power).put("updated","");
        for(String name:new String[]{"doorUnlocked","windowOpen","trunkOpen","remoteStartPending","targetTemp","cabinTemp"}){
            if(tree.has(name))resultData.put(name,tree.get(name));
            else if(sameSession&&prior.data.has(name))resultData.put(name,prior.data.get(name));
        }
        LockReceipt lock=recentLockReceipt();
        if(lock!=null)resultData.put("doorUnlocked",lock.unlocked);
        return new Snapshot(display,resultData,available);
    }
    static JSONObject data(FrameLayout root){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<60000?s.data:null;}
    static boolean available(FrameLayout root,String key){Snapshot s=snapshot;return isTarget(root)&&s!=null&&SystemClock.elapsedRealtime()-s.time<POLL_INTERVAL*2&&Boolean.TRUE.equals(s.available.get(key));}
    static boolean supports(FrameLayout root,String key){
        return isTarget(root)&&VwLiveCommand.supports(key);
    }
    static boolean unlocked(FrameLayout root){
        JSONObject data=data(root);return data!=null&&data.optBoolean("doorUnlocked");
    }
    static void refresh(FrameLayout root){lastRead=0;lastClimateProbe=0;poll(root);}
    static void poll(FrameLayout root){
        Display screen=root.getDisplay();
        if(!root.isAttachedToWindow()||!root.isShown()||screen==null||screen.getState()!=Display.STATE_ON
                ||!isTarget(root)||busy||actionInProgress||SystemClock.elapsedRealtime()-lastRead<POLL_INTERVAL)return;
        lastRead=SystemClock.elapsedRealtime();busy=true;
        WORKER.execute(()->{
            Snapshot found=null;
            try{
                if(!actionInProgress){
                    Object panel=DriveDeckUi.field(root,"panel");
                    int hidden=display(panel);
                    found=read(root.getContext(),hidden);
                    if(found==null&&!actionInProgress)found=read(root.getContext(),0);
                }
            }catch(Exception error){Log.w("DriveDeckVW","read official vehicle screen",error);}
            final Snapshot reading=found;
            MAIN.post(()->{
                busy=false;if(!root.isAttachedToWindow()||!isTarget(root)||actionInProgress)return;
                if(reading!=null){
                    snapshot=reading;
                    Log.i("DriveDeckVW","official UI readings available; actions="+reading.available.keySet().size());
                    DriveDeckUi.afterUpdate(root,null);
                    try{DriveDeckUi.homeData((android.app.Activity)DriveDeckUi.field(root,"panel"));}
                    catch(ReflectiveOperationException error){Log.w("DriveDeckVW","update front vehicle status",error);}
                }
                else if(SystemClock.elapsedRealtime()-lastWake>45000){lastWake=SystemClock.elapsedRealtime();try{Object panel=DriveDeckUi.field(root,"panel"),waker=DriveDeckUi.field(panel,"waker");DriveDeckUi.call(waker,"wake",new Class<?>[]{String.class,Consumer.class},PACKAGE,(Consumer<Boolean>)ok->{if(ok){lastRead=0;MAIN.postDelayed(()->{if(root.isAttachedToWindow())poll(root);},1500);}});}catch(Exception ex){Log.w("DriveDeckVW","prepare official background page",ex);}}
            });
        });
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

    static boolean active(FrameLayout root,String key){
        JSONObject data=data(root);if(data==null)return false;
        switch(key){
            case "warm":return "heat".equals(data.optString("climate"));
            case "cool":return "cool".equals(data.optString("climate"));
            case "lock":return data.optBoolean("doorUnlocked");
            case "window":return data.optBoolean("windowOpen");
            case "trunk":return data.optBoolean("trunkOpen");
            case "start":return data.optBoolean("remoteStartPending");
            default:return false;
        }
    }

    static void confirm(FrameLayout root,String key,String label){
        if(!supports(root,key)||actionInProgress){
            ControlPager.feedback(root,key,actionInProgress?"busy":"unavailable",actionInProgress?"正在执行车控":"官方车控暂不可用");return;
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
        actionStartedAt=SystemClock.elapsedRealtime();
        actionInProgress=true;ControlPager.feedback(root,key,"pending","正在执行车控");
        LockReceipt lock="lock".equals(key)?recentLockReceipt():null;
        executeOnce(root,key,lock,true);
    }

    private static void prepareAction(FrameLayout root,String key,LockReceipt lock){
        try{
            Object panel=DriveDeckUi.field(root,"panel"),waker=DriveDeckUi.field(panel,"waker");
            DriveDeckUi.call(waker,"wake",new Class<?>[]{String.class,Consumer.class},PACKAGE,(Consumer<Boolean>)ok->{
                if(ok&&root.isAttachedToWindow())executeOnce(root,key,lock,false);
                else finishAction(root,key,-1,null);
            });
        }catch(Exception error){Log.w("DriveDeckVW","prepare car action",error);finishAction(root,key,-1,null);}
    }

    private static void executeOnce(FrameLayout root,String key,LockReceipt lock,boolean retryBeforeTouch){
        WORKER.execute(()->{
            JSONObject response=null;int display=-1;
            try{
                Object panel=DriveDeckUi.field(root,"panel");display=display(panel);
                if(display>1&&root.isAttachedToWindow())response=command(root,"vw-action",display,key,lock);
            }catch(Exception e){Log.w("DriveDeckVW","official vehicle control",e);}
            final JSONObject result=response;final int actionDisplay=display;
            MAIN.post(()->{
                // Only a missing display or explicit pre-touch result is retried.
                if(retryBeforeTouch&&root.isAttachedToWindow()&&(actionDisplay<=1||(result!=null&&"not_ready".equals(result.optString("status"))))){
                    prepareAction(root,key,lock);return;
                }
                finishAction(root,key,actionDisplay,result);
            });
        });
    }

    private static JSONObject command(FrameLayout root,String operation,int display,String key,LockReceipt lock)throws Exception{
        Object result=lock==null?helper(root.getContext(),operation,Integer.toString(display),key)
                :helper(root.getContext(),operation,Integer.toString(display),key,Boolean.toString(lock.unlocked));
        String value=output(result);int start=value.indexOf("OK:{");
        if(success(result)&&start>=0)return new JSONObject(value.substring(start+3).trim());
        Log.w("DriveDeckVW","official vehicle helper did not return a result for "+operation);
        return null;
    }

    private static void finishAction(FrameLayout root,String key,int display,JSONObject result){
        String status=result==null?"unavailable":result.optString("status");
        String message=result==null?"车控后台尚未连接":result.optString("message","官方车控当前不可用");
        String timing="";
        if(result!=null&&result.has("firstTouchAt")&&actionStartedAt>0){
            timing="; inputMs="+Math.max(0,result.optLong("firstTouchAt")-actionStartedAt)
                    +"; triggerMs="+Math.max(0,result.optLong("triggerAt")-actionStartedAt);
        }
        Log.i("DriveDeckVW","vehicle action "+key+": "+status+" "+message+timing);
        if("confirm".equals(status)){
            boolean displayed=ControlPager.showSafety(root,key,message,
                    ()->resolveSafety(root,key,display,true),
                    ()->resolveSafety(root,key,display,false));
            if(!displayed)resolveSafety(root,key,display,false);
            return;
        }
        actionInProgress=false;
        long completedAt=SystemClock.elapsedRealtime();
        lastActionFinished=completedAt;lastRead=completedAt;
        long refreshDelay=1500;
        Snapshot current=snapshot;
        if(result!=null&&isTarget(root)&&"success".equals(status)&&result.has("doorUnlocked")){
            LockReceipt lock=new LockReceipt(result.optBoolean("doorUnlocked"));
            lastLockReceipt=lock;
            refreshDelay=4000;
            if(current!=null){
                try{current.data.put("doorUnlocked",lock.unlocked);}
                catch(org.json.JSONException error){Log.w("DriveDeckVW","update confirmed lock state",error);}
            }
        }
        if(current!=null&&result!=null&&isTarget(root)&&"success".equals(status)){
            try{
                if(result.has("active")&&"window".equals(key))current.data.put("windowOpen",result.getBoolean("active"));
                if(result.has("active")&&"trunk".equals(key))current.data.put("trunkOpen",result.getBoolean("active"));
                if(result.has("active")&&"start".equals(key))current.data.put("remoteStartPending",result.getBoolean("active"));
                if(("warm".equals(key)||"cool".equals(key))&&result.has("active")){
                    boolean active=result.getBoolean("active");
                    current.data.put("climate",active?("warm".equals(key)?"heat":"cool"):"");
                    current.data.put("climatePower",active?"on":"off");
                }
            }catch(org.json.JSONException error){Log.w("DriveDeckVW","update confirmed state",error);}
        }
        if(root.isAttachedToWindow()){
            ControlPager.feedback(root,key,status,message);
            DriveDeckUi.afterUpdate(root,null);
            MAIN.postDelayed(()->{
                if(lastActionFinished==completedAt&&root.isAttachedToWindow()&&!actionInProgress){
                    lastRead=0;
                    poll(root);
                }
            },refreshDelay);
        }
    }

    private static void resolveSafety(FrameLayout root,String key,int display,boolean confirm){
        actionStartedAt=SystemClock.elapsedRealtime();
        ControlPager.feedback(root,key,confirm?"pending":"cancelled",confirm?"正在执行":"已取消");
        WORKER.execute(()->{
            JSONObject response=null;
            try{response=command(root,confirm?"vw-confirm":"vw-cancel",display,key,null);}
            catch(Exception error){Log.w("DriveDeckVW","official safety reply",error);}
            final JSONObject result=response;MAIN.post(()->finishAction(root,key,display,result));
        });
    }
}
