package io.dynamicmotion.zoryx.xposed;

import android.app.Application;
import android.app.KeyguardManager;
import android.app.Notification;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Resources;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.util.Log;
import android.view.View;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XSharedPreferences;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import io.dynamicmotion.zoryx.ui.bridge.PrefsSyncProvider;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

public final class NativeDynamicXBridge {
    private static final String TAG = "NativeDynamicXBridge";
    private static volatile Application sApp;
    private static volatile boolean sInitialized;
    private static volatile String sDetectedAuthMode = "face_id_compact";
    private static volatile boolean sControlPanelOpen;
    private static volatile long sNotifIndicatorUntilMs;
    private static volatile WeakReference<View> sIslandHostRef;
    private static volatile WeakReference<Object> sOngoingControllerRef;
    private static final List<ContentObserver> sPrefsObservers = new CopyOnWriteArrayList<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static final Paint GLOW_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint BAR_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF TMP_BOUNDS = new RectF();
    private static final RectF TMP_GLOW = new RectF();
    private static final RectF TMP_BAR = new RectF();

    static {
        GLOW_PAINT.setStyle(Paint.Style.FILL);
        GLOW_PAINT.setColor(0x55FFD60A);
        BAR_PAINT.setStyle(Paint.Style.FILL);
        BAR_PAINT.setColor(0xFFFFD60A);
    }

    private NativeDynamicXBridge() {}

    public static Context getAppContext() {
        return sApp;
    }

    public static String getDetectedAuthMode() {
        return sDetectedAuthMode;
    }

    public static void registerPrefsObserver(ContentObserver observer) {
        if (observer != null && !sPrefsObservers.contains(observer)) {
            sPrefsObservers.add(observer);
        }
    }

