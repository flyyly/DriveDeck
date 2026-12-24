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
import android.appwidget.AppWidgetProviderInfo;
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
    private static final int BG = 0xff111111;
    private static final int CARD = 0xff1c1c1c;
    private static final int LINE = 0xff343434;
    private static final int GOLD = 0xffefd184;
    private static final int WHITE = 0xfff5f3ef;
    private static final int MUTED = 0xffaaa9a6;
    private static final String VW = "com.dssomobile.oneApp";
    private static final String VW_PROVIDER = "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.";

    private static final android.os.Handler MAIN=new android.os.Handler(android.os.Looper.getMainLooper());
    private static long lastRearRecovery;

    /** Recover a lost app surface without taking focus away from the system rear screen. */
    public static void rearDestroyed(Activity screen,Activity panel){
        if(panel==null)return;
        try{
            if(field(panel,"rear")!=screen)return;
            setField(panel,"rear",null);
            recoverRear(panel,1800);
        }catch(ReflectiveOperationException error){Log.w("DriveDeck","disconnect rear surface",error);}
    }

    public static void rearStaged(Activity panel){recoverRear(panel,6000);}

    public static void rearWoke(Activity panel){
        try{
            if(field(panel,"rear")==null){
                recoverRear(panel,1800);
            }else{
                FrameLayout root=(FrameLayout)field(panel,"staticView");
                if(root!=null)VwLiveBridge.poll(root);
            }
        }catch(ReflectiveOperationException error){Log.w("DriveDeck","handle rear display wake",error);}
    }

    private static void recoverRear(Activity panel,long delay){
        MAIN.postDelayed(()->{
            if(panel.isDestroyed()||panel.isFinishing())return;
            try{
                if(!(Boolean)field(panel,"running")||(Boolean)field(panel,"staging")
                        ||(Boolean)field(panel,"rearHomeRequested")||field(panel,"rear")!=null)return;
                android.hardware.display.DisplayManager displays=panel.getSystemService(android.hardware.display.DisplayManager.class);
                android.view.Display rear=displays.getDisplay(1);
                long now=android.os.SystemClock.elapsedRealtime();
                if(rear==null||rear.getState()!=android.view.Display.STATE_ON||now-lastRearRecovery<15000)return;
                Class<?> shizuku=Class.forName("com.drivedeck.rear.Shizuku");
                java.lang.reflect.Method granted=shizuku.getDeclaredMethod("granted");
                granted.setAccessible(true);
                if(!(Boolean)granted.invoke(null))return;
                lastRearRecovery=now;
                setField(panel,"running",false);
                call(panel,"start",new Class<?>[0]);
                Log.i("DriveDeck","restarting lost rear surface");
            }catch(ReflectiveOperationException|RuntimeException error){Log.w("DriveDeck","recover rear surface",error);}
        },delay);
    }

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
        try{
            LinearLayout root=(LinearLayout)field(panel,"homeBody");
            if(root.findViewWithTag("deck-vehicle")!=null)return;
            root.setBackgroundColor(BG);root.setPadding(dp(panel,20),dp(panel,20),dp(panel,20),dp(panel,24));
            View name=(View)field(panel,"homePresetName");
            View mainCard=name;
            while(mainCard.getParent()!=root&&mainCard.getParent() instanceof View)mainCard=(View)mainCard.getParent();
            if(mainCard.getParent()!=root)return;
            LinearLayout background=(LinearLayout)field(panel,"backgroundBox");
            detach(mainCard);detach(background);
            root.removeAllViews();
            mainCard.setTag("deck-vehicle");mainCard.setBackground(shape(CARD,LINE,dp(panel,24)));
            root.addView(mainCard,new LinearLayout.LayoutParams(-1,-2));
            TextView preset=(TextView)name;preset.setTextColor(WHITE);preset.setTextSize(25);
            ((TextView)field(panel,"homeState")).setTextColor(GOLD);
            ((View)field(panel,"homeDetail")).setVisibility(View.GONE);
            View modes=(View)field(panel,"mode3d");
            if(modes.getParent() instanceof View)((View)modes.getParent()).setVisibility(View.GONE);
            TextView primary=(TextView)field(panel,"actionButton");
            primary.setTextColor(BG);primary.setBackground(shape(GOLD,0,dp(panel,14)));
            primary.setOnClickListener(v->{
                if(!shizukuGranted(panel)){selectTab(panel,true);return;}
                try{
                    android.content.SharedPreferences prefs=(android.content.SharedPreferences)field(panel,"prefs");
                    prefs.edit().putBoolean("setupDone",true).apply();
                    run(panel,"onPrimaryAction");
                }catch(Exception e){Log.w("DriveDeck","start panel",e);}
            });

            LinearLayout settings=column(panel);settings.setTag("deck-settings-page");
            add(root,settings,0);settings.setVisibility(View.GONE);
            add(settings,text(panel,"设置",28,WHITE,true),0);

            LinearLayout authorization=section(panel);
            add(authorization,text(panel,"Shizuku",17,WHITE,true),0);
            TextView status=text(panel,"",14,MUTED,false);status.setTag("deck-auth-state");add(authorization,status,dp(panel,8));
            TextView grant=button(panel,"授权 Shizuku",()->{run(panel,"setupShizuku");refreshAuthorization(panel);});
            grant.setTag("deck-auth-button");add(authorization,grant,dp(panel,12));
            add(settings,authorization,dp(panel,20));

            add(settings,text(panel,"车辆连接",14,MUTED,true),dp(panel,24));
            LinearLayout vehicle=section(panel);
            add(vehicle,settingLink(panel,"切换车辆应用",()->run(panel,"showPresetPicker")),0);
            add(vehicle,settingLink(panel,"连接车控卡片",()->{
                if(!shizukuGranted(panel)){Toast.makeText(panel,"请先授权 Shizuku",Toast.LENGTH_SHORT).show();return;}
                run(panel,"pickCarWidget");
            }),dp(panel,8));
            add(settings,vehicle,dp(panel,10));

            add(settings,text(panel,"背屏设置",14,MUTED,true),dp(panel,24));
            add(settings,settingLink(panel,"背屏按钮设置",()->ControlPager.configure(panel)),dp(panel,10));
            if(background!=null){
                background.setBackground(shape(CARD,LINE,dp(panel,18)));add(settings,background,dp(panel,12));
            }

            android.widget.ScrollView scroll=(android.widget.ScrollView)field(panel,"homeScroll");
            scroll.setFillViewport(true);
            FrameLayout frame=(FrameLayout)scroll.getParent();
            frame.setBackgroundColor(BG);
            LinearLayout nav=new LinearLayout(panel);nav.setTag("deck-navigation");
            nav.setGravity(Gravity.CENTER);nav.setBackground(shape(CARD,LINE,dp(panel,19)));
            nav.setPadding(dp(panel,8),dp(panel,4),dp(panel,8),dp(panel,4));
            nav.addView(navItem(panel,"车况",false),new LinearLayout.LayoutParams(0,-1,1));
            nav.addView(navItem(panel,"设置",true),new LinearLayout.LayoutParams(0,-1,1));
            FrameLayout.LayoutParams navParams=new FrameLayout.LayoutParams(-1,dp(panel,66),Gravity.BOTTOM);
            navParams.setMargins(dp(panel,16),0,dp(panel,16),dp(panel,10));frame.addView(nav,navParams);
            FrameLayout.LayoutParams scrollParams=(FrameLayout.LayoutParams)scroll.getLayoutParams();
            scrollParams.bottomMargin=dp(panel,86);scroll.setLayoutParams(scrollParams);
            selectTab(panel,false);refreshAuthorization(panel);
        }catch(Exception e){Log.w("DriveDeck","home layout",e);}
    }

    private static LinearLayout section(Context context){
        LinearLayout view=column(context);
        view.setBackground(shape(CARD,LINE,dp(context,18)));
        int pad=dp(context,16);view.setPadding(pad,pad,pad,pad);
        return view;
    }

    private static TextView settingLink(Context context,String label,Runnable action){
        TextView view=button(context,label+"   ›",action);
        view.setGravity(Gravity.CENTER_VERTICAL|Gravity.LEFT);
        view.setMinHeight(dp(context,54));return view;
    }

    private static View navItem(Activity panel,String label,boolean settings){
        LinearLayout item=column(panel);item.setGravity(Gravity.CENTER);item.setTag(settings?"deck-nav-settings":"deck-nav-car");
        NavGlyph glyph=new NavGlyph(panel,settings);item.addView(glyph,new LinearLayout.LayoutParams(dp(panel,25),dp(panel,25)));
        TextView title=text(panel,label,12,MUTED,true);title.setGravity(Gravity.CENTER);item.addView(title);
        item.setContentDescription(label);item.setOnClickListener(v->selectTab(panel,settings));return item;
    }

    private static final class NavGlyph extends View{
        private final boolean gear;private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        NavGlyph(Context context,boolean gear){super(context);this.gear=gear;}
        @Override protected void onDraw(Canvas c){
            super.onDraw(c);c.save();c.scale(getWidth()/24f,getHeight()/24f);
            paint.setColor(isSelected()?GOLD:MUTED);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(1.7f);paint.setStrokeCap(Paint.Cap.ROUND);paint.setStrokeJoin(Paint.Join.ROUND);
            if(gear){
                android.graphics.Path outline=new android.graphics.Path();
                for(int i=0;i<32;i++){double angle=i*Math.PI/16;float r=(i%4==0||i%4==3)?9.5f:7.5f;float x=12+(float)Math.cos(angle)*r,y=12+(float)Math.sin(angle)*r;if(i==0)outline.moveTo(x,y);else outline.lineTo(x,y);}
                outline.close();c.drawPath(outline,paint);c.drawCircle(12,12,3.2f,paint);
            }else{
                android.graphics.Path car=new android.graphics.Path();car.moveTo(3,12);car.lineTo(5.4f,6.8f);car.quadTo(6,5.2f,8,5.2f);car.lineTo(16,5.2f);car.quadTo(18,5.2f,18.6f,6.8f);car.lineTo(21,12);car.lineTo(21,18);car.lineTo(3,18);car.close();c.drawPath(car,paint);
                c.drawLine(3,12,21,12,paint);c.drawLine(6,15,8,15,paint);c.drawLine(16,15,18,15,paint);c.drawLine(5,18,5,20,paint);c.drawLine(19,18,19,20,paint);
            }
            c.restore();
        }
    }

    private static boolean shizukuGranted(Activity panel){
        try{return shizukuFlag("granted",new Class<?>[0]);}catch(Exception e){return false;}
    }
    private static boolean shizukuFlag(String name,Class<?>[] types,Object... args)throws Exception{
        Method m=Class.forName("com.drivedeck.rear.Shizuku").getDeclaredMethod(name,types);m.setAccessible(true);return (Boolean)m.invoke(null,args);
    }
    private static void refreshAuthorization(Activity panel){
        try{
            LinearLayout root=(LinearLayout)field(panel,"homeBody");
            TextView status=root.findViewWithTag("deck-auth-state"),button=root.findViewWithTag("deck-auth-button");
            if(status==null||button==null)return;
            boolean installed=shizukuFlag("installed",new Class<?>[]{Context.class},panel);
            boolean granted=shizukuGranted(panel),alive=shizukuFlag("alive",new Class<?>[0]);
            status.setText(granted?"已授权":!installed?"未安装":alive?"待授权":"服务未启动");status.setTextColor(granted?GOLD:MUTED);
            button.setText(granted?"已连接":!installed?"下载 Shizuku":alive?"授权 Shizuku":"打开 Shizuku");
            button.setEnabled(!granted);button.setAlpha(granted?.65f:1f);
        }catch(Exception e){Log.w("DriveDeck","authorization status",e);}
    }

    private static void selectTab(Activity panel,boolean settings){
        try{
            LinearLayout root=(LinearLayout)field(panel,"homeBody");
            View editor=root.findViewWithTag("deck-button-editor");
            if(editor!=null)root.removeView(editor);
            View picker=root.findViewWithTag("deck-picker");
            if(picker!=null)root.removeView(picker);
            View vehicle=root.findViewWithTag("deck-vehicle"),options=root.findViewWithTag("deck-settings-page");
            if(vehicle==null||options==null)return;
            vehicle.setVisibility(settings?View.GONE:View.VISIBLE);options.setVisibility(settings?View.VISIBLE:View.GONE);
            android.widget.ScrollView scroll=(android.widget.ScrollView)field(panel,"homeScroll");
            FrameLayout frame=(FrameLayout)scroll.getParent();LinearLayout nav=frame.findViewWithTag("deck-navigation");
            View pickerHeader=frame.findViewWithTag("deck-picker-header");if(pickerHeader!=null)frame.removeView(pickerHeader);
            if(nav!=null){
                nav.setVisibility(View.VISIBLE);
                for(int i=0;i<2;i++){
                    LinearLayout item=(LinearLayout)nav.getChildAt(i);
                    boolean active= settings==(i==1);item.setBackground(shape(active?0xff332d20:CARD,0,dp(panel,12)));
                    View glyph=item.getChildAt(0);glyph.setSelected(active);glyph.invalidate();((TextView)item.getChildAt(1)).setTextColor(active?GOLD:MUTED);
                }
            }
            FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)scroll.getLayoutParams();lp.topMargin=0;lp.bottomMargin=dp(panel,86);scroll.setLayoutParams(lp);
            scroll.scrollTo(0,0);refreshAuthorization(panel);
        }catch(Exception e){Log.w("DriveDeck","switch tab",e);}
    }

    public static void showPage(Activity panel,String page){
        try{
            setField(panel,"pageName","home");
            ((View)field(panel,"setupScroll")).setVisibility(View.GONE);
            ((View)field(panel,"settingsScroll")).setVisibility(View.GONE);
            ((View)field(panel,"advancedScroll")).setVisibility(View.GONE);
            ((View)field(panel,"homeScroll")).setVisibility(View.VISIBLE);
            selectTab(panel,!"home".equals(page));
            run(panel,"updateHome");
        }catch(Exception e){Log.w("DriveDeck","show page",e);}
    }

    public static boolean back(Activity panel){
        try{
            LinearLayout root=(LinearLayout)field(panel,"homeBody");
            if(root.findViewWithTag("deck-button-editor")!=null){selectTab(panel,true);return true;}
            PickerPage picker=root.findViewWithTag("deck-picker");
            if(picker!=null){selectTab(panel,picker.returnToSettings);return true;}
            View settings=root.findViewWithTag("deck-settings-page");
            if(settings!=null&&settings.getVisibility()==View.VISIBLE){selectTab(panel,false);return true;}
        }catch(Exception ignored){}
        return false;
    }

    public static void updateHomeStyle(Activity panel){
        try{
            ((View)field(panel,"homeDetail")).setVisibility(View.GONE);
            if(!shizukuGranted(panel)){
                TextView state=(TextView)field(panel,"homeState"),primary=(TextView)field(panel,"actionButton");
                state.setText("待连接");primary.setText("前往设置");primary.setContentDescription("前往设置");
            }
            refreshAuthorization(panel);
        }catch(Exception e){Log.w("DriveDeck","home style",e);}
    }

    private static final class PickerPage extends LinearLayout{
        final Activity panel;final boolean returnToSettings;final LinearLayout header;
        PickerPage(Activity panel,String title,boolean returnToSettings){
            super(panel);this.panel=panel;this.returnToSettings=returnToSettings;
            setOrientation(VERTICAL);setTag("deck-picker");
            header=new LinearLayout(panel);header.setGravity(Gravity.CENTER_VERTICAL);header.setTag("deck-picker-header");
            header.setBackgroundColor(BG);header.setPadding(dp(panel,20),dp(panel,12),dp(panel,20),dp(panel,6));
            TextView back=button(panel,"‹",this::close);back.setContentDescription("返回");
            header.addView(back,new LinearLayout.LayoutParams(dp(panel,44),dp(panel,44)));
            TextView heading=text(panel,title,22,WHITE,true);
            LinearLayout.LayoutParams hp=new LinearLayout.LayoutParams(0,-2,1);hp.leftMargin=dp(panel,14);
            header.addView(heading,hp);
        }
        void close(){selectTab(panel,returnToSettings);}
    }

    private static PickerPage openPicker(Activity panel,String title)throws Exception{
        LinearLayout root=(LinearLayout)field(panel,"homeBody");
        View vehicle=root.findViewWithTag("deck-vehicle"),settings=root.findViewWithTag("deck-settings-page");
        PickerPage prior=root.findViewWithTag("deck-picker");
        boolean fromSettings=prior!=null?prior.returnToSettings:settings.getVisibility()==View.VISIBLE;
        if(prior!=null)root.removeView(prior);
        vehicle.setVisibility(View.GONE);settings.setVisibility(View.GONE);
        android.widget.ScrollView scroll=(android.widget.ScrollView)field(panel,"homeScroll");
        FrameLayout frame=(FrameLayout)scroll.getParent();
        frame.findViewWithTag("deck-navigation").setVisibility(View.GONE);
        View oldHeader=frame.findViewWithTag("deck-picker-header");if(oldHeader!=null)frame.removeView(oldHeader);
        FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)scroll.getLayoutParams();lp.topMargin=dp(panel,64);lp.bottomMargin=0;scroll.setLayoutParams(lp);
        PickerPage picker=new PickerPage(panel,title,fromSettings);add(root,picker,0);
        frame.addView(picker.header,new FrameLayout.LayoutParams(-1,dp(panel,64),Gravity.TOP));
        scroll.scrollTo(0,0);return picker;
    }

    private static final class VehicleApp{
        final Object preset;
        final String name,pkg,sort;
        final boolean installed,selected;
        VehicleApp(Activity panel,Object preset,String active)throws Exception{
            this.preset=preset;name=String.valueOf(field(preset,"name"));pkg=String.valueOf(field(preset,"pkg"));
            selected=pkg.equals(active);installed=panel.getPackageManager().getLaunchIntentForPackage(pkg)!=null;
            sort=alphabetical(name);
        }
        VehicleApp(Activity panel,JSONObject item,String active)throws Exception{
            preset=null;JSONObject entry=item.getJSONObject("preset");
            name=entry.getString("name");pkg=entry.getString("package");selected=pkg.equals(active);
            installed=panel.getPackageManager().getLaunchIntentForPackage(pkg)!=null;
            sort=alphabetical(name);
        }
    }

    private static String alphabetical(String name){
        if(name.startsWith("长安"))return "changan"+alphabetical(name.substring(2));
        if(name.startsWith("长城"))return "changcheng"+alphabetical(name.substring(2));
        if(name.startsWith("乐道"))return "ledao";
        try{
            return android.icu.text.Transliterator.getInstance("Han-Latin; NFD; [:Nonspacing Mark:] Remove; NFC; Lower()")
                    .transliterate(name).replaceAll("[^a-z0-9]","");
        }catch(Exception ignored){return name.toLowerCase(java.util.Locale.ROOT);}
    }

    private static List<VehicleApp> vehicleApps(Activity panel)throws Exception{
        Class<?> type=Class.forName("com.drivedeck.rear.PresetStore");
        Method apps=type.getDeclaredMethod("apps",Context.class,android.content.SharedPreferences.class);apps.setAccessible(true);
        List<?> presets=(List<?>)apps.invoke(null,panel,field(panel,"prefs"));
        String active=(String)call(panel,"castPackage",new Class<?>[0]);
        java.util.LinkedHashMap<String,VehicleApp> byPackage=new java.util.LinkedHashMap<>();
        for(Object preset:presets){
            VehicleApp app=new VehicleApp(panel,preset,active);byPackage.put(app.pkg,app);
        }
        // Keep catalog entries visible even before an integration has been enabled.
        try(InputStream input=panel.getAssets().open("drivedeck-presets.json")){
            java.io.ByteArrayOutputStream bytes=new java.io.ByteArrayOutputStream();
            byte[] buffer=new byte[4096];int count;while((count=input.read(buffer))!=-1)bytes.write(buffer,0,count);
            JSONArray catalog=new JSONObject(new String(bytes.toByteArray(),java.nio.charset.StandardCharsets.UTF_8)).getJSONArray("items");
            for(int i=0;i<catalog.length();i++){
                VehicleApp app=new VehicleApp(panel,catalog.getJSONObject(i),active);
                byPackage.putIfAbsent(app.pkg,app);
            }
        }
        java.util.ArrayList<VehicleApp> result=new java.util.ArrayList<>(byPackage.values());
        result.sort(java.util.Comparator.comparing((VehicleApp app)->app.sort).thenComparing(app->app.name));
        return result;
    }

    private static final java.util.Map<String,String> BRAND_IDS=new java.util.HashMap<>();
    static{
        String[][] brands={{"com.lynkco.customer","lynk"},{"com.geelygalaxy.customer","galaxy"},{"com.geely.consumer","geely"},{"com.zeekrlife.mobile","zeekr"},
                {"com.chehejia.oc.m01","lixiang"},{"deepal.com.cn.app","deepal"},{"com.changan.uni","changan"},{"com.gwm.fusion","gwm"},{"cn.com.weilaihui3","nio"},
                {"com.nio.alps","onvo"},{"com.dahua.leapmotor","leapmotor"},{"com.voyah.fassistant","voyah"},{"com.byd.aeri.caranywhere","byd"},{"com.digitalmall.chery","chery"},
                {"com.avatar.buyer.client","avatr"},{"com.xiaopeng.mycarinfo","xpeng"},{"com.saicmotor.mg","mg"},{"com.mi.car.mobile","xiaomi"},{"com.changan.oushangCos1","qiyuan"},
                {"cn.volvo.vcc","volvo"},{"com.saicmotor.tocapp","roewe"},{"com.nio.fy","firefly"},{"com.immotors.lapp","zhiji"},{"com.sunao.qm.qm_android","hongqi"},
                {"com.chery.icar","icar"},{"com.dfmc.dfpv.sapp","yipai"},{"com.bjev.arcfox","arcfox"},{"com.gacne.www","aion"},{"com.jiduauto.app","jiyue"},{VW,"vwanhui"}};
        for(String[] brand:brands)BRAND_IDS.put(brand[0],brand[1]);
    }

    private static ImageView brandBadge(Activity panel,String pkg,int size){
        ImageView icon=new ImageView(panel);icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        String id=BRAND_IDS.get(pkg);
        icon.setBackground(shape("yipai".equals(id)?0xff27333e:0xffeef2f2,0,dp(panel,13)));
        int pad=dp(panel,5);icon.setPadding(pad,pad,pad,pad);
        boolean supplied=false;
        if(id!=null)try(InputStream input=panel.getAssets().open("brand-logos/"+id+".png")){
            Bitmap bitmap=BitmapFactory.decodeStream(input);if(bitmap!=null){icon.setImageBitmap(bitmap);supplied=true;}
        }catch(Exception ignored){}
        if(!supplied)try{icon.setImageDrawable(panel.getPackageManager().getApplicationIcon(pkg));}catch(Exception ignored){}
        icon.setLayoutParams(new LinearLayout.LayoutParams(dp(panel,size),dp(panel,size)));
        return icon;
    }

    public static void showVehiclePicker(Activity panel){
        try{
            PickerPage page=openPicker(panel,"选择应用");
            List<VehicleApp> apps=vehicleApps(panel);
            final TextView summary=text(panel,"",13,MUTED,false);
            // Alphabetical grid stays expanded so every vehicle app is available in one list.
            for(int start=0;start<apps.size();start+=3){
                LinearLayout row=new LinearLayout(panel);
                for(int column=0;column<3;column++){
                    int index=start+column;
                    LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,dp(panel,118),1);
                    if(column>0)lp.leftMargin=dp(panel,9);
                    if(index>=apps.size()){row.addView(new View(panel),lp);continue;}
                    VehicleApp app=apps.get(index);
                    LinearLayout tile=column(panel);tile.setGravity(Gravity.CENTER);tile.setPadding(dp(panel,3),dp(panel,8),dp(panel,3),dp(panel,8));
                    tile.setBackground(shape(app.selected?0xff332d20:CARD,app.selected?GOLD:LINE,dp(panel,15)));
                    tile.addView(brandBadge(panel,app.pkg,54));
                    TextView label=text(panel,app.name,13,WHITE,true);label.setGravity(Gravity.CENTER);label.setSingleLine(true);
                    add(tile,label,dp(panel,7));
                    TextView status=text(panel,app.selected?"当前应用":app.installed?(app.preset==null?"待适配":"已安装"):"未安装",11,app.selected?GOLD:MUTED,false);status.setGravity(Gravity.CENTER);
                    add(tile,status,dp(panel,4));
                    tile.setContentDescription(app.name+" "+status.getText());
                    if(app.installed&&app.preset!=null){
                        tile.setOnClickListener(v->{
                            try{page.close();call(panel,"switchPreset",new Class<?>[]{app.preset.getClass()},app.preset);}
                            catch(Exception e){Log.w("DriveDeck","switch vehicle",e);}
                        });
                    }
                    row.addView(tile,lp);
                }
                add(page,row,dp(panel,start==0?0:10));
            }
            if(apps.isEmpty()){summary.setText("暂无车辆应用");add(page,summary,dp(panel,24));}
        }catch(Exception e){Log.w("DriveDeck","vehicle picker",e);}
    }

    private static Object profile(AppWidgetProviderInfo info)throws Exception{
        Class<?> type=Class.forName("com.drivedeck.rear.CarWidgetProfile");
        Method match=type.getDeclaredMethod("forProvider",AppWidgetProviderInfo.class);match.setAccessible(true);return match.invoke(null,info);
    }

    private static AppWidgetProviderInfo boundWidget(Activity panel,String pkg)throws Exception{
        android.content.SharedPreferences prefs=(android.content.SharedPreferences)field(panel,"prefs");
        Method key=panel.getClass().getDeclaredMethod("carWidgetKey",String.class);key.setAccessible(true);
        int id=prefs.getInt((String)key.invoke(null,pkg),0);
        return android.appwidget.AppWidgetManager.getInstance(panel).getAppWidgetInfo(id);
    }

    public static boolean skipVwMakerPreview(Activity panel){
        boolean vw=false;
        try{
            String pkg=(String)call(panel,"castPackage",new Class<?>[0]);vw=VW.equals(pkg);if(!vw)return false;
            android.content.SharedPreferences prefs=(android.content.SharedPreferences)field(panel,"prefs");
            int actual=prefs.getInt("carWidget:"+pkg,0);
            android.appwidget.AppWidgetManager manager=android.appwidget.AppWidgetManager.getInstance(panel);
            android.appwidget.AppWidgetHost host=(android.appwidget.AppWidgetHost)field(panel,"makerHost");
            if(host!=null){
                host.stopListening();setField(panel,"makerHost",null);setField(panel,"makerCard",null);
            }
            // Only the former home-preview host is examined; the live rear host is separate.
            int preview=prefs.getInt("homeWidget:"+pkg,0);
            if(preview>0&&preview!=actual){
                AppWidgetProviderInfo info=manager.getAppWidgetInfo(preview);
                if(info!=null&&pkg.equals(info.provider.getPackageName())){
                    android.appwidget.AppWidgetHost retired=new android.appwidget.AppWidgetHost(panel,0x4359);
                    for(int id:retired.getAppWidgetIds())if(id==preview){retired.deleteAppWidgetId(id);break;}
                }
                prefs.edit().remove("homeWidget:"+pkg).apply();
            }
            View box=(View)field(panel,"makerBox");if(box!=null)box.setVisibility(View.GONE);
            return true;
        }catch(Exception e){Log.w("DriveDeck","retired VW widget preview",e);return vw;}
    }

    public static void showWidgetPicker(Activity panel){
        try{
            PickerPage page=openPicker(panel,"官方车况小组件");
            String pkg=(String)call(panel,"castPackage",new Class<?>[0]);
            String name=(String)call(panel,"castAppName",new Class<?>[0]);
            android.appwidget.AppWidgetManager manager=android.appwidget.AppWidgetManager.getInstance(panel);
            AppWidgetProviderInfo current=boundWidget(panel,pkg);
            java.util.LinkedHashMap<String,AppWidgetProviderInfo> choices=new java.util.LinkedHashMap<>();
            for(AppWidgetProviderInfo info:manager.getInstalledProviders()){
                if(info.provider==null||!pkg.equals(info.provider.getPackageName())||profile(info)==null)continue;
                String label=info.loadLabel(panel.getPackageManager());
                AppWidgetProviderInfo previous=choices.get(label);
                boolean selected=current!=null&&current.provider.equals(info.provider);
                boolean priorSelected=current!=null&&previous!=null&&current.provider.equals(previous.provider);
                boolean prefer=previous==null||selected||(!priorSelected&&(VW.equals(pkg)?info.provider.getClassName().contains(".mid."):info.minHeight>previous.minHeight));
                if(prefer)choices.put(label,info);
            }
            if(choices.isEmpty()){
                LinearLayout empty=section(panel);add(empty,text(panel,name,18,WHITE,true),0);
                add(empty,text(panel,"暂无可用车况小组件",14,MUTED,false),dp(panel,10));
                add(page,empty,0);return;
            }
            for(java.util.Map.Entry<String,AppWidgetProviderInfo> entry:choices.entrySet()){
                final AppWidgetProviderInfo widget=entry.getValue();
                boolean selected=current!=null&&current.provider.equals(widget.provider);
                LinearLayout card=new LinearLayout(panel);card.setGravity(Gravity.CENTER_VERTICAL);int pad=dp(panel,16);
                card.setPadding(pad,pad,pad,pad);card.setBackground(shape(selected?0xff332d20:CARD,selected?GOLD:LINE,dp(panel,18)));
                card.addView(brandBadge(panel,pkg,58));
                LinearLayout copy=column(panel);LinearLayout.LayoutParams cp=new LinearLayout.LayoutParams(0,-2,1);cp.leftMargin=dp(panel,14);
                add(copy,text(panel,entry.getKey(),17,WHITE,true),0);
                add(copy,text(panel,name,13,MUTED,false),dp(panel,6));card.addView(copy,cp);
                TextView state=text(panel,selected?"已连接":"连接",13,GOLD,true);state.setGravity(Gravity.CENTER);card.addView(state);
                card.setContentDescription(name+" "+entry.getKey()+" "+state.getText());
                card.setOnClickListener(v->{
                    try{
                        call(panel,"dropPendingBind",new Class<?>[0]);setField(panel,"bindingCarWidget",true);
                        call(panel,"bindRearWidget",new Class<?>[]{AppWidgetProviderInfo.class},widget);
                        page.close();
                    }catch(Exception e){Log.w("DriveDeck","connect vehicle widget",e);}
                });
                add(page,card,dp(panel,page.getChildCount()==0?0:12));
            }
        }catch(Exception e){Log.w("DriveDeck","widget picker",e);}
    }

    static void showButtonEditor(Activity panel){
        try{
            LinearLayout root=(LinearLayout)field(panel,"homeBody");
            View old=root.findViewWithTag("deck-button-editor");if(old!=null)root.removeView(old);
            root.findViewWithTag("deck-vehicle").setVisibility(View.GONE);
            root.findViewWithTag("deck-settings-page").setVisibility(View.GONE);
            android.widget.ScrollView scroll=(android.widget.ScrollView)field(panel,"homeScroll");
            FrameLayout frame=(FrameLayout)scroll.getParent();frame.findViewWithTag("deck-navigation").setVisibility(View.GONE);
            FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)scroll.getLayoutParams();lp.bottomMargin=0;scroll.setLayoutParams(lp);
            ButtonEditor editor=new ButtonEditor(panel);editor.setTag("deck-button-editor");add(root,editor,0);scroll.scrollTo(0,0);
        }catch(Exception e){Log.w("DriveDeck","button editor",e);}
    }

    private static final class ButtonEditor extends LinearLayout{
        private final Activity panel;
        private final int[] choices;
        private final LinearLayout[] positions=new LinearLayout[8];
        private final LinearLayout[] options=new LinearLayout[ControlPager.count()];
        private final TextView selection;
        private int active;
        ButtonEditor(Activity panel){
            super(panel);this.panel=panel;setOrientation(VERTICAL);
            choices=ControlPager.selection(panel);
            LinearLayout header=new LinearLayout(panel);header.setGravity(Gravity.CENTER_VERTICAL);
            TextView back=button(panel,"‹",()->selectTab(panel,true));back.setContentDescription("返回设置");header.addView(back,new LinearLayout.LayoutParams(dp(panel,44),dp(panel,44)));
            TextView title=text(panel,"背屏按钮设置",21,WHITE,true);LinearLayout.LayoutParams titleLp=new LinearLayout.LayoutParams(0,-2,1);titleLp.leftMargin=dp(panel,13);header.addView(title,titleLp);
            TextView save=button(panel,"保存",()->{
                ControlPager.save(panel,choices);
                try{
                    FrameLayout rear=(FrameLayout)field(panel,"staticView");
                    if(rear!=null)rearControls(rear);
                }catch(ReflectiveOperationException error){Log.w("DriveDeck","apply rear shortcuts",error);}
                selectTab(panel,true);
                Toast.makeText(panel,"背屏按钮已保存",Toast.LENGTH_SHORT).show();
            });save.setTextColor(BG);save.setBackground(shape(GOLD,0,dp(panel,12)));header.addView(save,new LinearLayout.LayoutParams(dp(panel,75),dp(panel,44)));add(this,header,0);
            add(this,text(panel,"先选择背屏位置，再从下方添加快捷车控。",14,MUTED,false),dp(panel,20));
            for(int p=0;p<2;p++){
                add(this,text(panel,p==0?"第一页":"第二页",15,GOLD,true),dp(panel,20));
                LinearLayout row=new LinearLayout(panel);
                for(int i=0;i<4;i++){
                    final int slot=p*4+i;positions[slot]=tile(panel,choices[slot],()->{active=slot;render();});
                    LinearLayout.LayoutParams cell=new LinearLayout.LayoutParams(0,dp(panel,78),1);if(i>0)cell.leftMargin=dp(panel,8);row.addView(positions[slot],cell);
                }
                add(this,row,dp(panel,10));
            }
            selection=text(panel,"",15,WHITE,true);add(this,selection,dp(panel,28));
            add(this,text(panel,"可用功能取决于车型和官方应用的快捷车控。",12,MUTED,false),dp(panel,8));
            for(int start=0;start<options.length;start+=4){
                LinearLayout row=new LinearLayout(panel);
                for(int i=0;i<4;i++){
                    final int option=start+i;
                    View cellView=new View(panel);
                    if(option<options.length){
                        options[option]=tile(panel,option,()->selectOption(option));
                        cellView=options[option];
                    }
                    LinearLayout.LayoutParams cell=new LinearLayout.LayoutParams(0,dp(panel,85),1);
                    if(i>0)cell.leftMargin=dp(panel,8);
                    row.addView(cellView,cell);
                }
                add(this,row,dp(panel,10));
            }
            render();
        }
        private void selectOption(int option){
            if("lock".equals(ControlPager.key(option))){
                for(int i=0;i<choices.length;i++){
                    if(i!=active&&choices[i]==option)choices[i]=choices[active];
                }
            }
            choices[active]=option;
            render();
        }

        private LinearLayout tile(Context context,int choice,Runnable action){
            LinearLayout tile=column(context);tile.setGravity(Gravity.CENTER);tile.setPadding(0,dp(context,4),0,dp(context,4));
            ImageView icon=new ImageView(context);
            icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
            int inset=dp(context,10);icon.setPadding(inset,inset,inset,inset);
            tile.addView(icon,new LinearLayout.LayoutParams(dp(context,46),dp(context,46)));
            TextView title=text(context,"",12,WHITE,false);title.setGravity(Gravity.CENTER);LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(-1,-2);params.topMargin=dp(context,4);tile.addView(title,params);
            tile.setOnClickListener(v->action.run());paintTile(tile,choice,false);return tile;
        }
        private void paintTile(LinearLayout tile,int choice,boolean selected){
            tile.setBackground(shape(selected?0xff3b3020:CARD,selected?GOLD:LINE,dp(panel,13)));
            ImageView icon=(ImageView)tile.getChildAt(0);
            String key=ControlPager.key(choice);
            if(!key.equals(icon.getTag())){
                icon.setTag(key);
                icon.setImageBitmap(ControlPager.loadIcon(panel,key));
            }
            icon.setBackground(shape(selected?0xff4b3b23:0xff2a2a2a,0,dp(panel,24)));
            icon.setImageTintList(android.content.res.ColorStateList.valueOf(selected?GOLD:WHITE));
            TextView title=(TextView)tile.getChildAt(1);title.setText(ControlPager.title(choice));title.setTextColor(selected?GOLD:WHITE);
            tile.setContentDescription(ControlPager.title(choice));
        }
        private void render(){
            selection.setText("第"+(active/4+1)+"页 · 位置 "+(active%4+1)+" · 选择功能");
            for(int i=0;i<8;i++){
                paintTile(positions[i],choices[i],i==active);
                positions[i].setContentDescription("第"+(i/4+1)+"页位置"+(i%4+1)+" "+ControlPager.title(choices[i]));
            }
            for(int i=0;i<options.length;i++)paintTile(options[i],i,choices[active]==i);
        }
    }

    public static void setup(Activity panel) {
        try {
            LinearLayout root = (LinearLayout)field(panel, "setupBody");
            if(root==null || root.getChildCount()==0 || root.findViewWithTag("deck-setup-header")!=null)return;
            root.setBackgroundColor(0xff111111);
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
                        TextView step=(TextView)row.getChildAt(0); step.setTextColor(active?GOLD:MUTED); step.setTextSize(13); step.setGravity(Gravity.CENTER);
                        step.setBackground(shape(active?0xff493c25:0xff272727,0,dp(panel,9))); row.getChildAt(0).setLayoutParams(new LinearLayout.LayoutParams(dp(panel,32),dp(panel,32)));
                    }
                    if(row.getChildCount()>1&&row.getChildAt(1) instanceof TextView){
                        TextView title=(TextView)row.getChildAt(1); String value=title.getText().toString();
                        if(value.contains("选择应用"))title.setText("选择车辆品牌");
                        else if(value.contains("投到背屏"))title.setText("启动背屏");
                        title.setTextColor(WHITE);title.setTextSize(18);title.setPadding(dp(panel,12),0,0,0);
                    }
                    if(row.getChildCount()>2&&row.getChildAt(2) instanceof TextView){
                        TextView state=(TextView)row.getChildAt(2);complete=state.getText().toString().startsWith("✓");
                        state.setTextColor(complete?GOLD:MUTED);state.setTextSize(12);state.setPadding(dp(panel,8),dp(panel,5),dp(panel,8),dp(panel,5));state.setBackground(shape(complete?0xff3b3020:0xff272727,0,dp(panel,12)));
                    }
                }
                View segment=new View(panel); segment.setBackground(shape(complete?GOLD:active?0xff947741:0xff383838,0,dp(panel,3)));
                LinearLayout.LayoutParams sp=new LinearLayout.LayoutParams(0,dp(panel,4),1);sp.rightMargin=dp(panel,5);progress.addView(segment,sp);
                card.setBackground(shape(active?0xff24211b:0xff1c1c1c,active?0xff625033:0xff343434,dp(panel,19)));
                card.setPadding(dp(panel,17),dp(panel,17),dp(panel,17),dp(panel,17));
                card.setAlpha(active?1f:.72f);
                if(card.getLayoutParams() instanceof LinearLayout.LayoutParams){LinearLayout.LayoutParams lp=(LinearLayout.LayoutParams)card.getLayoutParams();lp.topMargin=dp(panel,13);card.setLayoutParams(lp);}
                for(int i=1;i<card.getChildCount();i++){
                    View v=card.getChildAt(i);
                    if(v instanceof TextView){TextView t=(TextView)v;
                        if(t.isClickable()){
                            if(!active||!t.isEnabled()){t.setVisibility(View.GONE);continue;}
                            String label=t.getText().toString();boolean secondary=label.contains("暂不")||label.contains("重新选择")||label.contains("手动");
                            t.setBackground(shape(secondary?0xff252525:GOLD,0,dp(panel,12)));t.setTextColor(secondary?WHITE:0xff171410);t.setTextSize(15);t.setMinHeight(dp(panel,50));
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
        private Shader vehicle,upper,lower,camera;
        private float left,top,bottom;
        SideScene(Bitmap image){this.image=image;}

        @Override protected void onBoundsChange(Rect bounds){
            if(bounds.isEmpty()){vehicle=null;return;}
            float scale=bounds.width()*.67f/image.getWidth();
            left=bounds.left+bounds.width()*.30f;
            top=bounds.top+bounds.height()*.255f;
            bottom=top+image.getHeight()*scale;
            vehicle=new android.graphics.BitmapShader(image,Shader.TileMode.CLAMP,Shader.TileMode.CLAMP);
            android.graphics.Matrix transform=new android.graphics.Matrix();
            transform.postScale(scale,scale);transform.postTranslate(left,top);vehicle.setLocalMatrix(transform);
            upper=new LinearGradient(0,bounds.top,0,top,0xee091b1c,0x00071116,Shader.TileMode.CLAMP);
            lower=bottom<bounds.bottom?new LinearGradient(0,bottom,0,bounds.bottom,
                    new int[]{0x00071116,0xf708191b,0xff071016},new float[]{0,.34f,1},Shader.TileMode.CLAMP):null;
            camera=new LinearGradient(bounds.left,0,left,0,0x48134b3c,0x00134b3c,Shader.TileMode.CLAMP);
        }

        @Override public void draw(Canvas canvas){
            if(vehicle==null)return;
            Rect b=getBounds();
            paint.setShader(vehicle);canvas.drawRect(b,paint);
            paint.setShader(upper);canvas.drawRect(b.left,b.top,b.right,top,paint);
            if(lower!=null){paint.setShader(lower);canvas.drawRect(b.left,bottom,b.right,b.bottom,paint);}
            paint.setShader(camera);canvas.drawRect(b.left,b.top,left,b.bottom,paint);
        }
        @Override public void setAlpha(int alpha){paint.setAlpha(alpha);}
        @Override public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter);}
        @Override public int getOpacity(){return PixelFormat.OPAQUE;}
    }

    private static Bitmap officialSide(Context context){
        if(unyx07Side==null){try(InputStream in=context.getAssets().open("unyx07-side.png")){BitmapFactory.Options options=new BitmapFactory.Options();options.inSampleSize=2;unyx07Side=BitmapFactory.decodeStream(in,null,options);}catch(Exception error){Log.w("DriveDeck","side artwork",error);}}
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
            boolean live=actual==null;
            if(actual==null){actual=VwLiveBridge.data(root);VwLiveBridge.poll(root);if(actual!=null&&!actual.optString("range").isEmpty()){range.setText(actual.optString("range"));range.setVisibility(View.VISIBLE);unit.setText(actual.optString("unit","km"));unit.setVisibility(View.VISIBLE);}}
            ImageView energy=(ImageView)field(root,"energy");String battery="";
            if(actual!=null){JSONArray facts=actual.optJSONArray("readings");if(facts!=null)for(int i=0;i<facts.length();i++){JSONObject fact=facts.optJSONObject(i);if(fact!=null&&"battery".equals(fact.optString("icon"))){String t=fact.optString("text");if(t.matches("[0-9]{1,3}(?:\\.[0-9]+)?\\s*[%％]")){battery=t;break;}}}}
            if(actual==null||actual.optString("range").isEmpty()){range.setText("—");range.setVisibility(View.VISIBLE);unit.setText("km");unit.setVisibility(View.VISIBLE);}
            if(!battery.isEmpty()){float value=Float.parseFloat(battery.replaceAll("[^0-9.]",""));energy.setImageLevel(Math.max(0,Math.min(10000,Math.round(value*100))));energy.setVisibility(View.VISIBLE);if(live||charging.getText().length()==0||charging.getVisibility()!=View.VISIBLE){charging.setText("电量 "+battery);charging.setVisibility(View.VISIBLE);}}
            else if(actual==null){energy.setVisibility(View.GONE);charging.setText("");charging.setVisibility(View.GONE);}
            updated.setVisibility(View.GONE);
            ((View)field(root,"facts")).setVisibility(View.GONE);
            // Keep the actionable status in the header, rather than showing a large message over the car.
            hint.setVisibility(View.GONE);
            rearPicture(root);rearControls(root);
        }catch(Exception e){Log.w("DriveDeck","rear data",e);}
    }

    private static void refreshPanel(FrameLayout root){try{Object panel=field(root,"panel");if(VW.equals(call(panel,"castPackage",new Class<?>[0]))){VwLiveBridge.refresh(root);AppWidgetHostView host=(AppWidgetHostView)field(panel,"staticWidget");VwWidgetAdapter.requestUpdate(host);}else refresh(panel);}catch(Exception e){Log.w("DriveDeck","refresh",e);}}

    public static void rearFeedback(FrameLayout root,String message){
        ControlPager.legacyFeedback(root,message);
    }
    public static boolean panelFeedback(Activity panel,String message){
        try{
            FrameLayout root=(FrameLayout)field(panel,"staticView");
            return root!=null&&root.isAttachedToWindow()&&ControlPager.legacyFeedback(root,message);
        }catch(Exception ignored){return false;}
    }

    public static void rearControls(FrameLayout root){
        try{
            LinearLayout dock=(LinearLayout)field(root,"dock");dock.setVisibility(View.VISIBLE);dock.setAlpha(0f);
            ControlPager pager=root.findViewWithTag("deck-controls");if(pager!=null)pager.update();
        }catch(Exception e){Log.w("DriveDeck","pages",e);}
    }

    public static void homeData(Activity panel){
        updateHomeStyle(panel);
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





