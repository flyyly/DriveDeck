package com.drivedeck.rear;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.graphics.Canvas;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import java.io.InputStream;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.HashMap;

/** Two configurable pages. Icons are the original OEM UI artwork supplied with the reference APK. */
public final class ControlPager extends FrameLayout {
    private static final String[] KEYS={"lock","window","trunk","find","flash","start","parking",
            "closeWindows","sunshade","sunroof","power12v","preheat","warm","cool",""};
    private static final String[] TITLES={"车锁","车窗","后备箱","鸣笛","闪灯","远程启动","临停",
            "一键升窗","遮阳帘","天窗","12V电源","电池预热","极速升温","极速降温","留空"};
    private static final String[] DEFAULT_SLOTS={"lock","trunk","find","window","flash","","",""};
    private static final Map<String,Bitmap> IMAGES=new HashMap<>();
    private final FrameLayout root;
    private int page;
    private float touchX,touchY;
    private boolean swiping, animating;
    private int direction;
    private final LinearLayout[] rows=new LinearLayout[2];
    private final Map<String,Feedback> feedback=new HashMap<>();
    private String legacyKey;
    private LinearLayout safetyBar;
    private Runnable safetyCancel;
    boolean forwarded;
    private final Runnable readVehicle=new Runnable(){
        @Override public void run(){
            if(!isAttachedToWindow()||getWindowVisibility()!=VISIBLE)return;
            VwLiveBridge.poll(root);
            postDelayed(this,VwLiveBridge.POLL_INTERVAL);
        }
    };

    ControlPager(FrameLayout root){
        super(root.getContext());this.root=root;
        setTag("deck-controls");setClickable(true);setClipChildren(true);
        for(int i=0;i<2;i++){
            rows[i]=new LinearLayout(getContext());
            rows[i].setOrientation(LinearLayout.HORIZONTAL);
            rows[i].setGravity(Gravity.CENTER);
            addView(rows[i],new FrameLayout.LayoutParams(-1,-1));
            rows[i].setVisibility(i==page?VISIBLE:INVISIBLE);
        }
    }
    private static SharedPreferences prefs(Context context){return context.getSharedPreferences("deck_buttons",Context.MODE_PRIVATE);}
    private static int index(String key){
        for(int i=0;i<KEYS.length;i++)if(KEYS[i].equals(key))return i;
        return KEYS.length-1;
    }

    private static int[] layout(Context context){
        SharedPreferences prefs=prefs(context);
        int[] choices=new int[DEFAULT_SLOTS.length];
        boolean hasLock=false;
        for(int i=0;i<choices.length;i++){
            String key=prefs.getString("slot"+i,DEFAULT_SLOTS[i]);
            if("unlock".equals(key))key="lock";
            if("air".equals(key))key="cool";
            if("lock".equals(key)){
                if(hasLock)key="";
                hasLock=true;
            }
            choices[i]=index(key);
        }
        return choices;
    }

    static void configure(Activity context){DriveDeckUi.showButtonEditor(context);}
    static String title(int idx){return TITLES[idx];}
    static String key(int idx){return KEYS[idx];}
    static int count(){return KEYS.length;}
    static int[] selection(Context context){return layout(context);}
    static void save(Context context,int[] choices){
        SharedPreferences.Editor editor=prefs(context).edit();
        for(int i=0;i<choices.length;i++)editor.putString("slot"+i,KEYS[choices[i]]);
        editor.apply();
    }

    static Bitmap loadIcon(Context context,String key){
        if(key.isEmpty())return null;
        if(IMAGES.containsKey(key))return IMAGES.get(key);
        try(InputStream in=context.getAssets().open("vw-controls/"+key+".png")){
            Bitmap bitmap=BitmapFactory.decodeStream(in);
            if(bitmap!=null)IMAGES.put(key,bitmap);
            return bitmap;
        }catch(java.io.IOException ignored){return null;}
    }

    private String semantic(Object button) throws ReflectiveOperationException{
        String label=String.valueOf(DriveDeckUi.field(button,"label")),key=String.valueOf(DriveDeckUi.field(button,"key"));String value=(label+" "+key).toLowerCase(Locale.ROOT);
        for(int i=5;i<KEYS.length-1;i++){
            if(value.contains(TITLES[i])||value.contains(KEYS[i].toLowerCase(Locale.ROOT)))return KEYS[i];
        }
        if(value.contains("解锁")||value.contains("unlock"))return "unlock";
        if(value.contains("车锁")||value.contains("锁车")||value.contains("落锁")||value.contains("lock"))return "lock";
        if(value.contains("后备箱")||value.contains("尾门")||value.contains("行李")||value.contains("trunk"))return "trunk";
        if(value.contains("寻车")||value.contains("鸣笛")||value.contains("喇叭")||value.contains("carfinder")||value.contains("horn"))return "find";
        if(value.contains("闪灯")||value.contains("flash"))return "flash";
        if(value.contains("车窗")||value.contains("window"))return "window";
        return "";
    }

