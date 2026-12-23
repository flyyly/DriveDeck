package com.drivedeck.rear;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.Log;
import android.util.SizeF;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Adapts the live Volkswagen-Anhui RemoteViews without accessing its account or remote API. */
final class VwWidgetAdapter {
    static final String PACKAGE = "com.dssomobile.oneApp";
    private static final String[] VARIANTS = {"_mid", "_big", ""};
    private static final Pattern RANGE = Pattern.compile("(?<!\\d)(\\d{1,4}(?:\\.\\d+)?)\\s*(?:km|公里|千米)(?![a-z])", Pattern.CASE_INSENSITIVE);
    private static final Pattern PERCENT = Pattern.compile("(?<!\\d)(100|[0-9]{1,2})(?:\\.\\d+)?\\s*[%％]");
    private static final java.util.Set<AppWidgetHostView> CONFIGURED = Collections.newSetFromMap(new java.util.WeakHashMap<AppWidgetHostView,Boolean>());

    private VwWidgetAdapter() {}

    static boolean isVw(AppWidgetHostView host) {
        return host != null && host.getAppWidgetInfo() != null && host.getAppWidgetInfo().provider != null
                && PACKAGE.equals(host.getAppWidgetInfo().provider.getPackageName());
    }

    static boolean visible(View view, View root) {
        while (view != null && view.getVisibility() == View.VISIBLE) {
            if (view == root) return true;
            if (view.getAlpha() <= 0) return false;
            view = view.getParent() instanceof View ? (View)view.getParent() : null;
        }
        return false;
    }

    private static Resources resources(Context context) throws Exception {
        return context.getPackageManager().getResourcesForApplication(PACKAGE);
    }

    private static View find(View root, Resources resources, String... names) {
        for (String name : names) {
            int id = resources.getIdentifier(name, "id", PACKAGE);
            if (id != 0) {
                View found = findVisible(root, root, id);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static View findVisible(View view, View root, int id) {
        if (!visible(view, root)) return null;
        if (view.getId() == id) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)view;
            for (int i=0;i<group.getChildCount();i++) {
                View found=findVisible(group.getChildAt(i),root,id);
                if (found!=null) return found;
            }
        }
        return null;
    }

    private static boolean loginMissing(View root, Resources res) {
        return find(root,res,"mid_layout_root","big_layout_root","ll_status_no_login","ll_status_no_net","tv_status_no_login") != null
                && find(root,res,"ll_status_login_mid","ll_status_login_big","ll_status_login") == null;
    }

    private static String text(View root, Resources res, String... names) {
        View view=find(root,res,names);
        return view instanceof TextView ? ((TextView)view).getText().toString().trim() : "";
    }

    private static void collectTexts(View node, View root, List<String> texts) {
        if (!visible(node,root)) return;
        if (node instanceof TextView) {
            String value=((TextView)node).getText().toString().trim();
            if(!value.isEmpty() && value.length()<=48) texts.add(value);
        }
        if (node instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)node;
            for(int i=0;i<group.getChildCount();i++)collectTexts(group.getChildAt(i),root,texts);
        }
    }

