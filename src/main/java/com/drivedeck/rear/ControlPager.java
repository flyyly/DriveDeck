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
import android.widget.Toast;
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
    private final String[] lastState={"",""};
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

    void update(){
        try{
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");
            for(int p=0;p<2;p++){
                StringBuilder state=new StringBuilder();
                boolean[] available=new boolean[4];
                String[] keys=new String[4];
                int[] colors=new int[4];
                for(int i=0;i<4;i++){
                    keys[i]=slot(getContext(),p*4+i);
                    int mapped=actualIndex(keys[i],actions);
                    available[i]=(mapped>=0&&(Boolean)DriveDeckUi.field(actions.get(mapped),"enabled"))||VwLiveBridge.available(root,keys[i]);
                    colors[i]=color(keys[i],actions,mapped);
                    state.append('|').append(keys[i]).append(':').append(available[i]).append(':').append(colors[i]);
                    if("lock".equals(keys[i]))state.append(':').append(VwLiveBridge.unlocked(root));
                }
                LinearLayout row=rows[p];
                if(state.toString().equals(lastState[p])&&row.getChildCount()==4)continue;
                lastState[p]=state.toString();row.removeAllViews();
                for(int i=0;i<4;i++){
                    String key=keys[i];
                    ImageView iconView=new ImageView(getContext());
                    iconView.setImageBitmap(icon("lock".equals(key)&&VwLiveBridge.unlocked(root)?"unlock":key));iconView.setImageTintList(ColorStateList.valueOf(colors[i]));
                    iconView.setScaleType(ImageView.ScaleType.FIT_CENTER);iconView.setAlpha(1f);
                    iconView.setContentDescription(TITLES[index(key)]+(available[i]?"":"，暂不可用"));
                    int pad=Math.round(getHeight()*.24f);if(pad<=0)pad=DriveDeckUi.dp(getContext(),6);
                    iconView.setPadding(pad,pad,pad,pad);
                    iconView.setOnClickListener(v->{if(!animating&&!swiping){v.performHapticFeedback(android.view.HapticFeedbackConstants.CONTEXT_CLICK);activate(key);}});
                    row.addView(iconView,new LinearLayout.LayoutParams(0,-1,1));
                }
            }
        }catch(Exception error){android.util.Log.w("DriveDeck","control pager",error);}
    }

    private void activate(String key){
        try{
            if(key.equals("refresh")){DriveDeckUi.refresh(DriveDeckUi.field(root,"panel"));return;}
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");int idx=actualIndex(key,actions);
            if(idx<0||!(Boolean)DriveDeckUi.field(actions.get(idx),"enabled")){if(VwLiveBridge.supports(root,key)){VwLiveBridge.confirm(root,key,TITLES[index(key)]);return;}Toast.makeText(getContext(),"官方车控暂不可用「"+TITLES[index(key)]+"」",Toast.LENGTH_SHORT).show();return;}
            DriveDeckUi.call(root,"cancelControlConfirmation",new Class<?>[0]);DriveDeckUi.setField(root,"dockPage",idx/4);DriveDeckUi.call(root,"buildDock",new Class<?>[]{List.class},actions);
            LinearLayout dock=(LinearLayout)DriveDeckUi.field(root,"dock");dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            View target=dock.getChildAt(idx%4);if(target!=null)target.performClick();
        }catch(Exception error){android.util.Log.w("DriveDeck","control activation",error);Toast.makeText(getContext(),"车控卡片暂不可用",Toast.LENGTH_SHORT).show();}
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event){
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
        if(h!=oh){lastState[0]="";lastState[1]="";post(this::update);}
    }
}