    private int actualIndex(String key,List<?> actions) throws ReflectiveOperationException{
        if(key.isEmpty())return -1;
        for(int i=0;i<actions.size();i++){
            if(key.equals(semantic(actions.get(i))))return i;
        }
        return -1;
    }

    private Bitmap icon(String key){return loadIcon(getContext(),key);}

    private int color(String key){
        if("warm".equals(key)&&"heat".equals(VwLiveBridge.climate(root)))return 0xffffa45b;
        if("cool".equals(key)&&"cool".equals(VwLiveBridge.climate(root)))return 0xff63b8ff;
        return DEFAULT;
    }

    private static final int DEFAULT=0xfff3f2ef,ACCENT=0xffefd184,AMBER=0xffffbb6b;

    private static final class Feedback{
        final String phase,message;final long time=SystemClock.uptimeMillis();
        Feedback(String phase,String message){this.phase=phase;this.message=message;}
    }

    static void feedback(FrameLayout root,String key,String phase,String message){
        ControlPager pager=root.findViewWithTag("deck-controls");
        if(pager!=null)pager.setFeedback(key,phase,message);
    }

    private void setFeedback(String key,String phase,String message){
        Feedback prior=feedback.get(key);
        if("busy".equals(phase)&&prior!=null&&"pending".equals(prior.phase))return;
        feedback.put(key,new Feedback(phase,message==null?"":message));
        for(LinearLayout row:rows)for(int i=0;i<row.getChildCount();i++){
            View child=row.getChildAt(i);
            if(child instanceof ControlIcon&&key.equals(((ControlIcon)child).key)){
                child.setContentDescription(TITLES[index(key)]+(message==null||message.isEmpty()?"":"，"+message));child.invalidate();
            }
        }
    }

    static boolean legacyFeedback(FrameLayout root,String message){
        ControlPager pager=root.findViewWithTag("deck-controls");
        if(pager==null||pager.legacyKey==null)return false;
        boolean pending=message.contains("正在")||message.contains("请稍候")||message.contains("稍等");
        String phase=pending?"pending":message.contains("失败")||message.contains("不可用")||message.contains("无法")?"failed":
                message.contains("成功")||message.contains("已开启")||message.contains("已关闭")?"success":"submitted";
        pager.setFeedback(pager.legacyKey,phase,message);
        if(!pending)pager.legacyKey=null;
        return true;
    }

    private boolean active(String key){
        return VwLiveBridge.active(root,key);
    }

    void update(){
        try{
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");
            int[] slots=layout(getContext());
            for(int p=0;p<2;p++){
                LinearLayout row=rows[p];
                for(int i=0;i<4;i++){
                    String key=KEYS[slots[p*4+i]];
                    int mapped=actualIndex(key,actions);
                    boolean available=(mapped>=0&&(Boolean)DriveDeckUi.field(actions.get(mapped),"enabled"))||VwLiveBridge.available(root,key);
                    ControlIcon child=i<row.getChildCount()?(ControlIcon)row.getChildAt(i):null;
                    if(child==null||!key.equals(child.key)){
                        if(child!=null)row.removeViewAt(i);
                        child=new ControlIcon(key);
                        row.addView(child,i,new LinearLayout.LayoutParams(0,-1,1));
                    }
                    child.updateIcon("lock".equals(key)&&VwLiveBridge.unlocked(root)?"unlock":key,color(key),active(key),available);
                }
            }
        }catch(Exception error){android.util.Log.w("DriveDeck","control pager",error);}
    }