    static String summary(AppWidgetHostView host) {
        if (!isVw(host)) return null;
        try {
            Resources res=resources(host.getContext());
            if(loginMissing(host,res))return "";
            String range=text(host,res,"tv_veh_last_miles_mid","tv_veh_last_miles_big","tv_veh_last_miles","tvMileage");
            String unit=text(host,res,"tv_veh_last_miles_unit_mid","tv_veh_last_miles_unit_big","tv_veh_last_miles_unit","tvMileUnit");
            String battery=text(host,res,"tv_veh_last_charge_mid","tv_veh_last_charge_big","tv_veh_last_charge","tvProgress","tvProgressValue");
            String updated=text(host,res,"tv_update_time_mid","tv_update_time_big","tv_update_time","tvConditionUpdateTime");
            String status=text(host,res,"tv_error_mid","tv_error_big","tv_tips_mid","tv_tips_big","tvVehicleStatus");
            Matcher rangeMatch=RANGE.matcher(range+" "+unit);
            Matcher batteryMatch=PERCENT.matcher(battery);
            String rangeValue=rangeMatch.find()?rangeMatch.group(1)+" km":"";
            String batteryValue=batteryMatch.find()?batteryMatch.group(1)+"%":"";
            List<String> values=new ArrayList<>(); collectTexts(host,host,values);
            for(String value:values){
                if(rangeValue.isEmpty()){
                    Matcher m=RANGE.matcher(value);
                    if(m.find())rangeValue=m.group(1)+" km";
                }
                if(batteryValue.isEmpty()){
                    Matcher m=PERCENT.matcher(value);
                    if(m.find())batteryValue=m.group(1)+"%";
                }
                if(updated.isEmpty()&&(value.contains("更新")||value.matches("\\d{1,2}:\\d{2}")))updated=value;
            }
            // Initial placeholder cards and cards that expose no readings do not publish synthetic values.
            if(rangeValue.isEmpty()&&batteryValue.isEmpty())return "";
            List<String> lines=new ArrayList<>();
            if(!rangeValue.isEmpty())lines.add("总续航："+rangeValue);
            if(!batteryValue.isEmpty())lines.add("电量："+batteryValue);
            if(!status.isEmpty())lines.add("状态："+status);
            if(!updated.isEmpty())lines.add("卡片时间："+updated);
            return String.join("\n",lines);
        } catch(Exception error){Log.w("DriveDeckVW","read official widget",error);return "";}
    }

    private static boolean clickable(View view, View root) {
        if(view==null||!view.isClickable()||!view.hasOnClickListeners()||!visible(view,root))return false;
        View cursor=view;
        while(cursor!=null){if(!cursor.isEnabled())return false;if(cursor==root)return true;cursor=cursor.getParent() instanceof View?(View)cursor.getParent():null;}
        return false;
    }

    private static View target(View slot, View icon, View root) {
        if(clickable(slot,root))return slot;
        if(clickable(icon,root))return icon;
        if(slot instanceof ViewGroup){
            ViewGroup group=(ViewGroup)slot;View result=null;
            for(int i=0;i<group.getChildCount();i++){
                View child=group.getChildAt(i);
                if(clickable(child,root)){if(result!=null)return null;result=child;}
            }
            return result;
        }
        return null;
    }

