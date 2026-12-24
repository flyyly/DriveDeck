package com.drivedeck.rear;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;

/** Invisible entry used by the Xiaomi rear-screen app card. */
public final class CardEntry extends Activity {
    private static final String TAG = "DriveDeckCard";

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        boolean returnedExisting = false;
        try {
            Class<?> panelType = Class.forName("com.drivedeck.rear.Panel");
            java.lang.reflect.Field active = panelType.getDeclaredField("active");
            active.setAccessible(true);
            Object panel = active.get(null);
            if (panel != null) {
                Class<?> shizukuType = Class.forName("com.drivedeck.rear.Shizuku");
                java.lang.reflect.Method granted = shizukuType.getDeclaredMethod("granted");
                granted.setAccessible(true);
                if (Boolean.TRUE.equals(granted.invoke(null))) {
                    java.lang.reflect.Method start = panelType.getDeclaredMethod("start");
                    start.setAccessible(true);
                    start.invoke(panel);
                    returnedExisting = true;
                }
            }
        } catch (Throwable failure) {
            Log.w(TAG, "existing rear session unavailable", failure);
        }

        if (!returnedExisting) {
            try {
                // Panel is portrait; always bring it to the main display. On a cold
                // process its onCreate autoProject() immediately starts the rear cast.
                Intent intent = new Intent(Intent.ACTION_MAIN)
                        .setClassName(getPackageName(), "com.drivedeck.rear.Panel")
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                ActivityOptions options = ActivityOptions.makeBasic();
                options.setLaunchDisplayId(0);
                startActivity(intent, options.toBundle());
            } catch (Throwable failure) {
                Log.e(TAG, "unable to open DriveDeck panel", failure);
            }
        }
        finish();
    }
}