    private final class ControlIcon extends ImageView{
        final String key;
        String iconKey="";int tint=DEFAULT;boolean active,available;
        long stateChanged;
        ControlIcon(String key){
            super(ControlPager.this.getContext());this.key=key;
            setScaleType(ScaleType.FIT_CENTER);
            if(!key.isEmpty())setOnClickListener(v->{
                if(!animating&&!swiping&&safetyBar==null){
                    performHapticFeedback(android.view.HapticFeedbackConstants.CONTEXT_CLICK);
                    activate(key);
                }
            });
        }
        void updateIcon(String nextIcon,int color,boolean nextActive,boolean nextAvailable){
            boolean changed=!iconKey.isEmpty()&&(!iconKey.equals(nextIcon)||color!=tint||active!=nextActive);
            if(!iconKey.equals(nextIcon)){iconKey=nextIcon;setImageBitmap(icon(nextIcon));}
            if(tint!=color||getImageTintList()==null){tint=color;setImageTintList(ColorStateList.valueOf(tint));}
            active=nextActive;available=nextAvailable;
            int pad=Math.round(ControlPager.this.getHeight()*.16f);
            if(pad<=0)pad=DriveDeckUi.dp(getContext(),6);
            if(getPaddingLeft()!=pad)setPadding(pad,pad,pad,pad);
            if(changed)stateChanged=SystemClock.uptimeMillis();
            setContentDescription(key.isEmpty()?null:TITLES[index(key)]+(active?"，已开启":"")+(available?"":"，当前状态待同步"));
            invalidate();
        }
        @Override protected void onDraw(Canvas canvas){
            long now=SystemClock.uptimeMillis();
            Feedback f=feedback.get(key);
            long elapsed=f==null?Long.MAX_VALUE:now-f.time;
            String phase=f==null?"":f.phase;
            boolean pending="pending".equals(phase);
            boolean accepted=("success".equals(phase)||"already".equals(phase))&&elapsed<230;
            boolean failed=("failed".equals(phase)||"unavailable".equals(phase)
                    ||"authorization".equals(phase)||"not_ready".equals(phase))&&elapsed<290;
            boolean transition=now-stateChanged<230;
            float scale=pending?.92f:1f;
            if(accepted)scale+=.10f*(float)Math.sin(Math.PI*elapsed/230);
            if(transition)scale*=.90f+.10f*Math.min(1,(now-stateChanged)/230f);
            float dx=failed?4f*(float)Math.sin(elapsed*Math.PI/55)*(1-elapsed/290f):0;
            canvas.save();
            canvas.translate(dx,0);
            canvas.scale(scale,scale,getWidth()/2f,getHeight()/2f);
            super.onDraw(canvas);
            canvas.restore();
            if(isShown()&&(accepted||failed||transition))postInvalidateOnAnimation();
        }
    }

    private void activate(String key){
        if(VwLiveBridge.supports(root,key)){VwLiveBridge.confirm(root,key,TITLES[index(key)]);return;}
        try{
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");int idx=actualIndex(key,actions);
            if(idx<0||!(Boolean)DriveDeckUi.field(actions.get(idx),"enabled")){
                setFeedback(key,"unavailable","官方车控暂不可用");return;
            }
            legacyKey=key;setFeedback(key,"pending","正在提交给官方控件");
            DriveDeckUi.call(root,"cancelControlConfirmation",new Class<?>[0]);
            DriveDeckUi.setField(root,"dockPage",idx/4);DriveDeckUi.call(root,"buildDock",new Class<?>[]{List.class},actions);
            LinearLayout dock=(LinearLayout)DriveDeckUi.field(root,"dock");dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            View target=dock.getChildAt(idx%4);
            if(target==null||!target.performClick()){legacyKey=null;setFeedback(key,"failed","官方控件未响应");}
        }catch(Exception error){legacyKey=null;android.util.Log.w("DriveDeck","control activation",error);setFeedback(key,"failed","车控卡片暂不可用");}
    }

    static boolean showSafety(FrameLayout root,String key,String message,Runnable confirm,Runnable cancel){
        ControlPager pager=root.findViewWithTag("deck-controls");
        if(pager==null||!pager.isAttachedToWindow())return false;
        pager.presentSafety(key,message,confirm,cancel);return true;
    }

    private GradientDrawable rounded(int color,int radius,int stroke){
        GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(DriveDeckUi.dp(getContext(),radius));
        if(stroke!=0)d.setStroke(1,stroke);
        return d;
    }

    private void presentSafety(String key,String message,Runnable confirm,Runnable cancel){
        if(safetyBar!=null)removeView(safetyBar);
        safetyCancel=cancel;
        LinearLayout bar=new LinearLayout(getContext());bar.setGravity(Gravity.CENTER_VERTICAL);
        int pad=DriveDeckUi.dp(getContext(),8);bar.setPadding(pad,0,pad,0);
        bar.setBackground(rounded(0xff112529,16,0xff8f6a39));bar.setClickable(true);
        ImageView glyph=new ImageView(getContext());glyph.setImageBitmap(icon(key));glyph.setImageTintList(ColorStateList.valueOf(AMBER));glyph.setScaleType(ImageView.ScaleType.FIT_CENTER);
        bar.addView(glyph,new LinearLayout.LayoutParams(DriveDeckUi.dp(getContext(),29),-1));
        TextView label=new TextView(getContext());
        label.setText(message);label.setTextColor(AMBER);label.setTextSize(13);
        label.setMaxLines(2);label.setGravity(Gravity.CENTER);
        bar.addView(label,new LinearLayout.LayoutParams(0,-1,1));
        TextView no=safetyButton("×",DEFAULT,"取消");TextView yes=safetyButton("确认",ACCENT,message+" 确认");
        bar.addView(no,new LinearLayout.LayoutParams(DriveDeckUi.dp(getContext(),41),-1));
        bar.addView(yes,new LinearLayout.LayoutParams(DriveDeckUi.dp(getContext(),41),-1));
        no.setOnClickListener(v->{dismissSafety();cancel.run();});
        yes.setOnClickListener(v->{dismissSafety();confirm.run();});
        safetyBar=bar;
        addView(bar,new FrameLayout.LayoutParams(-1,-1));
        bar.setAlpha(0);bar.setTranslationY(getHeight()*.18f);
        bar.animate().alpha(1).translationY(0).setDuration(180).start();
        setFeedback(key,"confirm",message);
    }