    private static Bitmap raster(Drawable drawable, int width, int height) {
        if(drawable==null||width<=0||height<=0)return null;
        Bitmap bitmap=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);
        Canvas canvas=new Canvas(bitmap);
        Rect old=drawable.copyBounds();
        int iw=Math.max(1,drawable.getIntrinsicWidth()),ih=Math.max(1,drawable.getIntrinsicHeight());
        float factor=Math.min((float)width/iw,(float)height/ih);
        int w=Math.max(1,Math.round(iw*factor)),h=Math.max(1,Math.round(ih*factor));
        drawable.setBounds((width-w)/2,(height-h)/2,(width+w)/2,(height+h)/2);
        try{drawable.draw(canvas);}finally{drawable.setBounds(old);}
        return bitmap;
    }

    static List<?> buttons(AppWidgetHostView host) {
        if(!isVw(host))return null;
        try{
            Resources res=resources(host.getContext());
            if(loginMissing(host,res))return Collections.emptyList();
            Constructor<?> ctor=Class.forName("com.drivedeck.rear.CarWidgetButtons$Button").getDeclaredConstructor(String.class,String.class,Bitmap.class,View.class,boolean.class);
            ctor.setAccessible(true);
            List<Object> result=new ArrayList<>(); boolean actionable=false;
            for(int number=1;number<=4;number++){
                String index=number==1?"":"_"+number;
                for(String variant:VARIANTS){
                    String slotName="ll_function"+index+variant;
                    View slot=find(host,res,slotName);
                    View icon=find(host,res,"bt_update"+index+variant);
                    if(slot==null||!(icon instanceof ImageView))continue;
                    String label=text(host,res,"tv_update"+index+variant);
                    if(label.isEmpty())label=DriveDeckUi.buttonLabel(icon,slot);
                    Bitmap image=raster(((ImageView)icon).getDrawable(),128,128);
                    if(image==null)continue;
                    boolean busy=find(host,res,"tv_update_loading_spinner"+index+variant)!=null;
                    View target=target(slot,icon,host);
                    actionable|=target!=null||busy;
                    result.add(ctor.newInstance(slotName,label,image,target,busy));
                    break;
                }
            }
            return actionable?result:Collections.emptyList();
        }catch(Exception error){Log.w("DriveDeckVW","read controls",error);return Collections.emptyList();}
    }

    static Bitmap livePhoto(AppWidgetHostView host){
        if(!isVw(host))return null;
        try{
            Resources res=resources(host.getContext());
            if(loginMissing(host,res))return null;
            String model=text(host,res,"tv_app_model_name_mid","tv_app_model_name_big","tv_app_model_name");
            if(!model.contains("07"))return null;
            View view=find(host,res,"iv_app_vehicle_picture_mid","iv_app_vehicle_picture_big","iv_app_vehicle_picture");
            if(!(view instanceof ImageView))return null;
            Drawable drawable=((ImageView)view).getDrawable();
            if(drawable==null)return null;
            int w=drawable.getIntrinsicWidth(),h=drawable.getIntrinsicHeight();
            if(w<20||h<12)return null;
            return raster(drawable,Math.min(1024,w),Math.max(12,Math.round(Math.min(1024,w)*(float)h/w)));
        }catch(Exception error){Log.w("DriveDeckVW","live photo",error);return null;}
    }

    static Drawable fallbackImage(Context context){
        try{
            Resources res=resources(context);
            int id=res.getIdentifier("vehicle_default_big","drawable",PACKAGE);
            return id==0?null:res.getDrawable(id,context.getTheme());
        }catch(Exception error){return null;}
    }

    static void configureHost(AppWidgetHostView host){
        if(!isVw(host)||!CONFIGURED.add(host))return;
        try{
            AppWidgetProviderInfo info=host.getAppWidgetInfo();
            int height=info.provider.getClassName().contains(".big.")?367:167;
            Bundle options=new Bundle();
            options.putInt(AppWidgetManager.OPTION_APPWIDGET_HOST_CATEGORY,AppWidgetProviderInfo.WIDGET_CATEGORY_HOME_SCREEN);
            host.updateAppWidgetSize(options,Collections.singletonList(new SizeF(350,height)));
            Log.i("DriveDeckVW","widget host options configured: "+info.provider.getClassName());
            host.postDelayed(() -> {
                requestUpdate(host);
                Log.i("DriveDeckVW","widget initialized: children="+host.getChildCount()+", hasReadings="+!summary(host).isEmpty()+", controlSlots="+buttons(host).size());
            }, 2200);
        }catch(RuntimeException error){Log.w("DriveDeckVW","widget host options",error);}
    }

    static boolean requestUpdate(AppWidgetHostView host){
        if(!isVw(host))return false;
        try{
            AppWidgetManager manager=AppWidgetManager.getInstance(host.getContext());
            Bundle options=manager.getAppWidgetOptions(host.getAppWidgetId());
            options.putInt(AppWidgetManager.OPTION_APPWIDGET_HOST_CATEGORY,AppWidgetProviderInfo.WIDGET_CATEGORY_HOME_SCREEN);
            manager.updateAppWidgetOptions(host.getAppWidgetId(),options);
            return true;
        }catch(RuntimeException error){Log.w("DriveDeckVW","request widget refresh",error);return false;}
    }
}
