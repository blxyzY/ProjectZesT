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

    public static boolean isPluginEnabled(String pluginKey) {
        Context ctx = sApp;
        if (ctx == null || pluginKey == null) return true;
        try {
            String raw = Settings.Secure.getString(ctx.getContentResolver(), XSharedPreferences.SECURE_KEY);
            if (raw != null && !raw.isEmpty()) {
                org.json.JSONObject obj = new org.json.JSONObject(raw);
                if (obj.has(pluginKey)) {
                    return obj.optBoolean(pluginKey, true);
                }
            }
        } catch (Throwable ignored) {
        }
        return true;
    }

    public static boolean shouldSuppressHeadsUp() {
        return isMasterEnabled() && isPluginEnabled("plugin_notification_enabled") && !isKeyguardLocked();
    }

    public static boolean shouldSuppressNowBarRecord() {
        return isMasterEnabled() && isPluginEnabled("plugin_screen_record_enabled");
    }

    public static boolean shouldHideOngoingPackage(String pkg) {
        if (pkg == null || !shouldSuppressNowBarRecord()) return false;
        String lower = pkg.toLowerCase(java.util.Locale.ROOT);
        return lower.contains("smartcapture") || lower.contains("screenrecord");
    }

    public static boolean shouldHideStatusBarSlot(String slot) {
        if (slot == null || !shouldSuppressNowBarRecord()) return false;
        String lower = slot.toLowerCase(java.util.Locale.ROOT);
        return lower.startsWith("com.samsung.android.app.smartcapture")
                || lower.contains("smartcapture")
                || lower.equals("screen_record")
                || lower.contains("screenrecord");
    }

    public static boolean shouldHideStatusBarIcon(String slot, StatusBarNotification sbn) {
        if (!shouldSuppressNowBarRecord()) return false;
        if (shouldHideStatusBarSlot(slot)) return true;
        if (sbn != null) {
            try {
                if (shouldHideOngoingPackage(sbn.getPackageName())) {
                    Notification n = sbn.getNotification();
                    if (n != null && ((n.flags & (Notification.FLAG_ONGOING_EVENT
                            | Notification.FLAG_FOREGROUND_SERVICE)) != 0
                            || "CHANNEL_ID_RECORDING_SCREEN".equals(n.getChannelId()))) {
                        return true;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return false;
    }

    public static boolean shouldHideNowBarItem(Object item) {
        if (item == null || !shouldSuppressNowBarRecord()) return false;
        try {
            java.lang.reflect.Method mPkg = item.getClass().getMethod("getPackageName");
            Object pkg = mPkg.invoke(item);
            if (pkg instanceof String && shouldHideOngoingPackage((String) pkg)) return true;
        } catch (Throwable ignored) {
        }
        try {
            java.lang.reflect.Method mKey = item.getClass().getMethod("getNowBarKey");
            Object key = mKey.invoke(item);
            if (key instanceof String && shouldHideOngoingPackage((String) key)) return true;
        } catch (Throwable ignored) {
        }
        String s = String.valueOf(item).toLowerCase(java.util.Locale.ROOT);
        return s.contains("smartcapture") || s.contains("screenrecord");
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
        WeakReference<View> ref = sIslandHostRef;
        final View host = ref != null ? ref.get() : null;
        if (host != null) {
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    boolean hide = sControlPanelOpen && !isKeyguardLocked();
                    host.setAlpha(hide ? 0f : 1f);
                    View root = host.getRootView();
                    if (root != null && root != host) {
                        root.setAlpha(hide ? 0f : 1f);
                    }
                    host.invalidate();
                }
            });
        }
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
    private static volatile long sLastExitPkgSyncMs = 0L;
    private static volatile String sLastExitPkg = null;
    private static volatile String sLastIslandRect = null;

    private static void syncActiveExitPackage() {
        syncActiveExitPackage(false);
    }

    private static void syncActiveExitPackage(boolean force) {
        Context ctx = sApp;
        if (ctx == null) return;
        long now = SystemClock.uptimeMillis();
        if (!force && now - sLastExitPkgSyncMs < 150L) return;
        sLastExitPkgSyncMs = now;
        try {
            StringBuilder pkgs = new StringBuilder();
            android.media.session.MediaSessionManager msm =
                    (android.media.session.MediaSessionManager)
                            ctx.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (msm != null) {
                List<android.media.session.MediaController> list = msm.getActiveSessions(null);
                if (list != null) {
                    for (android.media.session.MediaController ctrl : list) {
                        if (ctrl == null) continue;
                        android.media.session.PlaybackState st = ctrl.getPlaybackState();
                        int state = st != null ? st.getState() : 0;
                        if (state == android.media.session.PlaybackState.STATE_PLAYING
                                || state == android.media.session.PlaybackState.STATE_BUFFERING
                                || state == android.media.session.PlaybackState.STATE_CONNECTING
                                || state == android.media.session.PlaybackState.STATE_PAUSED) {
                            String pkg = ctrl.getPackageName();
                            if (pkg != null && !pkg.isEmpty() && pkgs.indexOf(pkg) < 0) {
                                if (pkgs.length() > 0) pkgs.append(',');
                                pkgs.append(pkg);
                            }
                        }
                    }
                }
            }
            // Also include active ongoing telecom/audio/recording apps if present
            try {
                android.telecom.TelecomManager tm =
                        (android.telecom.TelecomManager) ctx.getSystemService(Context.TELECOM_SERVICE);
                if (tm != null && tm.isInCall()) {
                    String dialer = tm.getDefaultDialerPackage();
                    if (dialer != null && !dialer.isEmpty() && pkgs.indexOf(dialer) < 0) {
                        if (pkgs.length() > 0) pkgs.append(',');
                        pkgs.append(dialer);
                    }
                    if (pkgs.indexOf("com.samsung.android.incallui") < 0) {
                        if (pkgs.length() > 0) pkgs.append(',');
                        pkgs.append("com.samsung.android.incallui");
                    }
                }
            } catch (Throwable ignored) {
            }
            // Also include ongoing activity apps (Clock, Voice Recorder, Screen Record, Downloads, Navigation, etc.)
            for (String opkg : sOngoingActivePkgs) {
                if (opkg != null && !opkg.isEmpty() && pkgs.indexOf(opkg) < 0) {
                    if (pkgs.length() > 0) pkgs.append(',');
                    pkgs.append(opkg);
                }
            }
            String activePkg = pkgs.toString();
            if (!activePkg.equals(sLastExitPkg)) {
                sLastExitPkg = activePkg;
                Settings.Secure.putString(ctx.getContentResolver(), "unica_dynamicx_exit_pkg", activePkg);
            }

            // Publish exact Dynamic Island pill rect on screen so TouchWizHome flies directly into it
            float density = ctx.getResources().getDisplayMetrics().density;
            int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
            int offsetX = 0;
            int offsetY = 0;
            int compactW = 126;
            int compactH = 36;
            try {
                String raw = Settings.Secure.getString(ctx.getContentResolver(), "unica_dynamicx_prefs");
                if (raw != null && !raw.isEmpty()) {
                    org.json.JSONObject obj = new org.json.JSONObject(raw);
                    offsetX = obj.optInt("island_x", 0);
                    offsetY = obj.optInt("island_y", 0);
                    compactW = obj.optInt("island_compact_width", 126);
                    compactH = obj.optInt("island_compact_height", 36);
                }
            } catch (Throwable ignored) {
            }
            float pillW = Math.max(90f, compactW) * density;
            float pillH = Math.max(28f, compactH) * density;
            float left = (screenW - pillW) * 0.5f + (offsetX * density);
            float top = Math.max(4f * density, (10f + offsetY) * density);
            String rectStr = Math.round(left) + "," + Math.round(top) + ","
                    + Math.round(left + pillW) + "," + Math.round(top + pillH);
            if (!rectStr.equals(sLastIslandRect)) {
                sLastIslandRect = rectStr;
                Settings.Secure.putString(ctx.getContentResolver(), "unica_dynamicx_island_rect", rectStr);
            }
        } catch (Throwable ignored) {
        }
    }

    public static boolean shouldSuppressDraw(View host) {
        if (host != null) {
            sIslandHostRef = new WeakReference<>(host);
        }
        boolean masterOn = isMasterEnabled();
        if (!masterOn) {
            if (host != null) {
                try {
                    if (host.getAlpha() != 0f) host.setAlpha(0f);
                    if (host.getVisibility() != View.GONE) host.setVisibility(View.GONE);
                } catch (Throwable ignored) {
                }
            }
            return true;
        }
        if (host != null && host.getVisibility() == View.GONE) {
            try {
                host.setVisibility(View.VISIBLE);
            } catch (Throwable ignored) {
            }
        }
        syncActiveExitPackage();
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
        syncHeadsUpSuppression();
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

    private static final java.util.Set<String> sOngoingActivePkgs =
            java.util.Collections.newSetFromMap(new java.util.concurrent.ConcurrentHashMap<String, Boolean>());

    private static void syncHeadsUpSuppression() {
        Context ctx = sApp;
        if (ctx == null) return;
        try {
            boolean suppressNotif = isMasterEnabled() && isPluginEnabled("plugin_notification_enabled");
            int want = suppressNotif ? 0 : 1;
            int cur = Settings.Global.getInt(ctx.getContentResolver(), "heads_up_notifications_enabled", 1);
            if (cur != want) {
                Settings.Global.putInt(ctx.getContentResolver(), "heads_up_notifications_enabled", want);
            }
            // Also toggle Samsung Brief Pop-up / Edge Lighting strictly with Dynamic Island Notification plugin
            int curEdge = Settings.System.getInt(ctx.getContentResolver(), "edge_lighting", 1);
            if (curEdge != want) {
                Settings.System.putInt(ctx.getContentResolver(), "edge_lighting", want);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void initSystemUi(Application app) {
        if (app == null || sInitialized) return;
        String procName = Application.getProcessName();
        if (procName != null && !"com.android.systemui".equals(procName)) {
            return;
        }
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
            app.getContentResolver().registerContentObserver(
                    Settings.Secure.getUriFor("unica_dynamicx_bounce"),
                    false,
                    new ContentObserver(MAIN) {
                        @Override
                        public void onChange(boolean selfChange) {
                            triggerIslandBounce();
                        }
                    });
            syncHeadsUpSuppression();

            // Instant bounce broadcast from TouchWizHome on 1st app-close (no WRITE_SECURE_SETTINGS needed!)
            IntentFilter bounceFilter = new IntentFilter("com.zest.DYNAMICX_ISLAND_BOUNCE");
            app.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context context, Intent intent) {
                    triggerIslandBounce();
                }
            }, bounceFilter, Context.RECEIVER_EXPORTED);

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
        if (host != null) {
            sIslandHostRef = new WeakReference<>(host);
        }
    }

    private static void maybeTriggerNotificationIndicator(Object sbnObj) {
        if (!(sbnObj instanceof StatusBarNotification)) return;
        try {
            StatusBarNotification sbn = (StatusBarNotification) sbnObj;
            Notification n = sbn.getNotification();
            if (n == null) return;
            // Ignore ongoing/foreground/media notifications so music playback never triggers the bar
            if ((n.flags & (Notification.FLAG_ONGOING_EVENT
                    | Notification.FLAG_FOREGROUND_SERVICE)) != 0) {
                String pkg = sbn.getPackageName();
                if (pkg != null && !pkg.isEmpty()
                        && !"android".equals(pkg)
                        && !"com.android.systemui".equals(pkg)) {
                    sOngoingActivePkgs.add(pkg);
                    syncActiveExitPackage(true);
                }
                return;
            }
            if ((n.flags & Notification.FLAG_GROUP_SUMMARY) != 0) {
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
        if (key != null && key.endsWith("#onTaskStackChanged")) {
            syncActiveExitPackage(true);
        }
        XposedBridge.dispatchBefore(key, thisObj);
        XposedBridge.dispatchAfterVoid(key, thisObj);
    }

    public static void onAfter1(String key, Object thisObj, Object a0) {
        if (key != null && key.endsWith("#onTaskMovedToFront")) {
            syncActiveExitPackage(true);
        }
        XposedBridge.dispatchBefore(key, thisObj, a0);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0);
    }

    public static void onAfter2(String key, Object thisObj, Object a0, Object a1) {
        if (key != null && key.endsWith("#onNotificationPosted")) {
            maybeTriggerNotificationIndicator(a0);
            syncActiveExitPackage(true);
        } else if (key != null && key.endsWith("#onNotificationRemoved") && a0 instanceof StatusBarNotification) {
            try {
                String pkg = ((StatusBarNotification) a0).getPackageName();
                if (pkg != null) {
                    sOngoingActivePkgs.remove(pkg);
                    syncActiveExitPackage(true);
                }
            } catch (Throwable ignored) {
            }
        }
        XposedBridge.dispatchBefore(key, thisObj, a0, a1);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1);
    }

    public static void onAfter3(String key, Object thisObj, Object a0, Object a1, Object a2) {
        if (key != null && key.endsWith("#onNotificationRemoved") && a0 instanceof StatusBarNotification) {
            try {
                String pkg = ((StatusBarNotification) a0).getPackageName();
                if (pkg != null) {
                    sOngoingActivePkgs.remove(pkg);
                    syncActiveExitPackage(true);
                }
            } catch (Throwable ignored) {
            }
        }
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

    private static final Paint HEART_FILL_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint HEART_STROKE_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path HEART_PATH = new Path();
    private static volatile boolean sMediaLiked = false;
    private static volatile boolean sMediaLikeDown = false;

    static {
        HEART_FILL_PAINT.setStyle(Paint.Style.FILL);
        HEART_FILL_PAINT.setColor(0xFFFF375F);
        HEART_STROKE_PAINT.setStyle(Paint.Style.STROKE);
        HEART_STROKE_PAINT.setColor(0xCCFFFFFF);
        HEART_STROKE_PAINT.setStrokeCap(Paint.Cap.ROUND);
        HEART_STROKE_PAINT.setStrokeJoin(Paint.Join.ROUND);
    }

    private static boolean isExpandedMediaView(View view) {
        if (view == null) return false;
        float d = view.getResources().getDisplayMetrics().density;
        return view.getWidth() >= 220f * d && view.getHeight() >= 115f * d;
    }

    private static void getMediaLikeCenter(View view, float[] outXY) {
        float d = view.getResources().getDisplayMetrics().density;
        outXY[0] = 32f * d;
        outXY[1] = view.getHeight() - 36f * d;
    }

    public static void drawMediaLikeButton(View view, Canvas canvas) {
        if (canvas == null || !isExpandedMediaView(view)) return;
        float d = view.getResources().getDisplayMetrics().density;
        float[] center = new float[2];
        getMediaLikeCenter(view, center);
        float cx = center[0];
        float cy = center[1];
        float s = 9.5f * d;

        HEART_PATH.reset();
        HEART_PATH.moveTo(cx, cy + s * 0.85f);
        HEART_PATH.cubicTo(
                cx - s * 1.15f, cy + s * 0.15f,
                cx - s * 1.15f, cy - s * 0.75f,
                cx - s * 0.45f, cy - s * 0.75f);
        HEART_PATH.cubicTo(
                cx - s * 0.15f, cy - s * 0.75f,
                cx, cy - s * 0.45f,
                cx, cy - s * 0.35f);
        HEART_PATH.cubicTo(
                cx, cy - s * 0.45f,
                cx + s * 0.15f, cy - s * 0.75f,
                cx + s * 0.45f, cy - s * 0.75f);
        HEART_PATH.cubicTo(
                cx + s * 1.15f, cy - s * 0.75f,
                cx + s * 1.15f, cy + s * 0.15f,
                cx, cy + s * 0.85f);
        HEART_PATH.close();

        if (sMediaLiked) {
            canvas.drawPath(HEART_PATH, HEART_FILL_PAINT);
        } else {
            HEART_STROKE_PAINT.setStrokeWidth(1.9f * d);
            canvas.drawPath(HEART_PATH, HEART_STROKE_PAINT);
        }
    }

    public static boolean handleMediaLikeTouch(View view, android.view.MotionEvent event) {
        if (event == null || !isExpandedMediaView(view)) return false;
        float d = view.getResources().getDisplayMetrics().density;
        float[] center = new float[2];
        getMediaLikeCenter(view, center);
        float dx = event.getX() - center[0];
        float dy = event.getY() - center[1];
        float hitRadius = 24f * d;
        boolean inside = (dx * dx + dy * dy) <= (hitRadius * hitRadius);

        switch (event.getActionMasked()) {
            case android.view.MotionEvent.ACTION_DOWN:
                if (inside) {
                    sMediaLikeDown = true;
                    return true;
                }
                sMediaLikeDown = false;
                return false;
            case android.view.MotionEvent.ACTION_MOVE:
                return sMediaLikeDown;
            case android.view.MotionEvent.ACTION_UP:
                if (sMediaLikeDown) {
                    sMediaLikeDown = false;
                    if (inside) {
                        sMediaLiked = !sMediaLiked;
                        try {
                            view.performHapticFeedback(android.view.HapticFeedbackConstants.VIRTUAL_KEY);
                        } catch (Throwable ignored) {
                        }
                        triggerActiveMediaLike(view.getContext(), sMediaLiked);
                        view.invalidate();
                    }
                    return true;
                }
                return false;
            case android.view.MotionEvent.ACTION_CANCEL:
                boolean was = sMediaLikeDown;
                sMediaLikeDown = false;
                return was;
            default:
                return false;
        }
    }

    private static void triggerActiveMediaLike(Context ctx, boolean liked) {
        if (ctx == null) return;
        try {
            android.media.session.MediaSessionManager msm =
                    (android.media.session.MediaSessionManager)
                            ctx.getSystemService(Context.MEDIA_SESSION_SERVICE);
            if (msm == null) return;
            List<android.media.session.MediaController> list = msm.getActiveSessions(null);
            if (list == null || list.isEmpty()) return;
            android.media.session.MediaController ctrl = list.get(0);
            if (ctrl == null) return;
            android.media.session.PlaybackState st = ctrl.getPlaybackState();
            if (st != null && st.getCustomActions() != null) {
                for (android.media.session.PlaybackState.CustomAction ca : st.getCustomActions()) {
                    String a = (ca.getAction() != null ? ca.getAction() : "")
                            + " "
                            + (ca.getName() != null ? ca.getName() : "");
                    String low = a.toLowerCase(java.util.Locale.ROOT);
                    if (low.contains("like") || low.contains("heart") || low.contains("fav") || low.contains("love") || low.contains("thumb_up")) {
                        ctrl.getTransportControls().sendCustomAction(ca, ca.getExtras());
                        return;
                    }
                }
            }
            ctrl.getTransportControls().setRating(android.media.Rating.newHeartRating(liked));
        } catch (Throwable ignored) {
        }
    }

    private static volatile boolean sInSyntheticDispatch = false;
    private static volatile float sSwipeDownX = 0f;
    private static volatile float sSwipeDownY = 0f;
    private static volatile int sSwipeState = 0; // 0=none, 1=down(expand), 2=up(dismiss)

    private static volatile long sLastBounceExecMs = 0L;

    public static void triggerIslandBounce() {
        long now = SystemClock.uptimeMillis();
        if (now - sLastBounceExecMs < 220L) return;
        sLastBounceExecMs = now;
        WeakReference<View> ref = sIslandHostRef;
        final View host = ref != null ? ref.get() : null;
        if (host == null) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    float d = host.getResources().getDisplayMetrics().density;
                    host.animate().cancel();
                    if (host.getWidth() > 0) host.setPivotX(host.getWidth() * 0.5f);
                    host.setPivotY(0f);
                    host.animate()
                            .scaleX(1.18f)
                            .scaleY(1.32f)
                            .translationY(3.5f * d)
                            .setDuration(125L)
                            .setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f))
                            .withEndAction(new Runnable() {
                                @Override
                                public void run() {
                                    host.animate()
                                            .scaleX(1f)
                                            .scaleY(1f)
                                            .translationY(0f)
                                            .setDuration(260L)
                                            .setInterpolator(new android.view.animation.OvershootInterpolator(2.6f))
                                            .start();
                                }
                            })
                            .start();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    public static boolean interceptIslandSwipe(View host, android.view.MotionEvent ev) {
        // Do NOT intercept vertical drags on the island host — intercepting ACTION_MOVE here
        // breaks Flashlight brightness drag, Clock controls, and DynamicX's native gesture physics.
        return false;
    }

    private static void cancelAndDismissSwipeUp(final View host, android.view.MotionEvent ev, float d) {
        sInSyntheticDispatch = true;
        try {
            android.view.MotionEvent cancel = android.view.MotionEvent.obtain(ev);
            cancel.setAction(android.view.MotionEvent.ACTION_CANCEL);
            host.dispatchTouchEvent(cancel);
            cancel.recycle();
        } catch (Throwable ignored) {
        } finally {
            sInSyntheticDispatch = false;
        }
        try {
            host.animate().translationY(-28f * d).alpha(0f).setDuration(140L)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            host.setTranslationY(0f);
                            host.setAlpha(1f);
                            host.invalidate();
                        }
                    }).start();
        } catch (Throwable ignored) {
        }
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
