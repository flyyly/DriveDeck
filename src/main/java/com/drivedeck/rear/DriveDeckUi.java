package com.drivedeck.rear;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;


import android.graphics.Typeface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.ColorFilter;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.appwidget.AppWidgetHostView;
import org.json.JSONObject;
import org.json.JSONArray;
import java.io.InputStream;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;

/** The redesigned surfaces keep the existing approved vehicle-widget and projection actions. */
public final class DriveDeckUi {
    private static final int BG = 0xff0a1016;
    private static final int CARD = 0xff131d26;
    private static final int LINE = 0xff2c3c49;
    private static final int TEAL = 0xff68e1c5;
    private static final int WHITE = 0xfff1f6f7;
    private static final int MUTED = 0xffa5b6c1;
    private static final String VW = "com.dssomobile.oneApp";
    private static final String VW_PROVIDER = "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.";

    private DriveDeckUi() {}

    static Object field(Object target, String name) throws ReflectiveOperationException {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(target);
    }

    static void setField(Object target, String name, Object value) throws ReflectiveOperationException {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        field.set(target, value);
    }

    static Object call(Object target, String name, Class<?>[] types, Object... args) throws ReflectiveOperationException {
        Method method = target.getClass().getDeclaredMethod(name, types);
        method.setAccessible(true);
        return method.invoke(target, args);
    }

    static int dp(Context context, float value) {
        return Math.round(context.getResources().getDisplayMetrics().density * value);
    }

    private static GradientDrawable shape(int fill, int stroke, float radius) {
        GradientDrawable result = new GradientDrawable();
        result.setColor(fill);
        result.setCornerRadius(radius);
        if (stroke != 0) result.setStroke(1, stroke);
        return result;
    }

    private static TextView text(Context context, String value, float size, int color, boolean bold) {
        TextView view = new TextView(context);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setTypeface(Typeface.create("sans-serif", bold ? Typeface.BOLD : Typeface.NORMAL));
        view.setIncludeFontPadding(false);
        return view;
    }

    private static TextView button(Context context, String label, Runnable action) {
        TextView view = text(context, label, 14, WHITE, true);
        view.setGravity(Gravity.CENTER);
        view.setPadding(dp(context, 12), dp(context, 12), dp(context, 12), dp(context, 12));
        view.setBackground(shape(CARD, LINE, dp(context, 15)));
        view.setOnClickListener(v -> action.run());
        return view;
    }

    private static void run(Object panel, String method) {
        try { call(panel, method, new Class<?>[0]); }
        catch (ReflectiveOperationException | RuntimeException e) {
            Log.w("DriveDeck", method, e);
            Toast.makeText((Context) panel, "请检查车控应用及授权状态", Toast.LENGTH_SHORT).show();
        }
    }

    private static void openOfficial(Activity activity, Object panel) {
        try {
            String pkg = (String) call(panel, "castPackage", new Class<?>[0]);
            if (activity.getPackageManager().getLaunchIntentForPackage(pkg) == null) throw new IllegalStateException("车辆应用未安装");
            Intent intent = new Intent(Intent.ACTION_MAIN)
                    .setClassName(activity.getPackageName(), "com.drivedeck.rear.OpenLynk")
                    .putExtra("app", pkg)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ActivityOptions options = ActivityOptions.makeBasic();
            options.setLaunchDisplayId(0);
            activity.startActivity(intent, options.toBundle());
        } catch (Exception e) {
            Toast.makeText(activity, "无法打开原车 App，请在主屏检查安装状态", Toast.LENGTH_SHORT).show();
        }
    }

    private static LinearLayout column(Context context) {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private static void add(LinearLayout parent, View child, int margin) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.topMargin = margin;
        parent.addView(child, params);
    }

    private static void detach(View view) {
        if (view.getParent() instanceof ViewGroup) ((ViewGroup)view.getParent()).removeView(view);
    }

