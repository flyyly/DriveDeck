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
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import java.io.InputStream;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.HashMap;

/** Two configurable pages. Icons are the original OEM UI artwork supplied with the reference APK. */
public final class ControlPager extends FrameLayout {
    private static final String[] KEYS={"lock","trunk","find","air","unlock","window","charge","flash"};
    private static final String[] TITLES={"车锁","后备箱","寻车","空调","解锁","车窗","充电","闪灯"};
    private final FrameLayout root;
    private final Map<String,Bitmap> images=new HashMap<>();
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
    private static int index(String key){for(int i=0;i<KEYS.length;i++)if(KEYS[i].equals(key))return i;return 0;}
    private static String slot(Context context,int idx){String value=prefs(context).getString("slot"+idx,KEYS[idx]);for(String key:KEYS)if(key.equals(value))return value;return KEYS[idx];}

    static void configure(Activity context){
        DriveDeckUi.showButtonEditor(context);
    }

    static String title(int idx){return TITLES[idx];}
    static String key(int idx){return KEYS[idx];}
    static int count(){return KEYS.length;}
    static int selection(Context context,int idx){return index(slot(context,idx));}
    static void save(Context context,int[] choices){
        SharedPreferences.Editor editor=prefs(context).edit();
        for(int i=0;i<choices.length;i++)editor.putString("slot"+i,KEYS[choices[i]]);
        editor.apply();
    }
    static Bitmap loadIcon(Context context,String key){
        try(InputStream in=context.getAssets().open("vw-controls/"+key+".png")){
            return BitmapFactory.decodeStream(in);
        }catch(Exception ignored){return null;}
    }

    private String semantic(Object button) throws ReflectiveOperationException{
        String label=String.valueOf(DriveDeckUi.field(button,"label")),key=String.valueOf(DriveDeckUi.field(button,"key"));String value=(label+" "+key).toLowerCase(Locale.ROOT);
        if(value.contains("解锁")||value.contains("unlock"))return "unlock";
        if(value.contains("车锁")||value.contains("锁车")||value.contains("落锁")||value.contains("lock"))return "lock";
        if(value.contains("后备箱")||value.contains("尾门")||value.contains("行李")||value.contains("trunk"))return "trunk";
        if(value.contains("寻车")||value.contains("鸣笛")||value.contains("喇叭")||value.contains("carfinder")||value.contains("search")||value.contains("horn"))return "find";
        if(value.contains("闪灯")||value.contains("flash"))return "flash";
        if(value.contains("空调")||value.contains("制冷")||value.contains("预热")||value.contains("climate")||value.contains("preparation")||value.contains("air"))return "air";
        if(value.contains("车窗")||value.contains("window"))return "window";
        if(value.contains("充电")||value.contains("charge"))return "charge";
        return "";
    }

    private int actualIndex(String key,List<?> actions) throws ReflectiveOperationException{
        int lockToggle=-1;
        for(int i=0;i<actions.size();i++){
            Object button=actions.get(i);String type=semantic(button);
            if(type.equals(key))return i;
            if((key.equals("lock")||key.equals("unlock"))&&(type.equals("lock")||type.equals("unlock"))&&String.valueOf(DriveDeckUi.field(button,"label")).contains("车锁"))lockToggle=i;
        }
        return lockToggle;
    }

    private Bitmap icon(String key){
        if(!images.containsKey(key))images.put(key,loadIcon(getContext(),key));
        return images.get(key);
    }

    private int color(String key,List<?> actions,int mapped){
        if(!key.equals("air"))return 0xffe0f1eb;
        String mode=VwLiveBridge.climate(root);
        if(mode.isEmpty()&&mapped>=0){
            try{mode=VwLiveBridge.climateMode(String.valueOf(DriveDeckUi.field(actions.get(mapped),"label")));}catch(Exception ignored){}
        }
        if(mode.equals("heat"))return 0xffffa45b;
        if(mode.equals("cool"))return 0xff63b8ff;
        return 0xffe0f1eb;
    }

