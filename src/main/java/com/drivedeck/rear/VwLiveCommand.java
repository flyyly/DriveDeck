package com.drivedeck.rear;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.UiAutomation;
import android.graphics.Bitmap;
import android.graphics.BitmapRegionDecoder;
import android.graphics.Rect;
import android.graphics.Point;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import android.os.HandlerThread;
import android.view.InputDevice;
import android.view.InputEvent;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import java.lang.reflect.Method;
import java.lang.reflect.InvocationTargetException;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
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
    private static final String LAUNCHER=PACKAGE+"/com.dssomobile.oneapp.app.app.MainActivity";
    private static final String SHORTCUT_PREFIX="CarControlSwitchComponent_";
    private static final String UNLOCK_PROMPT="远程解锁，是否同时启动车辆？";
    private static final String UNLOCK_ONLY="仅解锁";
    private static final Pattern START_COUNTDOWN=Pattern.compile("[0-9]{2}:[0-9]{2}");
    private static final Pattern BATTERY=Pattern.compile("(?:100|[0-9]{1,2})\\s*[%％]");
    private static final Pattern COMPACT=Pattern.compile(
            "^\\s*([0-9]{1,4})\\s*km\\s*剩余电量\\s*((?:100|[0-9]{1,2})\\s*[%％])",Pattern.CASE_INSENSITIVE);
    private static final Map<String,String> CONTROL_IDS=new LinkedHashMap<>();
    private static final Map<String,String> CONTROL_LABELS=new LinkedHashMap<>();
    static {
        register("lock","door","车锁");
        register("window","window","车窗");
        register("trunk","trunk","后备箱");
        register("find","honk","鸣笛");
        register("flash","flash","闪灯");
        register("start","start","远程启动");
        register("parking","tempLock","临停");
        register("closeWindows","closeAllWindows","一键升窗");
        register("sunshade","behindSkySunShade","遮阳帘");
        register("sunroof","sunroof","天窗");
        register("power12v","trunkPower","12V电源");
        register("preheat","batteryWarm","电池预热");
        register("warm","quickWarm","极速升温");
        register("cool","quickCool","极速降温");
    }

    private static void register(String key,String id,String label){
        CONTROL_IDS.put(key,SHORTCUT_PREFIX+id);
        CONTROL_LABELS.put(key,label);
    }

    static boolean supports(String key){return CONTROL_LABELS.containsKey(key);}

    private static void worker(String[] args){
        UiAutomation automation=null;HandlerThread thread=new HandlerThread("deck-action");int status=1;
        Session session=null;
        try{
            thread.start();Class<?> dump=Class.forName("com.drivedeck.rear.UiDump");
            Method connect=dump.getDeclaredMethod("connect",android.os.Looper.class);connect.setAccessible(true);
            automation=(UiAutomation)connect.invoke(null,thread.getLooper());
            AccessibilityServiceInfo info=automation.getServiceInfo();info.flags|=82;automation.setServiceInfo(info);
            Class<?> snap=Class.forName("com.drivedeck.rear.DebugSnapshot");
            Method method=snap.getDeclaredMethod("root",UiAutomation.class,int.class,String.class);method.setAccessible(true);
            int display=Integer.parseInt(args[1]);
            session=new Session(automation,method,display);
            JSONObject result;
            switch(args[0]){
                case "vw-read": result=read(session,args.length>2&&"climate".equals(args[2]));break;
                case "vw-action": result=action(session,args[2],args.length>3?Boolean.valueOf(args[3]):null);break;
                case "vw-confirm": result=officialSafety(session,args[2],true);break;
                case "vw-cancel": result=officialSafety(session,args[2],false);break;
                default: throw new IllegalArgumentException("unsupported");
            }
            if(session.firstTouchAt>0){
                result.put("firstTouchAt",session.firstTouchAt);
                result.put("triggerAt",session.triggerAt);
            }
            System.out.println("OK:"+result);status=0;
        }catch(Exception error){
            if("vw-action".equals(args[0])){
                boolean submitted=session!=null&&session.submitted;
                System.out.println("OK:"+failure(submitted));
                status=0;
            }else System.out.println("FAIL:not_available");
        }
        finally{
            if(automation!=null)try{UiAutomation.class.getMethod("disconnect").invoke(automation);}catch(Throwable ignored){}
            thread.quitSafely();System.out.flush();System.exit(status);
        }
    }

    private static final class Session {
        private static final int WAIT_FOR_RESULT=1;
        final UiAutomation automation;final Method method;final int display;
        boolean submitted;
        long firstTouchAt,triggerAt;
        Object inputManager;
        Method injectEvent,setDisplayId;
        boolean fastTouchChecked;

        Session(UiAutomation automation,Method method,int display){this.automation=automation;this.method=method;this.display=display;}
        AccessibilityNodeInfo root()throws Exception{
            try{
                return (AccessibilityNodeInfo)method.invoke(null,automation,display,PACKAGE);
            }catch(InvocationTargetException error){
                if(error.getCause() instanceof IOException)return null;
                throw error;
            }
        }

        AccessibilityNodeInfo reconnect()throws Exception{
            if(display<=1)return null;
            Process launch=new ProcessBuilder("am","start","--display",Integer.toString(display),
                    "-f","0x10000000","-a","android.intent.action.MAIN",
                    "-c","android.intent.category.LAUNCHER","-n",LAUNCHER)
                    .redirectErrorStream(true).start();
            try{
                if(!launch.waitFor(1600,TimeUnit.MILLISECONDS)){
                    launch.destroy();
                    return null;
                }
                if(launch.exitValue()!=0)return null;
            }finally{
                launch.getInputStream().close();
            }
            // Reparenting can expose a valid accessibility tree before Flutter finishes
            // resizing the controls and the display is ready to dispatch touch.
            Rect previous=new Rect();
            long stableSince=0;
            for(int i=0;i<24;i++){
                AccessibilityNodeInfo root=vehicleRoot(this);
                if(mainPage(root)){
                    Rect bounds=new Rect();
                    AccessibilityNodeInfo anchor=findShortcut(root,"lock");
                    (anchor==null?root:anchor).getBoundsInScreen(bounds);
                    long now=SystemClock.elapsedRealtime();
                    if(bounds.equals(previous)&&stableSince>0&&now-stableSince>=650)return root;
                    if(!bounds.equals(previous)||stableSince==0){
                        previous.set(bounds);
                        stableSince=now;
                    }
                }else stableSince=0;
                SystemClock.sleep(120);
            }
            return null;
        }

        boolean tap(AccessibilityNodeInfo target)throws Exception{return tap(target,null,false);}

        boolean submit(AccessibilityNodeInfo target)throws Exception{return tap(target,null,true);}

        boolean submit(AccessibilityNodeInfo target,Point point)throws Exception{return tap(target,point,true);}

        private boolean tap(AccessibilityNodeInfo target,Point point,boolean vehicleControl)throws Exception{
            if(display<=1||target==null||!target.isVisibleToUser()||!target.isClickable()||!PACKAGE.equals(String.valueOf(target.getPackageName())))return false;
            Rect bounds=new Rect();target.getBoundsInScreen(bounds);
            if(bounds.width()<24||bounds.height()<24)return false;
            // Normal touchscreen input lets the OEM app handle its own authorization and interlocks.
            int x=bounds.centerX(),y=bounds.centerY();
            if("android.widget.CheckBox".equals(String.valueOf(target.getClassName()))){y=bounds.top+Math.min(bounds.height()/2,bounds.width()/2);}
            if(point!=null){
                if(!bounds.contains(point.x,point.y))return false;
                x=point.x;y=point.y;
            }
            if(prepareFastTouch()){
                long downTime=SystemClock.uptimeMillis();
                MotionEvent down=touchEvent(downTime,MotionEvent.ACTION_DOWN,x,y);
                MotionEvent up=touchEvent(downTime,MotionEvent.ACTION_UP,x,y);
                try{
                    if(vehicleControl)markTouch();
                    boolean downAccepted=(Boolean)injectEvent.invoke(inputManager,down,WAIT_FOR_RESULT);
                    boolean upAccepted=(Boolean)injectEvent.invoke(inputManager,up,WAIT_FOR_RESULT);
                    return downAccepted&&upAccepted;
                }finally{
                    down.recycle();up.recycle();
                }
            }
            if(vehicleControl)markTouch();
            return new ProcessBuilder("input","-d",Integer.toString(display),"tap",Integer.toString(x),Integer.toString(y)).start().waitFor()==0;
        }

        private boolean prepareFastTouch(){
            if(!fastTouchChecked){
                fastTouchChecked=true;
                try{
                    Class<?> manager=Class.forName("android.hardware.input.InputManagerGlobal");
                    Method inject=manager.getMethod("injectInputEvent",InputEvent.class,int.class);
                    Method assignDisplay=InputEvent.class.getMethod("setDisplayId",int.class);
                    Object instance=manager.getMethod("getInstance").invoke(null);
                    injectEvent=inject;setDisplayId=assignDisplay;inputManager=instance;
                }catch(ReflectiveOperationException|LinkageError unavailable){
                    // Older Android builds keep the existing shell input path.
                }
            }
            return inputManager!=null;
        }

        private MotionEvent touchEvent(long downTime,int action,int x,int y)throws Exception{
            MotionEvent event=MotionEvent.obtain(downTime,SystemClock.uptimeMillis(),action,x,y,0);
            try{
                event.setSource(InputDevice.SOURCE_TOUCHSCREEN);
                setDisplayId.invoke(event,display);
                return event;
            }catch(ReflectiveOperationException error){
                event.recycle();
                throw error;
            }
        }

        private void markTouch(){
            submitted=true;
            triggerAt=SystemClock.elapsedRealtime();
            if(firstTouchAt==0)firstTouchAt=triggerAt;
        }

        boolean returnTowardTop(AccessibilityNodeInfo root)throws Exception{
            if(!mainPage(root))return false;
            Rect bounds=new Rect();root.getBoundsInScreen(bounds);
            int height=bounds.height();
            return swipe(bounds.centerX(),bounds.top+height/4,
                    bounds.centerX(),bounds.top+height*3/4,300);
        }

        void back()throws Exception{
            if(display>1)new ProcessBuilder("input","-d",Integer.toString(display),"keyevent","4").start().waitFor();
        }
        boolean scrollShortcuts(AccessibilityNodeInfo row,boolean later)throws Exception{
            if(display<=1||!PACKAGE.equals(String.valueOf(row.getPackageName())))return false;
            Rect bounds=new Rect();row.getBoundsInScreen(bounds);
            int left=bounds.left+bounds.width()/8,right=bounds.right-bounds.width()/8;
            return swipe(later?right:left,bounds.centerY(),later?left:right,bounds.centerY(),210);
        }
        private boolean swipe(int x1,int y1,int x2,int y2,int duration)throws Exception{
            return new ProcessBuilder("input","-d",Integer.toString(display),"swipe",Integer.toString(x1),Integer.toString(y1),
                    Integer.toString(x2),Integer.toString(y2),Integer.toString(duration)).start().waitFor()==0;
        }
        boolean scroll(AccessibilityNodeInfo root,boolean down)throws Exception{
            if(display<=1||root==null||!mainPage(root))return false;
            Rect b=new Rect();root.getBoundsInScreen(b);if(b.width()<200||b.height()<400)return false;
            int x=b.centerX(),from=b.top+(int)(b.height()*(down?.79f:.32f)),to=b.top+(int)(b.height()*(down?.58f:.62f));
            return swipe(x,from,x,to,300);
        }
    }

    private static JSONObject read(Session session,boolean detail)throws Exception{
        JSONObject data=new JSONObject(),actions=new JSONObject();
        AccessibilityNodeInfo root=vehicleRoot(session);
        scan(root,data,actions,0);
        if(session.display>1&&mainPage(root)){
            AccessibilityNodeInfo card=climateCard(root);
            if(card!=null&&powerButton(card)!=null){
                String power=detail?powerState(card):"unknown";data.put("climatePower",power);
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

    private static AccessibilityNodeInfo vehicleRoot(Session session)throws Exception{
        AccessibilityNodeInfo root=session.root();
        if(root==null||session.display<=1||mainPage(root))return root;
        if(findDescription(root,"默认语音助手形象",true,0)!=null){
            session.back();
            for(int i=0;i<6;i++){
                SystemClock.sleep(85);
                root=session.root();
                if(mainPage(root))return root;
            }
            if(root==null)return null;
        }
        // Volkswagen's promotional overlay is a three-element group with an unlabeled close view.
        // Require the observed detail button, artwork, order and geometry before touching the close view.
        AccessibilityNodeInfo details=findDescription(root,"了解详情",true,0);
        if(details==null||!details.isClickable())return root;
        AccessibilityNodeInfo group=details.getParent();
        if(group==null||group.getChildCount()!=3||!details.equals(group.getChild(0)))return root;
        AccessibilityNodeInfo artwork=group.getChild(1),close=group.getChild(2);
        if(artwork==null||close==null||!"android.widget.ImageView".equals(String.valueOf(artwork.getClassName()))
                ||!"android.view.View".equals(String.valueOf(close.getClassName()))
                ||!close.isEnabled()||!label(close).isEmpty())return root;
        Rect poster=new Rect(),button=new Rect(),more=new Rect(),screen=new Rect();
        artwork.getBoundsInScreen(poster);close.getBoundsInScreen(button);
        details.getBoundsInScreen(more);root.getBoundsInScreen(screen);
        if(poster.width()<screen.width()*.60f||poster.height()<screen.height()*.35f
                ||!poster.contains(more)||button.top<poster.bottom
                ||Math.abs(button.centerX()-poster.centerX())>screen.width()*.04f
                ||button.width()>screen.width()*.12f||button.height()>screen.width()*.12f)return root;
        if(!session.tap(close))return root;
        for(int i=0;i<6;i++){
            SystemClock.sleep(85);
            root=session.root();
            if(mainPage(root))break;
        }
        return root;
    }

    private static boolean climateBelow(AccessibilityNodeInfo root,AccessibilityNodeInfo card){
        if(card!=null){
            Rect bounds=new Rect(),screen=new Rect();card.getBoundsInScreen(bounds);root.getBoundsInScreen(screen);
            return bounds.centerY()>screen.top+screen.height()*.48f;
        }
        return findDescription(root,"快捷车控",true,0)!=null
                ||findId(root,CONTROL_IDS.get("lock"),0)!=null;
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
        if(node==null||!node.isVisibleToUser()||!node.isClickable()
                ||!PACKAGE.equals(String.valueOf(node.getPackageName()))
                ||!"android.widget.CheckBox".equals(String.valueOf(node.getClassName())))return false;
        String id=node.getViewIdResourceName();
        String expected=CONTROL_IDS.get(key);
        return expected!=null&&expected.equals(id)&&(CONTROL_LABELS.get(key).equals(label(node))
                ||("start".equals(key)&&START_COUNTDOWN.matcher(label(node)).matches()));
    }

    private static boolean startPending(AccessibilityNodeInfo node){
        return shortcut(node,"start")&&START_COUNTDOWN.matcher(label(node)).matches();
    }

    private static AccessibilityNodeInfo findShortcut(AccessibilityNodeInfo root,String key){
        String id=CONTROL_IDS.get(key);
        if(id==null)return null;
        AccessibilityNodeInfo node=findId(root,id,0);
        return shortcut(node,key)?node:null;
    }

    private static void scan(AccessibilityNodeInfo node,JSONObject data,JSONObject actions,int depth)throws Exception{
        if(node==null||depth>60||!node.isVisibleToUser())return;
        if(PACKAGE.equals(String.valueOf(node.getPackageName()))){
            String id=String.valueOf(node.getViewIdResourceName()),value=label(node);
            if(id.equals("_CarMileagePowerState_cruisingRange")&&value.matches("[0-9]{1,4}"))data.put("range",value);
            if(id.equals("_CarMileagePowerState_unit")&&value.length()<6)data.put("unit",value);
            if(id.equals("_CarMileagePowerState_soc")){Matcher m=BATTERY.matcher(value);if(m.find())data.put("battery",m.group());}
            if(value.contains("剩余电量")){
                Matcher compact=COMPACT.matcher(value);
                if(compact.find()){data.put("range",compact.group(1));data.put("unit","km");data.put("battery",compact.group(2));}
            }
            if(id.startsWith(SHORTCUT_PREFIX)){
                for(String key:CONTROL_LABELS.keySet())if(shortcut(node,key)){
                    actions.put(key,true);
                    if("lock".equals(key))data.put("doorUnlocked",node.isChecked());
                    if("window".equals(key))data.put("windowOpen",node.isChecked());
                    if("trunk".equals(key))data.put("trunkOpen",node.isChecked());
                    if("start".equals(key))data.put("remoteStartPending",startPending(node));
                }
            }
            if(value.startsWith("车内温度")){
                String mode=climateMode(node,0);if(!mode.isEmpty())data.put("climate",mode);
            }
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
    private static JSONObject result(String state,String message)throws org.json.JSONException{
        return new JSONObject().put("status",state).put("message",message);
    }

    private static String failure(boolean submitted){
        try{
            return submitted?result("submitted","已提交官方车控，等待车辆反馈").toString()
                    :result("not_ready","官方车控后台尚未连接").toString();
        }catch(org.json.JSONException impossible){throw new IllegalStateException(impossible);}
    }

    private static boolean withinControls(AccessibilityNodeInfo root,AccessibilityNodeInfo target){
        if(target==null)return false;
        Rect bounds=new Rect(),screen=new Rect();
        target.getBoundsInScreen(bounds);root.getBoundsInScreen(screen);
        int safeTop=screen.top+Math.round(screen.height()*.15f);
        int safeBottom=screen.bottom-Math.round(screen.height()*.085f);
        return bounds.height()>=35&&bounds.width()>=35&&bounds.top>=safeTop&&bounds.bottom<=safeBottom
                &&bounds.left>=screen.left&&bounds.right<=screen.right;
    }

    private static Point clearShortcutPoint(AccessibilityNodeInfo root,AccessibilityNodeInfo target){
        Rect bounds=new Rect();
        target.getBoundsInScreen(bounds);
        List<Rect> covered=new ArrayList<>();
        overlappingButtons(root,target,bounds,covered,0);
        int iconHeight=Math.min(bounds.width(),bounds.height());
        int x=bounds.centerX(),y=bounds.top+iconHeight/2;
        for(int offsetY:new int[]{0,-iconHeight/4,iconHeight/4}){
            for(int offsetX:new int[]{0,-bounds.width()/4,bounds.width()/4}){
                int px=x+offsetX,py=y+offsetY;
                boolean blocked=false;
                for(Rect overlay:covered)if(overlay.contains(px,py)){blocked=true;break;}
                if(!blocked&&bounds.contains(px,py))return new Point(px,py);
            }
        }
        return null;
    }

    private static void overlappingButtons(AccessibilityNodeInfo node,AccessibilityNodeInfo target,
            Rect bounds,List<Rect> covered,int depth){
        if(node==null||depth>60||!node.isVisibleToUser()||node.equals(target))return;
        Rect frame=new Rect();
        node.getBoundsInScreen(frame);
        if(!Rect.intersects(frame,bounds))return;
        String type=String.valueOf(node.getClassName());
        if(node.isClickable()&&node.getChildCount()==0
                &&("android.widget.ImageView".equals(type)||"android.widget.Button".equals(type))){
            frame.inset(-3,-3);
            covered.add(frame);
        }
        for(int i=0;i<node.getChildCount();i++)
            overlappingButtons(node.getChild(i),target,bounds,covered,depth+1);
    }

    private static AccessibilityNodeInfo shortcutStrip(AccessibilityNodeInfo root){
        for(String key:CONTROL_IDS.keySet()){
            AccessibilityNodeInfo anchor=findShortcut(root,key);
            if(anchor==null)continue;
            AccessibilityNodeInfo row=anchor.getParent();
            if(row!=null&&row.getChildCount()>=2&&withinControls(root,row))return row;
        }
        return null;
    }

    private static AccessibilityNodeInfo locate(Session session,String key,AccessibilityNodeInfo root)throws Exception{
        for(int i=0;i<4&&mainPage(root);i++){
            AccessibilityNodeInfo target=findShortcut(root,key);
            if(withinControls(root,target))return target;
            AccessibilityNodeInfo row=shortcutStrip(root);
            if(row!=null){
                // Search both ends of the verified OEM shortcut strip; scrolling never invokes a control.
                for(boolean later:new boolean[]{true,true,false,false}){
                    if(!session.scrollShortcuts(row,later))break;
                    SystemClock.sleep(130);
                    root=session.root();
                    if(!mainPage(root))return null;
                    target=findShortcut(root,key);
                    if(withinControls(root,target))return target;
                    row=shortcutStrip(root);
                    if(row==null)break;
                }
                return null;
            }
            Rect screen=new Rect(),bounds=new Rect();
            root.getBoundsInScreen(screen);
            if(target!=null)target.getBoundsInScreen(bounds);
            boolean down=target!=null&&bounds.top>=screen.top+screen.height()*.15f;
            if(!session.scroll(root,down))break;
            SystemClock.sleep(180);
            root=session.root();
        }
        return null;
    }

    private static JSONObject action(Session session,String key,Boolean expectedBefore)throws Exception{
        if(session.display<=1)return result("not_ready","车控后台尚未连接");
        if(!CONTROL_LABELS.containsKey(key))return result("unavailable","官方 App 未提供此功能");
        AccessibilityNodeInfo root=vehicleRoot(session);
        if(root==null)root=session.reconnect();
        if(!mainPage(root))return result("not_ready","官方车辆页尚未连接");
        AccessibilityNodeInfo target=findShortcut(root,key);
        if(!withinControls(root,target)){
            if("warm".equals(key)||"cool".equals(key))return climateAction(session,key);
            target=locate(session,key,root);
            if(target==null)return result("unavailable","请先在官方 App 的首页添加该快捷车控");
            root=session.root();
            target=findShortcut(root,key);
            if(!mainPage(root)||!withinControls(root,target))return result("not_ready","官方快捷入口正在更新");
        }
        if("start".equals(key)&&startPending(target))return result("already","远程启动倒计时进行中").put("active",true);
        Point point=clearShortcutPoint(root,target);
        if(point==null){
            if(!session.scroll(root,true))return result("unavailable","官方快捷控件被遮挡");
            SystemClock.sleep(200);
            root=session.root();
            target=findShortcut(root,key);
            if(!mainPage(root)||!withinControls(root,target))return result("not_ready","官方快捷入口正在更新");
            point=clearShortcutPoint(root,target);
            if(point==null)return result("unavailable","官方快捷控件被遮挡");
        }
        if("lock".equals(key)&&expectedBefore!=null){
            long deadline=SystemClock.elapsedRealtime()+2200;
            while(target.isChecked()!=expectedBefore&&SystemClock.elapsedRealtime()<deadline){
                SystemClock.sleep(130);
                root=session.root();
                target=findShortcut(root,key);
                if(!mainPage(root)||!withinControls(root,target))return result("not_ready","官方车锁正在同步");
            }
            if(target.isChecked()!=expectedBefore)return result("state_pending","官方车锁正在同步");
            point=clearShortcutPoint(root,target);
            if(point==null)return result("unavailable","官方车锁被遮挡");
        }
        boolean before=target.isChecked();
        String baseline=feedback(root,key,before);
        if(!session.submit(target,point))
            return session.submitted?result("submitted","车控已发出，等待官方回执")
                    :result("unavailable","官方车控控件当前无法操作");
        return receipt(session,key,isToggle(key)?before:null,baseline,true);
    }

    private static boolean climateCardVisible(AccessibilityNodeInfo root,AccessibilityNodeInfo card){
        if(root==null||card==null)return false;
        Rect bounds=new Rect(),screen=new Rect();
        card.getBoundsInScreen(bounds);root.getBoundsInScreen(screen);
        int height=screen.height();
        screen.top+=Math.round(height*.15f);
        screen.bottom-=Math.round(height*.085f);
        return bounds.intersect(screen)&&bounds.height()>=35;
    }

    private static JSONObject climateAction(Session session,String key)throws Exception{
        AccessibilityNodeInfo root=session.root(),card=climateCard(root);
        if(!climateCardVisible(root,card)&&session.returnTowardTop(root)){
            SystemClock.sleep(200);
            root=session.root();card=climateCard(root);
        }
        for(int i=0;i<3&&!climateCardVisible(root,card);i++){
            if(!session.scroll(root,climateBelow(root,card)))break;
            SystemClock.sleep(180);
            root=session.root();card=climateCard(root);
        }
        if(!climateCardVisible(root,card)||!card.performAction(AccessibilityNodeInfo.ACTION_CLICK))
            return result("unavailable","官方空调页当前不可用");

        String id="warm".equals(key)?"_CarHvacModeState__quickWarm":"_CarHvacModeState__quickCool";
        for(int i=0;i<14;i++){
            SystemClock.sleep(65);
            root=session.root();
            AccessibilityNodeInfo mode=findId(root,id,0);
            if(!climateModeButton(mode,key))continue;
            boolean before=mode.isChecked();
            if(!session.submit(mode))
                return session.submitted?result("submitted","车控已发出，等待官方回执")
                        :result("unavailable","官方空调模式当前无法操作");
            JSONObject response=receipt(session,key,before,feedback(root,key,before),false);
            if(!"authorization".equals(response.optString("status"))){
                AccessibilityNodeInfo current=session.root();
                if(findId(current,id,0)!=null)session.back();
            }
            return response;
        }
        return result("unavailable","官方 App 未提供此空调模式");
    }

    private static boolean climateModeButton(AccessibilityNodeInfo mode,String key){
        return mode!=null&&mode.isVisibleToUser()&&mode.isClickable()
                &&PACKAGE.equals(String.valueOf(mode.getPackageName()))
                &&"android.widget.CheckBox".equals(String.valueOf(mode.getClassName()))
                &&CONTROL_LABELS.get(key).equals(label(mode));
    }

    private static boolean isToggle(String key){
        switch(key){
            case "find":case "flash":case "closeWindows":return false;
            default:return true;
        }
    }

    private static String safetyPrompt(AccessibilityNodeInfo root,String key){
        String[] prompts;
        switch(key){
            case "trunk": prompts=new String[]{"请确认周边安全，是否开启？","请确认周边安全，是否关闭？"};break;
            case "start": prompts=new String[]{"请在2分钟内踩下刹车并挂挡"};break;
            case "parking": prompts=new String[]{"开启后，车辆将锁车并保持车内通电"};break;
            default:return "";
        }
        for(String prompt:prompts)if(findDescription(root,prompt,true,0)!=null)return prompt;
        return "";
    }

    private static JSONObject officialSafety(Session session,String key,boolean confirm)throws Exception{
        if(session.display<=1)return result("unavailable","官方车控连接已失效");
        AccessibilityNodeInfo root=session.root();
        String prompt=safetyPrompt(root,key);
        if(prompt.isEmpty())return result("unavailable","官方安全提示已失效");
        boolean before=prompt.contains("关闭");
        String baseline=feedback(root,key,before);
        AccessibilityNodeInfo button=exactButton(root,confirm?"确认":"取消");
        if(button==null)return result("unavailable","官方安全提示当前不可操作");
        if(confirm){
            if(!session.submit(button))
                return session.submitted?result("submitted","车控已发出，等待官方回执")
                        :result("unavailable","官方安全提示当前不可操作");
            return receipt(session,key,before,baseline,false);
        }
        if(!session.tap(button))return result("unavailable","官方安全提示当前不可操作");
        return result("cancelled","已取消");
    }

    private static JSONObject receipt(Session session,String key,Boolean before,String baseline,boolean allowSafety)throws Exception{
        boolean unlocking="lock".equals(key)&&Boolean.FALSE.equals(before);
        boolean unlockChoiceSent=false;
        String failure="",confirmed="";
        long changedSince=0,failedSince=0;
        boolean momentary="find".equals(key)||"flash".equals(key);
        long deadline=SystemClock.elapsedRealtime()+(momentary?950:5600);
        while(SystemClock.elapsedRealtime()<deadline){
            SystemClock.sleep(unlocking&&!unlockChoiceSent?55:115);
            AccessibilityNodeInfo root=session.root();
            if(unlocking&&!unlockChoiceSent&&findDescription(root,UNLOCK_PROMPT,true,0)!=null){
                AccessibilityNodeInfo unlockOnly=exactButton(root,UNLOCK_ONLY);
                if(unlockOnly==null||!session.submit(unlockOnly))
                    return result("authorization","请在官方 App 完成解锁操作");
                unlockChoiceSent=true;
                deadline=SystemClock.elapsedRealtime()+5600;
                continue;
            }
            if(allowSafety){
                String safety=safetyPrompt(root,key);
                if(!safety.isEmpty())return result("confirm",safety);
            }
            if(findDescription(root,"操作密码",false,0)!=null||findDescription(root,"请输入密码",false,0)!=null)
                return result("authorization","请在官方 App 完成安全验证");
            if(before!=null){
                AccessibilityNodeInfo control=findShortcut(root,key);
                if("start".equals(key)&&startPending(control))
                    return result("success","远程启动已进入倒计时").put("active",true);
                if(control==null&&("warm".equals(key)||"cool".equals(key))){
                    AccessibilityNodeInfo mode=findId(root,"warm".equals(key)?"_CarHvacModeState__quickWarm":"_CarHvacModeState__quickCool",0);
                    if(climateModeButton(mode,key))control=mode;
                }
                if(control!=null&&control.isChecked()!=before){
                    long now=SystemClock.elapsedRealtime();
                    if(changedSince==0)changedSince=now;
                    long required="trunk".equals(key)?1700:650;
                    if(!"lock".equals(key)&&now-changedSince>=required&&failure.isEmpty())
                        return result("success",CONTROL_LABELS.get(key)+(before?"已关闭":"已开启")).put("active",!before);
                }else changedSince=0;
            }
            String message=feedback(root,key,before);
            if(!message.equals(baseline)){
                baseline="";
                if(!message.isEmpty()){
                    if(message.contains("失败")||message.contains("无法")||message.contains("超时")){
                        failure=message;
                        if(failedSince==0)failedSince=SystemClock.elapsedRealtime();
                    }else if("lock".equals(key)){
                        confirmed=message;
                    }else{
                        JSONObject response=result("success",message);
                        if(("warm".equals(key)||"cool".equals(key))&&before!=null)response.put("active",!before);
                        return response;
                    }
                }
            }
            long now=SystemClock.elapsedRealtime();
            if(changedSince>0&&now-changedSince>=800&&!confirmed.isEmpty()&&failure.isEmpty())
                return result("success",confirmed).put("doorUnlocked",unlocking);
            if(failedSince>0&&changedSince==0&&now-failedSince>=650)return result("failed",failure);
        }
        if(!failure.isEmpty())return result("failed",failure);
        if("lock".equals(key)&&changedSince>0&&SystemClock.elapsedRealtime()-changedSince>=800)
            return result("success",unlocking?"已同步解锁状态":"已同步上锁状态").put("doorUnlocked",unlocking);
        return result("submitted",confirmed.isEmpty()?"已提交官方车控，等待车辆反馈":confirmed+"，等待车锁状态更新");
    }

    private static String feedback(AccessibilityNodeInfo root,String key,Boolean before){
        if(root==null)return "";
        if("lock".equals(key)){
            String direction=Boolean.TRUE.equals(before)?"上锁":"解锁";
            for(String suffix:new String[]{"成功","失败","超时"}){
                String term="车辆"+direction+suffix;
                if(findDescription(root,term,true,0)!=null)return term;
            }
            return "";
        }
        if("find".equals(key)&&findDescription(root,"寻车成功",true,0)!=null)return "寻车成功";
        return officialFeedback(root,"closeWindows".equals(key)?"车窗":CONTROL_LABELS.get(key),0);
    }

    private static String officialFeedback(AccessibilityNodeInfo node,String subject,int depth){
        if(subject==null||node==null||depth>60||!node.isVisibleToUser())return "";
        String value=label(node).trim();
        if(value.length()<=45&&value.contains(subject)&&
                (value.contains("成功")||value.contains("失败")||value.contains("已开启")||value.contains("已关闭")
                        ||value.contains("已启动")||value.contains("已停止")||value.contains("无法")||value.contains("超时")))return value;
        for(int i=0;i<node.getChildCount();i++){
            String found=officialFeedback(node.getChild(i),subject,depth+1);
            if(!found.isEmpty())return found;
        }
        return "";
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
            try(InputStream input=cap.getInputStream()){
                BitmapRegionDecoder decoder=BitmapRegionDecoder.newInstance(input,false);
                if(decoder==null)return "unknown";
                try{
                    if(!bounds.intersect(0,0,decoder.getWidth(),decoder.getHeight()))return "unknown";
                    screenshot=decoder.decodeRegion(bounds,null);
                }finally{decoder.recycle();}
            }
            if(cap.waitFor()!=0||screenshot==null)return "unknown";
            int white=0,gold=0;
            for(int y=0;y<screenshot.getHeight();y++){
                for(int x=0;x<screenshot.getWidth();x++){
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