    public static void home(Activity panel) {
        try {
            LinearLayout root = (LinearLayout) field(panel, "homeBody");
            if (root.findViewWithTag("drive-deck-home") != null) return;
            root.setBackgroundColor(BG);
            root.setPadding(dp(panel, 20), dp(panel, 18), dp(panel, 20), dp(panel, 42));
            View name = (View) field(panel, "homePresetName");
            View mainCard = name;
            while (mainCard.getParent() != root && mainCard.getParent() instanceof View) mainCard = (View)mainCard.getParent();
            if (mainCard.getParent() != root) return;
            LinearLayout look = (LinearLayout) field(panel, "lookBox");
            LinearLayout background = (LinearLayout) field(panel, "backgroundBox");
            if (root.getChildCount() > 0 && root.getChildAt(0) != mainCard) root.removeViewAt(0);
            LinearLayout heading = column(panel);
            heading.setTag("drive-deck-home");
            TextView mark = text(panel, "驭屏", 35, WHITE, true);
            mark.setLetterSpacing(0.06f);
            add(heading, mark, 0);
            add(heading, text(panel, "DRIVEDECK  ·  背屏车控", 12, TEAL, true), dp(panel, 7));
            root.addView(heading, 0, new LinearLayout.LayoutParams(-1, -2));
            mainCard.setBackground(shape(CARD, LINE, dp(panel, 22)));
            if (mainCard.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) mainCard.getLayoutParams();
                lp.topMargin = dp(panel, 22);
                mainCard.setLayoutParams(lp);
            }
            TextView preset = (TextView) name;
            preset.setTextColor(WHITE);
            preset.setTextSize(25);
            ((TextView)field(panel,"homeState")).setTextColor(TEAL);
            TextView primary = (TextView)field(panel,"actionButton");
            primary.setTextColor(BG);
            primary.setBackground(shape(TEAL, 0, dp(panel, 14)));
            View mode3d=(View)field(panel,"mode3d"); View modeStatic=(View)field(panel,"modeStatic"); mode3d.setVisibility(View.GONE);modeStatic.setVisibility(View.GONE);if(mode3d.getParent() instanceof View)((View)mode3d.getParent()).setVisibility(View.GONE);
            LinearLayout quick = new LinearLayout(panel);
            quick.setOrientation(LinearLayout.HORIZONTAL);
            TextView bind = button(panel, "连接车控卡片", () -> run(panel, "pickCarWidget"));
            TextView official = button(panel, "背屏按钮设置", () -> ControlPager.configure(panel));
            LinearLayout.LayoutParams first = new LinearLayout.LayoutParams(0, dp(panel, 52), 1f);
            first.rightMargin = dp(panel, 10);
            quick.addView(bind, first);
            quick.addView(official, new LinearLayout.LayoutParams(0, dp(panel, 52), 1f));
            detach(look);
            if (background != null) detach(background);
            add(root, quick, dp(panel, 15));
            LinearLayout settings = column(panel);
            TextView expand = button(panel, "背屏设置   +", () -> {
                boolean opened = settings.getVisibility() != View.VISIBLE;
                settings.setVisibility(opened ? View.VISIBLE : View.GONE);
                TextView toggle = (TextView) root.findViewWithTag("drive-deck-settings");
                toggle.setText(opened ? "背屏设置   −" : "背屏设置   +");
            });
            expand.setTag("drive-deck-settings");
            add(root, expand, dp(panel, 12));
            add(settings, look, 0);
            if (background != null) add(settings, background, 0);
            settings.setVisibility(View.GONE);
            add(root, settings, 0);
            add(root, text(panel, "车控授权与执行由所选品牌官方 App 提供。", 12, MUTED, false), dp(panel, 18));
        } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck", "home layout", e); }
    }

    public static void setup(Activity panel) {
        try {
            LinearLayout root = (LinearLayout)field(panel, "setupBody");
            if(root==null || root.getChildCount()==0 || root.findViewWithTag("deck-setup-header")!=null)return;
            root.setBackgroundColor(0xff091319);
            root.setPadding(dp(panel, 22), dp(panel, 24), dp(panel, 22), dp(panel, 40));
            if(root.getChildAt(0) instanceof TextView) root.removeViewAt(0);
            LinearLayout header=column(panel); header.setTag("deck-setup-header");
            TextView brand=text(panel,"驭屏",34,WHITE,true);
            brand.setLetterSpacing(.07f); add(header,brand,0);
            add(header,text(panel,"连接车辆",21,WHITE,true),dp(panel,20));
            TextView desc=text(panel,"完成授权与车辆连接，即可在背屏查看车况、操作车辆。",14,MUTED,false);
            desc.setLineSpacing(dp(panel,3),1f);add(header,desc,dp(panel,8));
            root.addView(header,0,new LinearLayout.LayoutParams(-1,-2));
            int count=root.getChildCount();
            LinearLayout progress=new LinearLayout(panel); progress.setOrientation(LinearLayout.HORIZONTAL);
            for(int index=1;index<count;index++){
                View child=root.getChildAt(index); if(!(child instanceof LinearLayout))continue;
                LinearLayout card=(LinearLayout)child;
                boolean active=card.getAlpha()>.7f;
                boolean complete=false;
                if(card.getChildCount()>0 && card.getChildAt(0) instanceof LinearLayout){
                    LinearLayout row=(LinearLayout)card.getChildAt(0);
                    if(row.getChildCount()>0 && row.getChildAt(0) instanceof TextView){
                        TextView step=(TextView)row.getChildAt(0); step.setTextColor(active?TEAL:MUTED); step.setTextSize(13); step.setGravity(Gravity.CENTER);
                        step.setBackground(shape(active?0xff173d3c:0xff18252c,0,dp(panel,9))); row.getChildAt(0).setLayoutParams(new LinearLayout.LayoutParams(dp(panel,32),dp(panel,32)));
                    }
                    if(row.getChildCount()>1&&row.getChildAt(1) instanceof TextView){
                        TextView title=(TextView)row.getChildAt(1); String value=title.getText().toString();
                        if(value.contains("选择应用"))title.setText("选择车辆品牌");
                        else if(value.contains("投到背屏"))title.setText("启动背屏");
                        title.setTextColor(WHITE);title.setTextSize(18);title.setPadding(dp(panel,12),0,0,0);
                    }
                    if(row.getChildCount()>2&&row.getChildAt(2) instanceof TextView){
                        TextView state=(TextView)row.getChildAt(2);complete=state.getText().toString().startsWith("✓");
                        state.setTextColor(complete?TEAL:MUTED);state.setTextSize(12);state.setPadding(dp(panel,8),dp(panel,5),dp(panel,8),dp(panel,5));state.setBackground(shape(complete?0xff17423b:0xff23313a,0,dp(panel,12)));
                    }
                }
                View segment=new View(panel); segment.setBackground(shape(complete?TEAL:active?0xff357c71:0xff25333a,0,dp(panel,3)));
                LinearLayout.LayoutParams sp=new LinearLayout.LayoutParams(0,dp(panel,4),1);sp.rightMargin=dp(panel,5);progress.addView(segment,sp);
                card.setBackground(shape(active?0xff122329:0xff111d23,active?0xff315c58:0xff203039,dp(panel,19)));
                card.setPadding(dp(panel,17),dp(panel,17),dp(panel,17),dp(panel,17));
                card.setAlpha(active?1f:.72f);
                if(card.getLayoutParams() instanceof LinearLayout.LayoutParams){LinearLayout.LayoutParams lp=(LinearLayout.LayoutParams)card.getLayoutParams();lp.topMargin=dp(panel,13);card.setLayoutParams(lp);}
                for(int i=1;i<card.getChildCount();i++){
                    View v=card.getChildAt(i);
                    if(v instanceof TextView){TextView t=(TextView)v;
                        if(t.isClickable()){
                            if(!active||!t.isEnabled()){t.setVisibility(View.GONE);continue;}
                            String label=t.getText().toString();boolean secondary=label.contains("暂不")||label.contains("重新选择")||label.contains("手动");
                            t.setBackground(shape(secondary?0xff20363c:TEAL,0,dp(panel,12)));t.setTextColor(secondary?WHITE:0xff082922);t.setTextSize(15);t.setMinHeight(dp(panel,50));
                        }else{t.setTextColor(MUTED);t.setTextSize(13);t.setLineSpacing(dp(panel,3),1);}
                    }
                }
                if(!active&&card.getChildCount()<=2){TextView waiting=text(panel,"完成上一步后继续",12,MUTED,false);add(card,waiting,dp(panel,9));}
            }
            add(header,progress,dp(panel,22));
        } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck", "setup layout", e); }
    }

    private static int f(Object target, String key) throws ReflectiveOperationException { return (Integer)field(target, key); }

    private static void position(View v, int width, int height, int left, int top) {
        FrameLayout.LayoutParams old = (FrameLayout.LayoutParams) v.getLayoutParams();
        if (old != null && old.width == width && old.height == height && old.leftMargin == left && old.topMargin == top && old.gravity == (Gravity.TOP | Gravity.LEFT)) return;
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(width, height, Gravity.TOP | Gravity.LEFT);
        lp.leftMargin = left;
        lp.topMargin = top;
        v.setLayoutParams(lp);
    }

    private static final class StageGlow extends Drawable {
        private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        @Override public void draw(Canvas canvas){
            Rect b=getBounds();float w=b.width(),h=b.height();if(w<=0||h<=0)return;
            canvas.drawColor(0xff0b2526);
            paint.setShader(new RadialGradient(b.left+w*.67f,b.top+h*.47f,w*.90f,new int[]{0xff3f9b64,0xff226747,0xff174139,0xff0b2526},new float[]{0,.32f,.66f,1},Shader.TileMode.CLAMP));
            canvas.drawRect(b,paint);
            float floor=b.top+h*.70f;
            paint.setShader(new LinearGradient(0,floor,0,b.bottom,new int[]{0x66164136,0xff08191c},null,Shader.TileMode.CLAMP));
            canvas.drawRect(b.left,floor,b.right,b.bottom,paint);
            paint.setShader(null);
        }
        @Override public void setAlpha(int value){}
        @Override public void setColorFilter(ColorFilter filter){}
        @Override public int getOpacity(){return PixelFormat.OPAQUE;}
    }

    static void refresh(Object panel) {
        try {
            boolean ok=(Boolean)call(panel,"refreshWidget",new Class<?>[0]);
            if(!ok)ok=VwWidgetAdapter.requestUpdate((AppWidgetHostView)field(panel,"staticWidget"));
            if(ok)call(panel,"readWidgetSoon",new Class<?>[0]);
            Toast.makeText((Context)panel,ok?"正在同步车况":"请连接官方车控卡片",Toast.LENGTH_SHORT).show();
        }catch(Exception e){Log.w("DriveDeck","refresh",e);}
    }

    public static void rear(FrameLayout root) {
        if (root.getWidth() <= 0 || root.getHeight() <= 0) return;
        try {
            Activity context=(Activity)root.getContext();Object panel=field(root,"panel");
            int w=root.getWidth(),h=root.getHeight();
            int left=Math.max(f(root,"safeLeft"),Math.round(w*.31f));
            int right=Math.max(f(root,"safeRight"),Math.round(w*.035f));
            int top=Math.max(f(root,"safeTop"),Math.round(h*.075f));int usable=w-left-right;
            if(usable<w/3)return;
            LinearLayout hero=(LinearLayout)field(root,"hero");
            LinearLayout dock=(LinearLayout)field(root,"dock");
            TextView range=(TextView)field(root,"range"),unit=(TextView)field(root,"unit"),updated=(TextView)field(root,"updated"),charging=(TextView)field(root,"charging");
            range.setTypeface(Typeface.create("sans-serif-medium",Typeface.NORMAL));range.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.105f);range.setTextColor(WHITE);range.setIncludeFontPadding(false);
            unit.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.049f);unit.setTextColor(WHITE);
            charging.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.038f);charging.setTextColor(0xffa8e6c6);charging.setIncludeFontPadding(false);
            updated.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.036f);updated.setTextColor(MUTED);updated.setIncludeFontPadding(false);
            ((View)field(root,"facts")).setVisibility(View.GONE);
            hero.setScaleX(1);hero.setScaleY(1);position(hero,Math.round(usable*.75f),-2,left,top);hero.setOnClickListener(v->{v.performHapticFeedback(android.view.HapticFeedbackConstants.CONTEXT_CLICK);refreshPanel(root);});hero.setContentDescription("续航与电量，点击刷新车况");updated.setVisibility(View.GONE);
            ImageView energy=(ImageView)field(root,"energy");LinearLayout.LayoutParams lp=(LinearLayout.LayoutParams)energy.getLayoutParams();int bw=Math.round(usable*.39f),bh=Math.max(3,Math.round(h*.012f));if(lp.width!=bw||lp.height!=bh){lp.width=bw;lp.height=bh;lp.topMargin=Math.round(h*.008f);energy.setLayoutParams(lp);}
            int dockHeight=Math.round(h*.18f),dockTop=h-dockHeight-Math.max(f(root,"safeBottom"),Math.round(h*.045f));
            position(dock,usable,dockHeight,left,dockTop);dock.setBackground(null);dock.setPadding(0,0,0,0);
            ControlPager pager=root.findViewWithTag("deck-controls");
            if(pager==null){pager=new ControlPager(root);root.addView(pager,new FrameLayout.LayoutParams(-2,-2));}
            int controlHeight=Math.round(h*.155f), controlTop=Math.round(h*.785f);
            position(pager,usable,controlHeight,left,controlTop);pager.update();
            dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            TextView clock=(TextView)field(root,"clock");clock.setBackground(null);clock.setOnApplyWindowInsetsListener(null);clock.setTextColor(WHITE);clock.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.084f);clock.setGravity(Gravity.RIGHT|Gravity.TOP);clock.setPadding(0,0,0,0);clock.setMinimumHeight(0);clock.setMinHeight(0);clock.setIncludeFontPadding(false);
            int clockWidth=Math.round(usable*.34f);int clockLeft=w-right-clockWidth;position(clock,clockWidth,Math.round(h*.103f),clockLeft,top);
            TextView weekday=root.findViewWithTag("deck-weekday");
            if(weekday==null){weekday=text(context,"",12,0xffafc7c1,false);weekday.setTag("deck-weekday");weekday.setGravity(Gravity.RIGHT|Gravity.TOP);weekday.setOnClickListener(v->run(panel,"clockHome"));root.addView(weekday,new FrameLayout.LayoutParams(-2,-2));TextView day=weekday;clock.addTextChangedListener(new android.text.TextWatcher(){public void beforeTextChanged(CharSequence s,int start,int count,int after){}public void onTextChanged(CharSequence s,int start,int before,int count){day.setText(englishDay());}public void afterTextChanged(android.text.Editable text){}});}
            weekday.setText(englishDay());weekday.setTextColor(0xffafc7c1);weekday.setTextSize(TypedValue.COMPLEX_UNIT_PX,h*.040f);position(weekday,clockWidth,Math.round(h*.06f),clockLeft,top+Math.round(h*.103f));
            View backdrop=(View)field(root,"backdrop");if(!(backdrop.getForeground() instanceof StageGlow)&&!(backdrop.getForeground() instanceof SideScene))backdrop.setForeground(new StageGlow());
            root.setBackgroundColor(0xff071016);
            rearPicture(root);rearControls(root);
            ((View)field(root,"popup")).bringToFront();((View)field(root,"confirmation")).bringToFront();((View)field(root,"receipt")).bringToFront();
        }catch(ReflectiveOperationException|RuntimeException e){Log.w("DriveDeck","rear layout",e);}
    }

    private static String englishDay(){return new java.text.SimpleDateFormat("EEE",java.util.Locale.ENGLISH).format(new java.util.Date()).toUpperCase(java.util.Locale.ROOT);}
    public static boolean ownTouch(FrameLayout root,float x,float y){return true;}
    public static boolean forwardControls(FrameLayout root,android.view.MotionEvent event){
        try{
            ControlPager pager=root.findViewWithTag("deck-controls");if(pager==null||!root.isShown()||!pager.isShown())return false;
            int action=event.getActionMasked();
            if(action==android.view.MotionEvent.ACTION_DOWN){
                if(((View)field(root,"popup")).getVisibility()==View.VISIBLE||((View)field(root,"confirmation")).getVisibility()==View.VISIBLE)return false;
                Object pin=field(field(root,"panel"),"pinPad");if(pin!=null&&(Boolean)call(pin,"asking",new Class<?>[0]))return false;
                pager.forwarded=event.getX()>=pager.getLeft()&&event.getX()<pager.getRight()&&event.getY()>=pager.getTop()&&event.getY()<pager.getBottom();
            }
            if(!pager.forwarded)return false;
            android.view.MotionEvent copy=android.view.MotionEvent.obtain(event);copy.offsetLocation(-pager.getLeft(),-pager.getTop());try{pager.dispatchTouchEvent(copy);}finally{copy.recycle();}
            if(action==android.view.MotionEvent.ACTION_UP||action==android.view.MotionEvent.ACTION_CANCEL)pager.forwarded=false;
            return true;
        }catch(Exception e){Log.w("DriveDeck","control touch",e);return false;}
    }

    private static Bitmap unyx07Side;
    private static final class SideScene extends Drawable {
        final Bitmap image;final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
        SideScene(Bitmap image){this.image=image;}
        @Override public void draw(Canvas canvas){
            Rect b=getBounds();float w=b.width(),h=b.height();if(w<=0||h<=0)return;
            float imageWidth=w*.67f,scale=imageWidth/image.getWidth();
            float left=b.left+w*.30f,top=b.top+h*.255f,bottom=top+image.getHeight()*scale;
            android.graphics.BitmapShader shader=new android.graphics.BitmapShader(image,Shader.TileMode.CLAMP,Shader.TileMode.CLAMP);
            android.graphics.Matrix transform=new android.graphics.Matrix();transform.postScale(scale,scale);transform.postTranslate(left,top);shader.setLocalMatrix(transform);
            // Extend the actual scene pixels through the surrounding rear panel. The car is never faded or recolored.
            paint.setShader(shader);paint.setAlpha(255);canvas.drawRect(b,paint);
            // Darken only the space beyond the source image for clear status and control areas.
            if(top>b.top){paint.setShader(new LinearGradient(0,b.top,0,top,new int[]{0xee091b1c,0x00071116},null,Shader.TileMode.CLAMP));canvas.drawRect(b.left,b.top,b.right,top,paint);}
            if(bottom<b.bottom){paint.setShader(new LinearGradient(0,bottom,0,b.bottom,new int[]{0x00071116,0xf708191b,0xff071016},new float[]{0,.34f,1},Shader.TileMode.CLAMP));canvas.drawRect(b.left,bottom,b.right,b.bottom,paint);}
            paint.setShader(new LinearGradient(b.left,0,left,0,new int[]{0x48134b3c,0x00134b3c},null,Shader.TileMode.CLAMP));canvas.drawRect(b.left,b.top,left,b.bottom,paint);
            paint.setShader(null);
        }
        @Override public void setAlpha(int alpha){paint.setAlpha(alpha);}
        @Override public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter);}
        @Override public int getOpacity(){return PixelFormat.OPAQUE;}
    }

    private static Bitmap officialSide(Context context){
        if(unyx07Side==null){try(InputStream in=context.getAssets().open("unyx07-side.png")){unyx07Side=BitmapFactory.decodeStream(in);}catch(Exception error){Log.w("DriveDeck","side artwork",error);}}
        return unyx07Side;
    }

    public static void rearPicture(FrameLayout root){
        if(root.getWidth()<=0||root.getHeight()<=0)return;
        try{
            int w=root.getWidth(),h=root.getHeight(),left=Math.max(f(root,"safeLeft"),Math.round(w*.30f)),right=Math.max(f(root,"safeRight"),Math.round(w*.025f));
            ImageView image=(ImageView)field(root,"picture");Object panel=field(root,"panel");
            boolean vw=VW.equals(call(panel,"castPackage",new Class<?>[0]));
            if(vw){Bitmap art=officialSide(root.getContext());if(art!=null){View backdrop=(View)field(root,"backdrop");if(!(backdrop.getForeground() instanceof SideScene))backdrop.setForeground(new SideScene(art));image.setVisibility(View.GONE);return;}}
            View backdrop=(View)field(root,"backdrop");if(backdrop.getForeground() instanceof SideScene)backdrop.setForeground(new StageGlow());
            image.setPadding(left+Math.round(w*.018f),Math.round(h*.34f),right+Math.round(w*.018f),Math.round(h*.28f));
            android.graphics.ColorMatrix dark=new android.graphics.ColorMatrix(new float[]{.32f,0,0,0,0, 0,.42f,0,0,0, 0,0,.35f,0,0});
            image.setColorFilter(new android.graphics.ColorMatrixColorFilter(dark));
        }catch(ReflectiveOperationException|RuntimeException e){Log.w("DriveDeck","car layout",e);}
    }

    public static void beforeUpdate(FrameLayout root,JSONObject actual){
        try{setField(field(root,"panel"),"chargePreview",false);}catch(ReflectiveOperationException|RuntimeException e){Log.w("DriveDeck","charging preview",e);}
    }

    public static void afterUpdate(FrameLayout root,JSONObject actual){
        try{
            TextView range=(TextView)field(root,"range"),unit=(TextView)field(root,"unit"),charging=(TextView)field(root,"charging"),updated=(TextView)field(root,"updated"),hint=(TextView)field(root,"hint");
            if(actual==null){actual=VwLiveBridge.data(root);VwLiveBridge.poll(root);if(actual!=null&&!actual.optString("range").isEmpty()){range.setText(actual.optString("range"));range.setVisibility(View.VISIBLE);unit.setText(actual.optString("unit","km"));unit.setVisibility(View.VISIBLE);}}
            ImageView energy=(ImageView)field(root,"energy");String battery="";
            if(actual!=null){JSONArray facts=actual.optJSONArray("readings");if(facts!=null)for(int i=0;i<facts.length();i++){JSONObject fact=facts.optJSONObject(i);if(fact!=null&&"battery".equals(fact.optString("icon"))){String t=fact.optString("text");if(t.matches("[0-9]{1,3}(?:\\.[0-9]+)?\\s*[%％]")){battery=t;break;}}}}
            if(actual==null||actual.optString("range").isEmpty()){range.setText("—");range.setVisibility(View.VISIBLE);unit.setText("km");unit.setVisibility(View.VISIBLE);}
            if(!battery.isEmpty()){float value=Float.parseFloat(battery.replaceAll("[^0-9.]",""));energy.setImageLevel(Math.max(0,Math.min(10000,Math.round(value*100))));energy.setVisibility(View.VISIBLE);if(charging.getText().length()==0||charging.getVisibility()!=View.VISIBLE){charging.setText("电量 "+battery);charging.setVisibility(View.VISIBLE);}}
            else if(actual==null){energy.setVisibility(View.GONE);charging.setText("");charging.setVisibility(View.GONE);}
            updated.setVisibility(View.GONE);
            ((View)field(root,"facts")).setVisibility(View.GONE);
            // Keep the actionable status in the header, rather than showing a large message over the car.
            hint.setVisibility(View.GONE);
            rearPicture(root);rearControls(root);
        }catch(Exception e){Log.w("DriveDeck","rear data",e);}
    }

    private static void refreshPanel(FrameLayout root){try{Object panel=field(root,"panel");if(VW.equals(call(panel,"castPackage",new Class<?>[0]))){VwLiveBridge.refresh(root);AppWidgetHostView host=(AppWidgetHostView)field(panel,"staticWidget");VwWidgetAdapter.requestUpdate(host);}else refresh(panel);}catch(Exception e){Log.w("DriveDeck","refresh",e);}}

    public static void rearControls(FrameLayout root){
        try{
            LinearLayout dock=(LinearLayout)field(root,"dock");dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            ControlPager pager=root.findViewWithTag("deck-controls");if(pager!=null)pager.update();
        }catch(Exception e){Log.w("DriveDeck","pages",e);}
    }

    public static void homeData(Activity panel){
        try{
            FrameLayout rear=(FrameLayout)field(panel,"staticView");if(rear==null)return;
            JSONObject data=VwLiveBridge.data(rear);if(data==null)return;
            TextView range=(TextView)field(panel,"carRange"),facts=(TextView)field(panel,"carFacts"),note=(TextView)field(panel,"carNote");
            String value=data.optString("range");if(!value.isEmpty()){range.setText(value+" "+data.optString("unit","km"));range.setVisibility(View.VISIBLE);}
            JSONArray readings=data.optJSONArray("readings");if(readings!=null&&readings.length()>0){JSONObject fact=readings.optJSONObject(0);if(fact!=null){facts.setText(fact.optString("name")+" "+fact.optString("text"));facts.setVisibility(View.VISIBLE);}}
            note.setText("车况已同步");note.setVisibility(View.VISIBLE);
        }catch(Exception e){Log.w("DriveDeck","main readings",e);}
    }

    public static String buttonLabel(View icon, View container) {
        CharSequence description = icon == null ? null : icon.getContentDescription();
        if ((description == null || description.toString().trim().isEmpty()) && container != null) description=container.getContentDescription();
        String value = description == null ? "" : description.toString().trim();
        if (value.isEmpty()) value = shortVisibleText(container);
        return value.length() <= 12 ? value : "";
    }

    private static String shortVisibleText(View view) {
        if (view == null || view.getVisibility() != View.VISIBLE) return "";
        if (view instanceof TextView) {
            String value=((TextView)view).getText().toString().trim();
            if (!value.isEmpty() && value.length() <= 12) return value;
        }
        if (view instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)view;
            for(int i=0;i<group.getChildCount();i++) {
                String label=shortVisibleText(group.getChildAt(i));
                if(!label.isEmpty())return label;
            }
        }
        return "";
    }

    private static String[][] append(String[][] original, String[][] rows) {
        String[][] result=Arrays.copyOf(original, original.length+rows.length);
        System.arraycopy(rows,0,result,original.length,rows.length);
        return result;
    }

    public static String[][] widgetProfiles(String[][] original) {
        return append(original,new String[][] {
            {"vwanhui", "大众安徽", VW, VW_PROVIDER+"mid.OneAppWidgetMidProvider", "mid_layout_root|ll_status_no_login", "tv_veh_last_miles_mid", "tv_veh_last_miles_unit_mid", "", "tv_veh_last_charge_mid", "", "", "", "", "tv_tips_mid|tv_error_mid", "tv_update_time_mid", "", "", ""},
            {"vwanhui_big", "大众安徽", VW, VW_PROVIDER+"big.OneAppWidgetBigProvider", "big_layout_root|ll_status_no_login", "tv_veh_last_miles_big", "tv_veh_last_miles_unit_big", "", "tv_veh_last_charge_big", "", "", "", "", "tv_tips_big|tv_error_big", "tv_update_time_big", "", "", ""}
        });
    }

    public static int widgetHeight(String pkg, String provider, int height) { return VW.equals(pkg) ? (provider.contains(".big.") ? 380 : 180) : height; }

    public static String[][] widgetSlots(String[][] original) {
        String[][] slots=new String[12][];
        String[] variants={"_mid","_big",""};
        int row=0;
        for (String variant:variants) for(int number=1;number<=4;number++) {
            String index=number==1?"":"_"+number;
            slots[row++]=new String[]{VW,"ll_function"+index+variant,"bt_update"+index+variant,"","tv_update_loading_spinner"+index+variant,"","-1"};
        }
        return append(original,slots);
    }

    public static String[][] widgetPhotos(String[][] original) {
        return append(original,new String[][]{{VW,"iv_app_vehicle_picture_mid|iv_app_vehicle_picture_big|iv_app_vehicle_picture","mid_layout_root|big_layout_root|ll_status_no_login",""}});
    }

    public static String[][] widgetActions(String[][] original) {
        return append(original,new String[][]{{VW,"frame_notify_refresh_mid|rl_notify_refresh_mid|iv_notify_refresh_mid|frame_notify_refresh_big|rl_notify_refresh_big|iv_notify_refresh_big","","","",""}});
    }
}





