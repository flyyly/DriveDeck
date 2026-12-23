package com.like.rear;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;


import android.graphics.Typeface;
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

    private static Object field(Object target, String name) throws ReflectiveOperationException {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(target);
    }

    private static void setField(Object target, String name, Object value) throws ReflectiveOperationException {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        field.set(target, value);
    }

    private static Object call(Object target, String name, Class<?>[] types, Object... args) throws ReflectiveOperationException {
        Method method = target.getClass().getDeclaredMethod(name, types);
        method.setAccessible(true);
        return method.invoke(target, args);
    }

    private static int dp(Context context, float value) {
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
                    .setClassName(activity.getPackageName(), "com.like.rear.OpenLynk")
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
            ((TextView)field(panel,"modeStatic")).setContentDescription("原生车控界面");
            ((TextView)field(panel,"mode3d")).setContentDescription("原车 App 投屏");
            LinearLayout quick = new LinearLayout(panel);
            quick.setOrientation(LinearLayout.HORIZONTAL);
            TextView bind = button(panel, "连接车控卡片", () -> run(panel, "pickCarWidget"));
            TextView official = button(panel, "打开原车 App", () -> openOfficial(panel, panel));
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
            root.setBackgroundColor(BG);
            root.setPadding(dp(panel, 20), dp(panel, 16), dp(panel, 20), dp(panel, 42));
            if (root.getChildCount() > 0 && root.getChildAt(0) instanceof TextView) {
                TextView header = (TextView)root.getChildAt(0);
                header.setText("驭屏 · 连接车辆");
                header.setTextColor(WHITE);
                header.setTextSize(28);
                header.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            }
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

    public static void rear(FrameLayout root) {
        if (root.getWidth() <= 0 || root.getHeight() <= 0) return;
        try {
            Activity context = (Activity)root.getContext();
            Object panel = field(root,"panel");
            int width = root.getWidth(), height = root.getHeight();
            int left = Math.max(f(root,"safeLeft"), Math.round(width * 0.29f));
            int right = Math.max(f(root,"safeRight"), Math.round(width * .035f));
            int top = Math.max(f(root,"safeTop"), Math.round(height * .045f));
            int usable = width - left - right;
            if (usable < width / 3) return;
            View hero = (View)field(root,"hero");
            ImageView picture = (ImageView)field(root,"picture");
            LinearLayout dock = (LinearLayout)field(root,"dock");
            TextView title = root.findViewWithTag("deck-title");
            if (title == null) {
                title = text(context,"",20,WHITE,true);
                title.setTag("deck-title");
                root.addView(title,new FrameLayout.LayoutParams(-2,-2));
            }
            String label = (String)call(panel,"castAppName",new Class<?>[0]);
            title.setText(label);
            title.setSingleLine(true);
            title.setTextSize(TypedValue.COMPLEX_UNIT_PX, height * .061f);
            position(title, (int)(usable * .67f), -2, left, top);
            TextView status = root.findViewWithTag("deck-caption");
            if (status == null) { status = text(context,"远程车控",11,TEAL,true); status.setTag("deck-caption"); root.addView(status,new FrameLayout.LayoutParams(-2,-2)); }
            status.setTextSize(TypedValue.COMPLEX_UNIT_PX,height*.034f);
            position(status, -2,-2,left,top+Math.round(height*.083f));
            position(hero, usable, -2, left, Math.round(height * .585f));
            TextView range = (TextView)field(root,"range");
            TextView unit = (TextView)field(root,"unit");
            range.setTextSize(TypedValue.COMPLEX_UNIT_PX,height*.055f);
            unit.setTextSize(TypedValue.COMPLEX_UNIT_PX,height*.033f);
            View energy = (View)field(root,"energy");
            LinearLayout.LayoutParams energyLp = (LinearLayout.LayoutParams)energy.getLayoutParams();
            int barWidth=Math.round(usable*.47f), barHeight=Math.max(2,Math.round(height*.007f));
            if (energyLp.width != barWidth || energyLp.height != barHeight) {
                energyLp.width=barWidth; energyLp.height=barHeight; energy.setLayoutParams(energyLp);
            }
            int dockHeight = Math.round(height * .20f);
            position(dock,usable,dockHeight,left, height-dockHeight-Math.max(f(root,"safeBottom"),Math.round(height*.037f)));
            dock.setBackground(shape(0xe61b2830,0xff344952,height*.035f));
            dock.setPadding(0,Math.round(height*.008f),0,Math.round(height*.008f));
            hero.setPivotX(0); hero.setPivotY(0);
            hero.post(() -> { float limit=height*.19f; float scale=Math.min(1f,limit/Math.max(1,hero.getHeight())); hero.setScaleX(scale); hero.setScaleY(scale); });
            LinearLayout auxiliary = root.findViewWithTag("deck-auxiliary");
            if (auxiliary == null) {
                auxiliary=new LinearLayout(context); auxiliary.setOrientation(LinearLayout.HORIZONTAL); auxiliary.setTag("deck-auxiliary");
                addAuxiliary(auxiliary,"刷新车况", () -> { try { boolean ok=(Boolean)call(panel,"refreshWidget",new Class<?>[0]); Toast.makeText(context,ok?"正在刷新车况":"原车卡片暂时无法刷新",Toast.LENGTH_SHORT).show(); } catch(Exception e) { Log.w("DriveDeck","refresh",e); } });
                addAuxiliary(auxiliary,"打开原车 App", () -> openOfficial(context,panel));
                addAuxiliary(auxiliary,"系统背屏", () -> run(panel,"clockHome"));
                root.addView(auxiliary,new FrameLayout.LayoutParams(-2,-2)); auxiliary.setVisibility(View.GONE);
            }
            auxiliary.setBackground(shape(0xe61b2830,0xff344952,height*.035f));
            position(auxiliary,usable,dockHeight,left,height-dockHeight-Math.max(f(root,"safeBottom"),Math.round(height*.037f)));
            TextView more = root.findViewWithTag("deck-more");
            if (more == null) {
                more = text(context,"更多  ›",12,TEAL,true);
                more.setTag("deck-more"); more.setGravity(Gravity.CENTER);
                more.setBackground(shape(0xdd132a32,0xff345660,height*.025f));
                more.setOnClickListener(v -> {
                    try {
                        int pages = (Integer)call(root,"pageCount",new Class<?>[0]);
                        LinearLayout tools=root.findViewWithTag("deck-auxiliary");
                        boolean toolsOpen=tools != null && tools.getVisibility()==View.VISIBLE;
                        int page=f(root,"dockPage");
                        call(root,"cancelControlConfirmation",new Class<?>[0]);
                        if (toolsOpen) {
                            tools.setVisibility(View.GONE); dock.setVisibility(View.VISIBLE);
                            setField(root,"dockPage",0); call(root,"buildDock",new Class<?>[]{List.class},field(root,"allControls"));
                        } else if (page + 1 < pages) {
                            call(root,"cancelControlConfirmation",new Class<?>[0]);
                            setField(root,"dockPage",(f(root,"dockPage")+1)%pages);
                            call(root,"buildDock",new Class<?>[]{List.class},field(root,"allControls"));
                        } else if (tools != null) {
                            dock.setVisibility(View.GONE); tools.setVisibility(View.VISIBLE);
                            rearControls(root);
                        }
                    } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck","more",e); }
                });
                root.addView(more,new FrameLayout.LayoutParams(-2,-2));
            }
            int pages = (Integer)call(root,"pageCount",new Class<?>[0]);
            more.setText((root.findViewWithTag("deck-auxiliary").getVisibility()==View.VISIBLE) ? "返回车控 ‹" : "更多 "+(f(root,"dockPage")+1)+"/"+(pages+1));
            more.setTextSize(TypedValue.COMPLEX_UNIT_PX,height*.034f);
            int moreWidth=Math.round(usable*.33f);
            position(more,moreWidth,Math.round(height*.09f),width-right-moreWidth,top+Math.round(height*.12f));
            picture.setPadding(left,Math.round(height*.19f),right,Math.round(height*.37f));
            View backdrop = (View)field(root,"backdrop");
            GradientDrawable overlay = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{0xf00a1016,0xd20b1f26,0xc90a1016});
            backdrop.setForeground(overlay);
            root.setBackgroundColor(BG);
            // Keep safety prompts and confirmations above the redesigned controls.
            ((View)field(root,"popup")).bringToFront();
            ((View)field(root,"confirmation")).bringToFront();
            ((View)field(root,"receipt")).bringToFront();
        } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck", "rear layout", e); }
    }

    private static void addAuxiliary(LinearLayout row,String label,Runnable action) {
        TextView item=button(row.getContext(),label,action);
        item.setTextSize(TypedValue.COMPLEX_UNIT_PX,row.getResources().getDisplayMetrics().density*10);
        item.setBackground(shape(0xff1c2e37,0,12));
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,-1,1f); lp.setMargins(3,3,3,3); row.addView(item,lp);
    }
    public static boolean ownTouch(FrameLayout root, float x, float y) {
        for(String tag:new String[]{"deck-more","deck-auxiliary"}) {
            View v=root.findViewWithTag(tag);
            if(v!=null && v.isShown() && x>=v.getLeft() && x<v.getRight() && y>=v.getTop() && y<v.getBottom()) return true;
        }
        return false;
    }
    public static void rearPicture(FrameLayout root) {
        if (root.getWidth() <= 0 || root.getHeight() <= 0) return;
        try {
            ImageView image = (ImageView)field(root,"picture");
            int w=root.getWidth(), h=root.getHeight();
            image.setPadding(Math.max(f(root,"safeLeft"),Math.round(w*.29f)),Math.round(h*.19f),Math.max(f(root,"safeRight"),Math.round(w*.035f)),Math.round(h*.37f));
        } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck","vehicle image",e); }
    }

    public static void rearControls(FrameLayout root) {
        TextView more = root.findViewWithTag("deck-more");
        if (more == null) return;
        try {
            int pages=(Integer)call(root,"pageCount",new Class<?>[0]);
            more.setText((root.findViewWithTag("deck-auxiliary").getVisibility()==View.VISIBLE) ? "返回车控 ‹" : "更多 "+(f(root,"dockPage")+1)+"/"+(pages+1));
        } catch (ReflectiveOperationException | RuntimeException e) { Log.w("DriveDeck","pages",e); }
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