    public static boolean isMasterEnabled() {
        Context ctx = sApp;
        if (ctx == null) return true;
        try {
            return Settings.Secure.getInt(ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static boolean isKeyguardLocked() {
        Context ctx = sApp;
        if (ctx == null) return false;
        try {
            KeyguardManager km = (KeyguardManager) ctx.getSystemService(Context.KEYGUARD_SERVICE);
            return km != null && km.isKeyguardLocked();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void setPanelOpen(boolean open) {
        sControlPanelOpen = open;
        invalidateHost();
    }

    private static void invalidateHost() {
        WeakReference<View> ref = sIslandHostRef;
        final View host = ref != null ? ref.get() : null;
        if (host != null) {
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    host.invalidate();
                }
            });
        }
    }

    private static void refreshNowBar() {
        WeakReference<Object> ref = sOngoingControllerRef;
        final Object ctrl = ref != null ? ref.get() : null;
        if (ctrl == null) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Method m = ctrl.getClass().getDeclaredMethod("updateParentViewVisibility", boolean.class);
                    m.setAccessible(true);
                    m.invoke(ctrl, false);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    /**
     * Suppresses drawing only when master toggle is OFF or Control/Notification Center is open.
     * On the lock screen, Lock Screen Auth (Fingerprint/Face ID) remains visible while other
     * non-auth plugins are filtered out via XSharedPreferences.
     */
    public static boolean shouldSuppressDraw(View host) {
        if (host != null) {
            sIslandHostRef = new WeakReference<>(host);
        }
        if (!isMasterEnabled()) return true;
        // On lock screen, NotificationShade has expansion=1.0 which sets sControlPanelOpen=true;
        // allow Lock Screen Auth (Face ID / Fingerprint) island to render while locked.
        if (sControlPanelOpen && !isKeyguardLocked()) return true;
        return false;
    }

    public static void onFaceAuthenticated() {
        sDetectedAuthMode = "face_id_compact";
        notifyPrefsChanged();
    }

    public static void onFingerprintAuthenticated() {
        sDetectedAuthMode = "fingerprint";
        notifyPrefsChanged();
    }

    public static void notifyPrefsChanged() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                for (ContentObserver obs : sPrefsObservers) {
                    try {
                        obs.onChange(false);
                    } catch (Throwable ignored) {
                    }
                }
                invalidateHost();
                refreshNowBar();
            }
        });
    }

    public static void initSystemUi(Application app) {
        if (app == null || sInitialized) return;
        sInitialized = true;
        sApp = app;
        try {
            ContentObserver obs = new ContentObserver(MAIN) {
                @Override
                public void onChange(boolean selfChange) {
                    notifyPrefsChanged();
                }
            };
            app.getContentResolver().registerContentObserver(
                    Settings.Secure.getUriFor(XSharedPreferences.SECURE_KEY), false, obs);
            app.getContentResolver().registerContentObserver(
                    Settings.Secure.getUriFor("unica_dynamic_island"), false, obs);

            // Refresh plugin visibility immediately when locking/unlocking keyguard
            IntentFilter kgFilter = new IntentFilter();
            kgFilter.addAction(Intent.ACTION_USER_PRESENT);
            kgFilter.addAction(Intent.ACTION_SCREEN_OFF);
            kgFilter.addAction(Intent.ACTION_SCREEN_ON);
            app.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context context, Intent intent) {
                    notifyPrefsChanged();
                }
            }, kgFilter, Context.RECEIVER_EXPORTED);

            XC_LoadPackage.LoadPackageParam lpp = new XC_LoadPackage.LoadPackageParam();
            lpp.packageName = "com.android.systemui";
            lpp.processName = "com.android.systemui";
            lpp.classLoader = app.getClassLoader();
            lpp.appInfo = app.getApplicationInfo();
            lpp.isFirstApplication = true;

            Class<?> entryCls = Class.forName(
                    "io.dynamicmotion.zoryx.xposed.Entry", true, app.getClassLoader());
            IXposedHookLoadPackage entry =
                    (IXposedHookLoadPackage) entryCls.getDeclaredConstructor().newInstance();
            entry.handleLoadPackage(lpp);

            XposedBridge.dispatchBefore(
                    "android.app.Instrumentation#callApplicationOnCreate", null, app);
            XposedBridge.dispatchAfterVoid(
                    "android.app.Instrumentation#callApplicationOnCreate", null, app);
            Log.i(TAG, "DynamicX 2.5.1 native SystemUI host initialized");
        } catch (Throwable t) {
            Log.e(TAG, "Failed to initialize DynamicX 2.5.1 native host", t);
        }
    }

    /**
     * Draws the small glowing yellow indicator bar centered below the Dynamic Island pill
     * ONLY briefly (~4.5s) when a real notification arrives, and ONLY while compact (never when
     * idle, never during music-only playback, and hidden immediately when expanded).
     */
    public static void drawActiveIndicator(View host, Canvas canvas, Path pillPath) {
        if (host == null || canvas == null || pillPath == null) return;
        sIslandHostRef = new WeakReference<>(host);
        if (shouldSuppressDraw(host)) return;
        if (SystemClock.uptimeMillis() > sNotifIndicatorUntilMs) return;
        if (host.getVisibility() != View.VISIBLE || host.getAlpha() <= 0.05f) return;

        TMP_BOUNDS.setEmpty();
        pillPath.computeBounds(TMP_BOUNDS, true);
        float density = host.getResources().getDisplayMetrics().density;
        float w = TMP_BOUNDS.width();
        float h = TMP_BOUNDS.height();
        // Only show on active compact pill (width > 150dp, height 22..56dp); hide when idle or expanded.
        if (w <= 150f * density || h < 22f * density || h > 56f * density) return;

        float cx = host.getWidth() > 0 ? host.getWidth() * 0.5f : TMP_BOUNDS.centerX();
        float barW = 28f * density;
        float barH = 3.5f * density;
        float gap = 5f * density;
        float top = TMP_BOUNDS.bottom + gap;
        if (top + barH + 3f * density > host.getHeight()) return;

        float glowPadX = 3f * density;
        float glowPadY = 2f * density;
        TMP_GLOW.set(
                cx - barW * 0.5f - glowPadX,
                top - glowPadY,
                cx + barW * 0.5f + glowPadX,
                top + barH + glowPadY);
        canvas.drawRoundRect(
                TMP_GLOW, (barH + glowPadY * 2f) * 0.5f, (barH + glowPadY * 2f) * 0.5f, GLOW_PAINT);

        TMP_BAR.set(cx - barW * 0.5f, top, cx + barW * 0.5f, top + barH);
        canvas.drawRoundRect(TMP_BAR, barH * 0.5f, barH * 0.5f, BAR_PAINT);
    }

    private static void maybeTriggerNotificationIndicator(Object sbnObj) {
        if (!(sbnObj instanceof StatusBarNotification)) return;
        try {
            StatusBarNotification sbn = (StatusBarNotification) sbnObj;
            Notification n = sbn.getNotification();
            if (n == null) return;
            // Ignore ongoing/foreground/media notifications so music playback never triggers the bar
            if ((n.flags & (Notification.FLAG_ONGOING_EVENT
                    | Notification.FLAG_FOREGROUND_SERVICE
                    | Notification.FLAG_GROUP_SUMMARY)) != 0) {
                return;
            }
            if (n.extras != null && n.extras.containsKey(Notification.EXTRA_MEDIA_SESSION)) {
                return;
            }
            sNotifIndicatorUntilMs = SystemClock.uptimeMillis() + 4500L;
            WeakReference<View> ref = sIslandHostRef;
            final View host = ref != null ? ref.get() : null;
            if (host != null) {
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        host.invalidate();
                        host.postInvalidateDelayed(4600L);
                    }
                });
            }
        } catch (Throwable ignored) {
        }
    }

    public static void onOngoingActivityInit(Object self) {
        if (self != null) {
            sOngoingControllerRef = new WeakReference<>(self);
        }
        XposedBridge.dispatchAfterVoid(
                "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityController#<init>",
                self);
    }

    public static void onAfter0(String key, Object thisObj) {
        XposedBridge.dispatchBefore(key, thisObj);
        XposedBridge.dispatchAfterVoid(key, thisObj);
    }

    public static void onAfter1(String key, Object thisObj, Object a0) {
        XposedBridge.dispatchBefore(key, thisObj, a0);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0);
    }

    public static void onAfter2(String key, Object thisObj, Object a0, Object a1) {
        if (key != null && key.endsWith("#onNotificationPosted")) {
            maybeTriggerNotificationIndicator(a0);
        }
        XposedBridge.dispatchBefore(key, thisObj, a0, a1);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1);
    }

    public static void onAfter3(String key, Object thisObj, Object a0, Object a1, Object a2) {
        XposedBridge.dispatchBefore(key, thisObj, a0, a1, a2);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1, a2);
    }

    public static String safeGetString(Context ctx, int resId) {
        if (ctx != null) {
            try {
                return ctx.getString(resId);
            } catch (Throwable ignored) {
            }
        }
        return fallbackString(resId);
    }

    public static String safeGetString(Context ctx, int resId, Object... args) {
        if (ctx != null) {
            try {
                return ctx.getString(resId, args);
            } catch (Throwable ignored) {
            }
        }
        return fallbackString(resId);
    }

    public static String safeGetString(Resources res, int resId) {
        if (res != null) {
            try {
                return res.getString(resId);
            } catch (Throwable ignored) {
            }
        }
        return fallbackString(resId);
    }

    public static String safeGetString(Resources res, int resId, Object... args) {
        if (res != null) {
            try {
                return res.getString(resId, args);
            } catch (Throwable ignored) {
            }
        }
        return fallbackString(resId);
    }

    public static Drawable safeGetDrawable(Context ctx, int resId) {
        if (ctx != null) {
            try {
                return ctx.getDrawable(resId);
            } catch (Throwable ignored) {
            }
        }
        return null;
    }

    public static Drawable safeGetDrawable(Resources res, int resId, Resources.Theme theme) {
        if (res != null) {
            try {
                return res.getDrawable(resId, theme);
            } catch (Throwable ignored) {
            }
        }
        return null;
    }

    private static String fallbackString(int resId) {
        if (resId == 0x7f0b03e5) return "Recording";
        return "";
    }

    public static XC_MethodHook.MethodHookParam onBefore0(String key, Object thisObj) {
        return XposedBridge.dispatchBefore(key, thisObj);
    }

    public static XC_MethodHook.MethodHookParam onBefore1(String key, Object thisObj, Object a0) {
        return XposedBridge.dispatchBefore(key, thisObj, a0);
    }

    public static XC_MethodHook.MethodHookParam onBefore2(
            String key, Object thisObj, Object a0, Object a1) {
        return XposedBridge.dispatchBefore(key, thisObj, a0, a1);
    }
}
