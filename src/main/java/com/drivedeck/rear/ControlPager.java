package com.drivedeck.rear;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;
import java.io.InputStream;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.HashMap;

/** Two configurable pages. Icons are the original OEM UI artwork supplied with the reference APK. */
public final class ControlPager extends LinearLayout {
    private static final String[] KEYS={"lock","trunk","find","air","unlock","window","charge","flash"};
    private static final String[] TITLES={"车锁","后备箱","寻车","空调","解锁","车窗","充电","闪灯"};
    private final FrameLayout root;
    private final Map<String,Bitmap> images=new HashMap<>();
    private int page;
    private float touchX,touchY;
    private boolean swiping;
    boolean forwarded;
    private String lastState="";

    ControlPager(FrameLayout root){super(root.getContext());this.root=root;setOrientation(HORIZONTAL);setGravity(Gravity.CENTER);setTag("deck-controls");setClickable(true);}
    private static SharedPreferences prefs(Context context){return context.getSharedPreferences("deck_buttons",Context.MODE_PRIVATE);}
    private static int index(String key){for(int i=0;i<KEYS.length;i++)if(KEYS[i].equals(key))return i;return 0;}
    private static String slot(Context context,int idx){String value=prefs(context).getString("slot"+idx,KEYS[idx]);for(String key:KEYS)if(key.equals(value))return value;return KEYS[idx];}

    static void configure(Activity context){
        LinearLayout content=new LinearLayout(context);content.setOrientation(VERTICAL);int p=DriveDeckUi.dp(context,17);content.setPadding(p,p,p,p);
        Spinner[] fields=new Spinner[8];
        for(int i=0;i<8;i++){
            if(i%4==0){TextView heading=new TextView(context);heading.setText(i==0?"第一页":"第二页 · 左右滑动切换");heading.setTextColor(0xff74d9c4);heading.setTextSize(15);heading.setPadding(0,p/2,0,p/2);content.addView(heading);}
            LinearLayout row=new LinearLayout(context);row.setGravity(Gravity.CENTER_VERTICAL);
            TextView label=new TextView(context);label.setText("位置 "+(i%4+1));label.setTextColor(0xffd6e3e7);row.addView(label,new LinearLayout.LayoutParams(0,-2,1));
            Spinner spinner=new Spinner(context);ArrayAdapter<String> adapter=new ArrayAdapter<>(context,android.R.layout.simple_spinner_dropdown_item,TITLES);spinner.setAdapter(adapter);spinner.setSelection(index(slot(context,i)));fields[i]=spinner;row.addView(spinner,new LinearLayout.LayoutParams(0,DriveDeckUi.dp(context,40),2));content.addView(row);
        }
        android.widget.ScrollView scroll=new android.widget.ScrollView(context);scroll.addView(content);
        new AlertDialog.Builder(context).setTitle("背屏按钮设置").setView(scroll).setNegativeButton("取消",null).setPositiveButton("保存",(dialog,which)->{
            SharedPreferences.Editor editor=prefs(context).edit();for(int i=0;i<8;i++)editor.putString("slot"+i,KEYS[fields[i].getSelectedItemPosition()]);editor.apply();Toast.makeText(context,"背屏按钮已保存",Toast.LENGTH_SHORT).show();
        }).show();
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
        if(!images.containsKey(key)){try(InputStream in=getContext().getAssets().open("vw-controls/"+key+".png")){images.put(key,BitmapFactory.decodeStream(in));}catch(Exception ignored){}}
        return images.get(key);
    }

    void update(){
        try{
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");StringBuilder state=new StringBuilder().append(page);
            int[] mapped=new int[4];boolean[] available=new boolean[4];String[] keys=new String[4];
            for(int i=0;i<4;i++){keys[i]=slot(getContext(),page*4+i);mapped[i]=actualIndex(keys[i],actions);available[i]=keys[i].equals("refresh")||(mapped[i]>=0&&(Boolean)DriveDeckUi.field(actions.get(mapped[i]),"enabled"))||VwLiveBridge.available(root,keys[i]);state.append('|').append(keys[i]).append(':').append(available[i]);}
            if(state.toString().equals(lastState)&&getChildCount()==4)return;
            lastState=state.toString();removeAllViews();
            for(int i=0;i<4;i++){
                String key=keys[i];ImageView iconView=new ImageView(getContext());iconView.setImageBitmap(icon(key));iconView.setImageTintList(ColorStateList.valueOf(0xffe0f1eb));iconView.setScaleType(ImageView.ScaleType.FIT_CENTER);iconView.setAlpha(available[i]?1f:.52f);iconView.setContentDescription(TITLES[index(key)]);
                int pad=Math.round(getHeight()*.24f);if(pad<=0)pad=DriveDeckUi.dp(getContext(),6);iconView.setPadding(pad,pad,pad,pad);
                iconView.setOnClickListener(v->activate(key));addView(iconView,new LinearLayout.LayoutParams(0,-1,1));
            }
        }catch(Exception error){android.util.Log.w("DriveDeck","control pager",error);}
    }

    private void activate(String key){
        try{
            if(key.equals("refresh")){DriveDeckUi.refresh(DriveDeckUi.field(root,"panel"));return;}
            List<?> actions=(List<?>)DriveDeckUi.field(root,"allControls");int idx=actualIndex(key,actions);
            if(idx<0||!(Boolean)DriveDeckUi.field(actions.get(idx),"enabled")){if(VwLiveBridge.available(root,key)){VwLiveBridge.confirm(root,key,TITLES[index(key)]);return;}Toast.makeText(getContext(),"官方车控暂不可用「"+TITLES[index(key)]+"」",Toast.LENGTH_SHORT).show();return;}
            DriveDeckUi.call(root,"cancelControlConfirmation",new Class<?>[0]);DriveDeckUi.setField(root,"dockPage",idx/4);DriveDeckUi.call(root,"buildDock",new Class<?>[]{List.class},actions);
            LinearLayout dock=(LinearLayout)DriveDeckUi.field(root,"dock");dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            View target=dock.getChildAt(idx%4);if(target!=null)target.performClick();
        }catch(Exception error){android.util.Log.w("DriveDeck","control activation",error);Toast.makeText(getContext(),"车控卡片暂不可用",Toast.LENGTH_SHORT).show();}
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){touchX=event.getX();touchY=event.getY();swiping=false;return false;}
        if(event.getActionMasked()==MotionEvent.ACTION_MOVE&&Math.abs(event.getX()-touchX)>Math.max(20,getWidth()*.06f)&&Math.abs(event.getX()-touchX)>Math.abs(event.getY()-touchY)){swiping=true;return true;}
        return false;
    }
    @Override public boolean onTouchEvent(MotionEvent event){
        if(event.getActionMasked()==MotionEvent.ACTION_DOWN){touchX=event.getX();touchY=event.getY();return true;}
        if(event.getActionMasked()==MotionEvent.ACTION_UP&&Math.abs(event.getX()-touchX)>Math.max(20,getWidth()*.06f)){page=1-page;lastState="";update();android.util.Log.i("DriveDeck","control page "+page);swiping=false;return true;}
        return true;
    }
    @Override protected void onSizeChanged(int w,int h,int ow,int oh){super.onSizeChanged(w,h,ow,oh);if(h!=oh){lastState="";post(this::update);}}
}