    private static final int DEFAULT=0xffe0f1eb,ACCENT=0xff68e1c5,AMBER=0xffffbb6b,ERROR=0xffff7775;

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
            for(int p=0;p<2;p++){
                LinearLayout row=rows[p];
                for(int i=0;i<4;i++){
                    String key=slot(getContext(),p*4+i);
                    int mapped=actualIndex(key,actions);
                    boolean available=(mapped>=0&&(Boolean)DriveDeckUi.field(actions.get(mapped),"enabled"))||VwLiveBridge.available(root,key);
                    ControlIcon child=i<row.getChildCount()?(ControlIcon)row.getChildAt(i):null;
                    if(child==null||!key.equals(child.key)){
                        if(child!=null)row.removeViewAt(i);
                        child=new ControlIcon(key);
                        row.addView(child,i,new LinearLayout.LayoutParams(0,-1,1));
                    }
                    child.updateIcon("lock".equals(key)&&VwLiveBridge.unlocked(root)?"unlock":key,color(key,actions,mapped),active(key),available);
                }
            }
        }catch(Exception error){android.util.Log.w("DriveDeck","control pager",error);}
    }

    private final class ControlIcon extends ImageView{
        final String key;final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        String iconKey="";int tint=DEFAULT;boolean active,available;
        long stateChanged;
        ControlIcon(String key){
            super(ControlPager.this.getContext());this.key=key;
            setScaleType(ScaleType.FIT_CENTER);
            setOnClickListener(v->{
                if(!animating&&!swiping&&safetyBar==null){
                    performHapticFeedback(android.view.HapticFeedbackConstants.CONTEXT_CLICK);
                    setFeedback(key,"tap","");
                    activate(key);
                }
            });
        }
        void updateIcon(String nextIcon,int color,boolean nextActive,boolean nextAvailable){
            boolean changed=!iconKey.isEmpty()&&(!iconKey.equals(nextIcon)||color!=tint||active!=nextActive);
            if(!iconKey.equals(nextIcon)){iconKey=nextIcon;setImageBitmap(icon(nextIcon));}
            if(tint!=color||getImageTintList()==null){tint=color;setImageTintList(ColorStateList.valueOf(tint));}
            active=nextActive;available=nextAvailable;
            int pad=Math.round(ControlPager.this.getHeight()*.24f);
            if(pad<=0)pad=DriveDeckUi.dp(getContext(),6);
            if(getPaddingLeft()!=pad)setPadding(pad,pad,pad,pad);
            if(changed)stateChanged=SystemClock.uptimeMillis();
            setContentDescription(TITLES[index(key)]+(active?"，已开启":"")+(available?"":"，当前状态待同步"));
            invalidate();
        }
        private void ring(Canvas canvas,float x,float y,float radius,float start,float sweep,int color,int alpha,float width){
            paint.setStyle(Paint.Style.STROKE);paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeWidth(width);paint.setColor(color);paint.setAlpha(alpha);
            canvas.drawArc(new RectF(x-radius,y-radius,x+radius,y+radius),start,sweep,false,paint);
        }
        @Override protected void onDraw(Canvas canvas){
            long now=SystemClock.uptimeMillis();Feedback f=feedback.get(key);
            long elapsed=f==null?Long.MAX_VALUE:now-f.time;
            String phase=f==null?"":f.phase;
            boolean pending="pending".equals(phase)&&elapsed<25000;
            boolean tapped="tap".equals(phase)&&elapsed<280;
            boolean success=("success".equals(phase)||"already".equals(phase))&&elapsed<1150;
            boolean uncertain=("submitted".equals(phase)||"busy".equals(phase))&&elapsed<1050;
            boolean failed=("failed".equals(phase)||"unavailable".equals(phase)||"authorization".equals(phase)||"not_ready".equals(phase))&&elapsed<1100;
            boolean cancelled="cancelled".equals(phase)&&elapsed<550;
            boolean transition=now-stateChanged<380;
            float cx=getWidth()/2f,cy=getHeight()/2f,r=Math.min(getWidth(),getHeight())*.38f;
            float scale=1f;
            if(tapped)scale=.88f+.12f*Math.min(1,elapsed/160f);
            if(pending)scale=.94f+.035f*(float)Math.sin(elapsed*Math.PI/550);
            if(success){
                float t=Math.min(1,elapsed/430f);
                boolean closing=f.message.contains("关闭")||f.message.contains("上锁")||f.message.contains("停止");
                scale=1+(closing?-.16f:.18f)*(float)Math.sin(Math.PI*t);
            }
            if(transition)scale*=.86f+.14f*Math.min(1,(now-stateChanged)/300f);
            float dx=failed&&elapsed<330?4f*(float)Math.sin(elapsed*Math.PI/55)*(1-elapsed/330f):0;
            canvas.save();canvas.translate(dx,0);canvas.scale(scale,scale,cx,cy);
            if("air".equals(key)&&active)canvas.rotate((now%1800)*.2f,cx,cy);
            super.onDraw(canvas);canvas.restore();

            if(pending){
                ring(canvas,cx,cy,r,0,360,ACCENT,55,2f);
                ring(canvas,cx,cy,r,(elapsed%950)*360f/950-90,92,ACCENT,225,3f);
            }else if(success){
                float t=Math.min(1,elapsed/980f);
                boolean closing=f.message.contains("关闭")||f.message.contains("上锁")||f.message.contains("停止");
                float radius=r*(closing?1.10f-.3f*t:.80f+.3f*t);
                ring(canvas,cx,cy,radius,-90,360*Math.min(1,elapsed/220f),ACCENT,(int)(220*(1-t)),3f);
                if(elapsed<820){
                    float a=r*.73f,x=cx+a,y=cy-a;
                    paint.setColor(ACCENT);paint.setAlpha((int)(240*(1-elapsed/820f)));
                    paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2.5f);paint.setStrokeCap(Paint.Cap.ROUND);
                    canvas.drawLine(x-5,y,x-1,y+4,paint);canvas.drawLine(x-1,y+4,x+7,y-6,paint);
                }
            }else if(uncertain){
                float fade=1-Math.min(1,elapsed/1050f);
                ring(canvas,cx,cy,r,-90,245,AMBER,(int)(225*fade),2.8f);
            }else if(failed){
                float fade=1-Math.min(1,elapsed/1100f);
                ring(canvas,cx,cy,r,-90,360,ERROR,(int)(225*fade),3f);
            }else if(tapped||cancelled){
                float t=Math.min(1,elapsed/(tapped?280f:550f));
                ring(canvas,cx,cy,r*(.78f+.23f*t),0,360,tapped?ACCENT:AMBER,(int)(150*(1-t)),2f);
            }
            if(isShown()&&isAttachedToWindow()&&(pending||tapped||success||uncertain||failed||cancelled||transition||("air".equals(key)&&active)))postInvalidateDelayed(32);
        }
    }

    private void activate(String key){
        try{
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");int idx=actualIndex(key,actions);
            if(idx<0||!(Boolean)DriveDeckUi.field(actions.get(idx),"enabled")){
                if(VwLiveBridge.supports(root,key)){VwLiveBridge.confirm(root,key,TITLES[index(key)]);return;}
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
        TextView label=new TextView(getContext());label.setText("确认周边安全");label.setTextColor(AMBER);label.setTextSize(13);label.setGravity(Gravity.CENTER);
        bar.addView(label,new LinearLayout.LayoutParams(0,-1,1));
        TextView no=safetyButton("×",DEFAULT,"取消");TextView yes=safetyButton("✓",ACCENT,message+" 确认");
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
        TextView button=new TextView(getContext());button.setText(glyph);button.setTextSize(26);button.setTextColor(color);
        button.setGravity(Gravity.CENTER);button.setContentDescription(description);return button;
    }

    private void dismissSafety(){
        if(safetyBar!=null){removeView(safetyBar);safetyBar=null;}
        safetyCancel=null;
    }
    @Override protected void onDetachedFromWindow(){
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