    private TextView safetyButton(String glyph,int color,String description){
        TextView button=new TextView(getContext());button.setText(glyph);button.setTextSize(glyph.length()>1?14:24);button.setTextColor(color);
        button.setGravity(Gravity.CENTER);button.setContentDescription(description);return button;
    }

    private void dismissSafety(){
        if(safetyBar!=null){removeView(safetyBar);safetyBar=null;}
        safetyCancel=null;
    }
    @Override protected void onAttachedToWindow(){
        super.onAttachedToWindow();
        scheduleVehicleRead();
    }

    @Override protected void onWindowVisibilityChanged(int visibility){
        super.onWindowVisibilityChanged(visibility);
        scheduleVehicleRead();
    }

    private void scheduleVehicleRead(){
        removeCallbacks(readVehicle);
        if(isAttachedToWindow()&&getWindowVisibility()==VISIBLE&&VwLiveBridge.isTarget(root))post(readVehicle);
    }

    @Override protected void onDetachedFromWindow(){
        removeCallbacks(readVehicle);
        Runnable cancel=safetyCancel;dismissSafety();if(cancel!=null)cancel.run();
        super.onDetachedFromWindow();
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event){
        if(safetyBar!=null)return false;
        if(animating)return true;
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){
            touchX=event.getX();touchY=event.getY();swiping=false;direction=0;return false;
        }
        if(event.getActionMasked()==MotionEvent.ACTION_MOVE&&Math.abs(event.getX()-touchX)>android.view.ViewConfiguration.get(getContext()).getScaledTouchSlop()&&Math.abs(event.getX()-touchX)>Math.abs(event.getY()-touchY)){
            swiping=true;drag(event.getX()-touchX);return true;
        }
        return false;
    }

    private void drag(float distance){
        int width=getWidth();if(width<=0)return;
        direction=distance<0?1:-1;
        float offset=Math.max(-width,Math.min(width,distance));
        LinearLayout active=rows[page],next=rows[1-page];
        next.setVisibility(VISIBLE);
        active.setTranslationX(offset);
        next.setTranslationX(offset+direction*width);
    }

    private void settle(boolean change){
        if(!swiping)return;
        final int old=page,next=1-page;
        final float edge=direction*getWidth();
        animating=true;swiping=false;
        android.view.animation.DecelerateInterpolator easing=new android.view.animation.DecelerateInterpolator(1.5f);
        rows[old].animate().translationX(change?-edge:0).setDuration(240).setInterpolator(easing).start();
        rows[next].animate().translationX(change?0:edge).setDuration(240).setInterpolator(easing).withEndAction(()->{
            if(change){page=next;android.util.Log.i("DriveDeck","control page "+page);}
            rows[page].setTranslationX(0);rows[page].setVisibility(VISIBLE);
            rows[1-page].setVisibility(INVISIBLE);rows[1-page].setTranslationX(0);
            animating=false;direction=0;update();
        }).start();
    }

    @Override public boolean onTouchEvent(MotionEvent event){
        if(animating)return true;
        switch(event.getActionMasked()){
            case MotionEvent.ACTION_DOWN: touchX=event.getX();touchY=event.getY();swiping=false;return true;
            case MotionEvent.ACTION_MOVE:
                if(swiping||Math.abs(event.getX()-touchX)>android.view.ViewConfiguration.get(getContext()).getScaledTouchSlop()){
                    swiping=true;drag(event.getX()-touchX);
                }return true;
            case MotionEvent.ACTION_UP:
                settle(Math.abs(event.getX()-touchX)>Math.max(20,getWidth()*.10f));return true;
            case MotionEvent.ACTION_CANCEL: settle(false);return true;
            default:return true;
        }
    }
    @Override protected void onSizeChanged(int w,int h,int ow,int oh){
        super.onSizeChanged(w,h,ow,oh);
        if(h!=oh)post(this::update);
    }
}
