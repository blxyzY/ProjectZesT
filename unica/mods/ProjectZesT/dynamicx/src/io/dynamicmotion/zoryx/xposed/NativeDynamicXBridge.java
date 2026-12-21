package io.dynamicmotion.zoryx.xposed;

import android.animation.ValueAnimator;
import android.app.ActivityManager;
import android.app.Application;
import android.app.KeyguardManager;
import android.app.Notification;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XSharedPreferences;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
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

    // Visual settings cache (updated immediately on prefs change)
    private static volatile boolean sLiquidIsland = false;
    private static volatile boolean sBlurEnabled = true;
    private static volatile int sBlurIntensity = 50; // 0..100
    private static volatile boolean sNotchMode = false;
    private static volatile boolean sHideDuringSystemPanels = true;
    private static volatile boolean sMasterEnabledCache = true;
    private static volatile boolean sMasterCacheLoaded = false;
    private static volatile long sLastExitSyncMs = 0L;
    private static volatile int sLastHostW = -1;
    private static volatile int sLastHostH = -1;
    private static volatile int sLastWinBlurRadius = -1;

    // Hardware BackgroundBlurDrawable cache per View (100% pixel-locked inside Canvas, zero floating child Views!)
    private static final WeakHashMap<View, Drawable> sBlurDrawables = new WeakHashMap<>();
    private static final WeakHashMap<Drawable, Integer> sBlurRadii = new WeakHashMap<>();
    private static final WeakHashMap<Drawable, Float> sBlurCorners = new WeakHashMap<>();
    private static volatile boolean sBlurReflectChecked = false;
    private static volatile Method sGetViewRootImpl = null;
    private static volatile Method sCreateBgBlurDrawable = null;
    private static volatile Method sBbdSetBlurRadius = null;
    private static volatile Method sBbdSetCornerRadius = null;
    private static volatile Method sBbdSetColor = null;
    private static volatile Field sZu0IllField = null;
    private static volatile boolean sZu0IllChecked = false;

    // Liquid Glass paints & caches
    private static final Paint LIQUID_SHEEN_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint LIQUID_RIM_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint LIQUID_FILL_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint METABALL_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint METABALL_RIM_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path METABALL_PATH = new Path();
    private static final Path TMP_RECT_PATH = new Path();
    private static final RectF TMP_PILL_BOUNDS = new RectF();
    private static final RectF TMP_DRAW_BOUNDS = new RectF();
    private static float sCachedSheenH = -1f;
    private static float sCachedSheenTop = -1f;
    private static float sCachedSheenLeft = -1f;
    private static float sCachedSheenRight = -1f;
    private static Shader sCachedFillShader = null;
    private static float sCachedFillTop = -1f;
    private static float sCachedFillBot = -1f;
    private static int sCachedFillAlpha = -1;
    private static int sCachedFillBlur = -1;
    private static boolean sCachedFillBlurEn = false;

    // Metaball liquid fusion animation state
    private static volatile float sMetaballProgress = 0f; // 0 = idle, >0..1 = active
    private static volatile int sMetaballStyle = 0;       // 0=fluid, 1=float, 2=vortex
    private static volatile float sMetaballNormX = 0.5f;  // 0..1 horizontal origin of closing app
    private static ValueAnimator sMetaballAnim = null;

    // Notification auto-expand debounce & Clock state guards
    private static Runnable sPendingAutoExpand = null;
    private static volatile long sClockFrozenMs = 0L;
    private static volatile long sClockFreezeUntilMs = 0L;
    private static volatile long sClockDismissedUntilMs = 0L;
    private static volatile String sLastForegroundPkg = "";
    private static volatile boolean sWt1ReflectChecked = false;
    private static volatile Field sYk2L1Field = null;
    private static volatile Field sUn1OoField = null;
    private static volatile Field sWt1IiField = null;
    private static volatile Field sL7LlField = null;

    static {
        LIQUID_SHEEN_PAINT.setStyle(Paint.Style.FILL);
        LIQUID_RIM_PAINT.setStyle(Paint.Style.STROKE);
        LIQUID_FILL_PAINT.setStyle(Paint.Style.FILL);
        METABALL_PAINT.setStyle(Paint.Style.FILL);
        METABALL_PAINT.setColor(0xFF000000);
        METABALL_RIM_PAINT.setStyle(Paint.Style.STROKE);
        METABALL_RIM_PAINT.setColor(0x90FFFFFF);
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

    private static void refreshVisualPrefs() {
        Context ctx = sApp;
        if (ctx == null) return;
        try {
            String raw = Settings.Secure.getString(ctx.getContentResolver(), XSharedPreferences.SECURE_KEY);
            if (raw != null && !raw.isEmpty()) {
                org.json.JSONObject obj = new org.json.JSONObject(raw);
                sLiquidIsland = obj.optBoolean("liquid_island_enabled", false);
                sBlurEnabled = obj.optBoolean("blur_enabled", true);
                sNotchMode = obj.optBoolean("show_as_notch", false);
                sHideDuringSystemPanels = obj.optBoolean("hide_during_system_panels", true);
                int bi = 50;
                if (obj.has("blur_intensity")) {
                    Object rawBi = obj.opt("blur_intensity");
                    if (rawBi instanceof Integer) {
                        bi = ((Integer) rawBi).intValue();
                    } else if (rawBi instanceof Number) {
                        double dv = ((Number) rawBi).doubleValue();
                        bi = (dv <= 3.0 && dv > 0.0 && dv != Math.floor(dv))
                                ? (int) Math.round((dv / 3.0) * 100.0)
                                : (int) Math.round(dv);
                    }
                }
                sBlurIntensity = Math.max(0, Math.min(100, bi));
                sLastWinBlurRadius = -1;
                sCachedFillShader = null;
                sCachedSheenH = -1f;
                synchronized (sBlurRadii) {
                    sBlurRadii.clear();
                    sBlurCorners.clear();
                }
                sMasterEnabledCache = Settings.Secure.getInt(ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
                sMasterCacheLoaded = true;
                return;
            }
        } catch (Throwable ignored) {
        }
        sLiquidIsland = false;
        sBlurEnabled = true;
        sNotchMode = false;
        sHideDuringSystemPanels = true;
        sBlurIntensity = 50;
        sLastWinBlurRadius = -1;
        sCachedFillShader = null;
        sCachedSheenH = -1f;
        synchronized (sBlurRadii) {
            sBlurRadii.clear();
            sBlurCorners.clear();
        }
        try {
            sMasterEnabledCache = Settings.Secure.getInt(ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
            sMasterCacheLoaded = true;
        } catch (Throwable ignored) {
        }
    }

    public static boolean isMasterEnabled() {
        if (sMasterCacheLoaded) return sMasterEnabledCache;
        Context ctx = sApp;
        if (ctx == null) return true;
        try {
            boolean v = Settings.Secure.getInt(ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
            sMasterEnabledCache = v;
            sMasterCacheLoaded = true;
            return v;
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
        String lower = pkg.toLowerCase(Locale.ROOT);
        return lower.contains("smartcapture")
                || lower.contains("screenrecord")
                || lower.contains("screen_record")
                || lower.contains("screenrecorder");
    }

    public static boolean shouldHideStatusBarSlot(String slot) {
        if (slot == null || !shouldSuppressNowBarRecord()) return false;
        String lower = slot.toLowerCase(Locale.ROOT);
        return lower.startsWith("com.samsung.android.app.smartcapture")
                || lower.contains("smartcapture")
                || lower.equals("screen_record")
                || lower.contains("screenrecord")
                || lower.contains("screen_record")
                || lower.contains("screenrecorder")
                || lower.contains("screen_capture")
                || lower.contains("screencapture")
                || lower.equals("recording")
                || lower.contains("media_projection")
                || lower.equals("cast");
    }

    public static boolean shouldHideStatusBarIcon(String slot, StatusBarNotification sbn) {
        if (!shouldSuppressNowBarRecord()) return false;
        if (shouldHideStatusBarSlot(slot)) return true;
        if (sbn != null) {
            try {
                Notification n = sbn.getNotification();
                String ch = n != null ? n.getChannelId() : null;
                if (ch != null) {
                    String chLow = ch.toLowerCase(Locale.ROOT);
                    if (chLow.contains("recording_screen") || chLow.contains("screen_record") || chLow.contains("screenrecord")) {
                        return true;
                    }
                }
                if (shouldHideOngoingPackage(sbn.getPackageName())) {
                    if (n != null && (n.flags & (Notification.FLAG_ONGOING_EVENT
                            | Notification.FLAG_FOREGROUND_SERVICE)) != 0) {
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
            Method mPkg = item.getClass().getMethod("getPackageName");
            Object pkg = mPkg.invoke(item);
            if (pkg instanceof String && shouldHideOngoingPackage((String) pkg)) return true;
        } catch (Throwable ignored) {
        }
        try {
            Method mKey = item.getClass().getMethod("getNowBarKey");
            Object key = mKey.invoke(item);
            if (key instanceof String && shouldHideOngoingPackage((String) key)) return true;
        } catch (Throwable ignored) {
        }
        String s = String.valueOf(item).toLowerCase(Locale.ROOT);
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

    /**
     * Normalizes localized decimal commas (e.g. Indonesian Samsung Clock "00:19,85")
     * to dots ("00:19.85") so DynamicX duration parser never falls back to 00:00.00.
     */
    public static String normalizeDurationText(String s) {
        if (s == null || s.indexOf(',') < 0) return s;
        return s.replace(',', '.');
    }

    /**
     * Synthesizes valid MediaMetadata for apps (especially Telegram / video players) whose
     * MediaSession has null metadata or empty title/artist/duration so DynamicX MediaPlugin
     * always displays them in the Dynamic Island.
     */
    public static MediaMetadata ensureMediaMetadata(MediaController ctrl, MediaMetadata meta) {
        if (ctrl == null) return meta;
        try {
            String pkg = ctrl.getPackageName();
            if (pkg == null || pkg.isEmpty()) return meta;

            boolean hasTitle = false;
            boolean hasArtist = false;
            long duration = 0L;
            if (meta != null) {
                String t = meta.getString(MediaMetadata.METADATA_KEY_TITLE);
                if (t == null || t.trim().isEmpty()) {
                    t = meta.getString(MediaMetadata.METADATA_KEY_DISPLAY_TITLE);
                }
                hasTitle = (t != null && !t.trim().isEmpty());
                String a = meta.getString(MediaMetadata.METADATA_KEY_ARTIST);
                if (a == null || a.trim().isEmpty()) {
                    a = meta.getString(MediaMetadata.METADATA_KEY_ALBUM_ARTIST);
                }
                hasArtist = (a != null && !a.trim().isEmpty());
                duration = meta.getLong(MediaMetadata.METADATA_KEY_DURATION);
            }
            if (meta != null && (hasTitle || hasArtist || duration > 0L)) {
                return meta;
            }

            PlaybackState st = ctrl.getPlaybackState();
            int state = st != null ? st.getState() : PlaybackState.STATE_NONE;
            boolean active = (state == PlaybackState.STATE_PLAYING
                    || state == PlaybackState.STATE_BUFFERING
                    || state == PlaybackState.STATE_CONNECTING
                    || (state == PlaybackState.STATE_PAUSED && isTelegramOrVideoPkg(pkg)));
            if (!active) return meta;

            String label = resolveAppLabel(pkg);
            long synthDur = (st != null && st.getPosition() > 0L) ? (st.getPosition() + 1000L) : 1000L;
            MediaMetadata.Builder b = (meta != null)
                    ? new MediaMetadata.Builder(meta)
                    : new MediaMetadata.Builder();
            if (!hasTitle) {
                b.putString(MediaMetadata.METADATA_KEY_TITLE, label);
            }
            if (!hasArtist) {
                b.putString(MediaMetadata.METADATA_KEY_ARTIST,
                        isTelegramOrVideoPkg(pkg) ? "Playing video" : label);
            }
            if (duration <= 0L) {
                b.putLong(MediaMetadata.METADATA_KEY_DURATION, synthDur);
            }
            return b.build();
        } catch (Throwable ignored) {
            return meta;
        }
    }

    private static boolean isTelegramOrVideoPkg(String pkg) {
        if (pkg == null) return false;
        String low = pkg.toLowerCase(Locale.ROOT);
        return low.contains("telegram")
                || low.contains("challegram")
                || low.contains("nekogram")
                || low.contains("nekox")
                || low.contains("ayugram")
                || low.contains("nagram")
                || low.contains("exteragram")
                || low.contains("plus.messenger")
                || low.contains("video");
    }

    private static String resolveAppLabel(String pkg) {
        Context ctx = sApp;
        if (ctx != null && pkg != null) {
            try {
                PackageManager pm = ctx.getPackageManager();
                ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                CharSequence cs = pm.getApplicationLabel(ai);
                if (cs != null && cs.length() > 0) {
                    return cs.toString();
                }
            } catch (Throwable ignored) {
            }
        }
        if (pkg != null && pkg.toLowerCase(Locale.ROOT).contains("telegram")) {
            return "Telegram";
        }
        return pkg != null ? pkg : "Media";
    }

    public static void onShadeState(int state) {
        // Only safety-restore visibility when shade returns to CLOSED (0).
        // Panel open hiding is driven directly by ControlCenter.syncIslandPanel() so
        // transient ShadeExpansionStateManager states never falsely hide the island!
        if (state == 0) {
            setPanelOpen(false);
        }
    }

    public static void setPanelOpen(boolean open) {
        sControlPanelOpen = open;
        WeakReference<View> ref = sIslandHostRef;
        final View host = ref != null ? ref.get() : null;
        if (host != null) {
            Runnable applyVis = new Runnable() {
                @Override
                public void run() {
                    boolean masterOn = isMasterEnabled();
                    if (!masterOn) {
                        host.setAlpha(0f);
                        host.setVisibility(View.GONE);
                        View child = getXu0Child(host);
                        if (child != null) {
                            child.setAlpha(0f);
                            child.setVisibility(View.GONE);
                        }
                        updateWindowBlurBehind(host, 0);
                        return;
                    }
                    boolean hide = sControlPanelOpen && sHideDuringSystemPanels && !isKeyguardLocked();
                    int vis = hide ? View.INVISIBLE : View.VISIBLE;
                    float alpha = hide ? 0f : 1f;
                    host.setAlpha(alpha);
                    host.setVisibility(vis);
                    View child = getXu0Child(host);
                    if (child != null) {
                        child.setAlpha(alpha);
                        child.setVisibility(vis);
                    }
                    View root = host.getRootView();
                    if (root != null && root != host) {
                        root.setAlpha(alpha);
                        root.setVisibility(vis);
                    }
                    if (hide) {
                        updateWindowBlurBehind(host, 0);
                        restoreStatusBarViews();
                    }
                    host.invalidate();
                }
            };
            if (Looper.myLooper() == Looper.getMainLooper()) {
                applyVis.run();
            } else {
                MAIN.post(applyVis);
            }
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
                    View child = getXu0Child(host);
                    if (child != null) {
                        child.invalidate();
                    }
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
                List<MediaController> list = msm.getActiveSessions(null);
                if (list != null) {
                    for (MediaController ctrl : list) {
                        if (ctrl == null) continue;
                        PlaybackState st = ctrl.getPlaybackState();
                        int state = st != null ? st.getState() : 0;
                        if (state == PlaybackState.STATE_PLAYING
                                || state == PlaybackState.STATE_BUFFERING
                                || state == PlaybackState.STATE_CONNECTING
                                || state == PlaybackState.STATE_PAUSED) {
                            String pkg = ctrl.getPackageName();
                            if (pkg != null && !pkg.isEmpty() && pkgs.indexOf(pkg) < 0) {
                                if (pkgs.length() > 0) pkgs.append(',');
                                pkgs.append(pkg);
                            }
                        }
                    }
                }
            }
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

    /**
     * Pushes the current foreground app package directly into DynamicX (o.yk2.l1.Io0(pkg))
     * so suppress_when_app_open immediately hides Clock/Media/etc. when that app is open.
     */
    private static void pushForegroundPackage(Object taskInfoObj) {
        final Context ctx = sApp;
        if (ctx == null) return;
        String pkg = null;
        try {
            if (taskInfoObj instanceof ActivityManager.RunningTaskInfo) {
                ComponentName cn = ((ActivityManager.RunningTaskInfo) taskInfoObj).topActivity;
                if (cn != null) pkg = cn.getPackageName();
            }
        } catch (Throwable ignored) {
        }
        if (pkg == null || pkg.isEmpty()) {
            try {
                Class<?> piCls = Class.forName("o.pi", false, NativeDynamicXBridge.class.getClassLoader());
                Method m = piCls.getDeclaredMethod("l0O", Context.class);
                m.setAccessible(true);
                Object res = m.invoke(null, ctx);
                if (res instanceof String && !((String) res).isEmpty()) {
                    pkg = (String) res;
                }
            } catch (Throwable ignored) {
            }
        }
        if (pkg == null || pkg.isEmpty()) {
            try {
                ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
                if (am != null) {
                    @SuppressWarnings("deprecation")
                    List<ActivityManager.RunningTaskInfo> tasks = am.getRunningTasks(3);
                    if (tasks != null && !tasks.isEmpty() && tasks.get(0).topActivity != null) {
                        pkg = tasks.get(0).topActivity.getPackageName();
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        if (pkg == null || pkg.isEmpty()) return;
        final String topPkg = pkg;
        final String prevPkg = sLastForegroundPkg;
        sLastForegroundPkg = topPkg;
        boolean leftClock = prevPkg != null
                && prevPkg.toLowerCase(Locale.ROOT).contains("clock")
                && !topPkg.toLowerCase(Locale.ROOT).contains("clock");
        if (leftClock) {
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 140L);
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 460L);
        }
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> yk2 = Class.forName("o.yk2", false, NativeDynamicXBridge.class.getClassLoader());
                    Field fL1 = yk2.getDeclaredField("l1");
                    fL1.setAccessible(true);
                    Object un1 = fL1.get(null);
                    if (un1 != null) {
                        Method mIo0 = un1.getClass().getDeclaredMethod("Io0", String.class);
                        mIo0.setAccessible(true);
                        mIo0.invoke(un1, topPkg);
                    }
                } catch (Throwable ignored) {
                }
            }
        });
    }

    /**
     * Immediately purges removed Samsung Clock notifications so stopping/resetting
     * a stopwatch or timer inside the Clock app clears the Dynamic Island immediately.
     */
    private static void onClockNotificationRemoved(StatusBarNotification sbn) {
        if (sbn == null) return;
        try {
            String pkg = sbn.getPackageName();
            if (pkg == null || !pkg.toLowerCase(Locale.ROOT).contains("clock")) return;
            final String key = sbn.getKey();
            sClockFrozenMs = 0L;
            sClockFreezeUntilMs = 0L;
            purgeClockEntries(key, true);
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 160L);
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 480L);
        } catch (Throwable ignored) {
        }
    }

    public static long preservePausedStopwatchMs(long parsedMs, long prevMs) {
        if (parsedMs > 0L) {
            sClockFrozenMs = parsedMs;
            return parsedMs;
        }
        long now = SystemClock.elapsedRealtime();
        if (now < sClockFreezeUntilMs && sClockFrozenMs > 0L) {
            return sClockFrozenMs;
        }
        if (prevMs > 0L) {
            sClockFrozenMs = prevMs;
            return prevMs;
        }
        return sClockFrozenMs > 0L ? sClockFrozenMs : parsedMs;
    }

    public static boolean isClockDismissed() {
        return SystemClock.elapsedRealtime() < sClockDismissedUntilMs;
    }

    /**
     * Ensures a running Stopwatch (kind == 2) ALWAYS has a Stop/Reset button (type 3)
     * alongside Pause (type 1), even when Samsung Clock only exposes Lap + Pause.
     */
    @SuppressWarnings("unchecked")
    public static List ensureStopwatchStopAction(int kind, int state, List actions) {
        if (kind != 2 || actions == null) return actions;
        try {
            boolean hasPause = false;
            boolean hasStop = false;
            for (Object a : actions) {
                if (a == null) continue;
                Field fType = a.getClass().getDeclaredField("lo");
                fType.setAccessible(true);
                int t = fType.getInt(a);
                if (t == 1) hasPause = true;
                if (t == 3 || t == 4) hasStop = true;
            }
            if (hasPause && !hasStop) {
                Class<?> zfCls = Class.forName("o.zf", false, NativeDynamicXBridge.class.getClassLoader());
                Constructor<?> ctor = zfCls.getConstructor(
                        String.class, android.app.PendingIntent.class, int.class,
                        String.class, android.widget.RemoteViews.class, int.class);
                Object stopAction = ctor.newInstance(
                        "Stop", null, Integer.valueOf(3), "stop", null, Integer.valueOf(-1));
                java.util.ArrayList<Object> copy = new java.util.ArrayList<>(actions);
                copy.add(stopAction);
                return copy;
            }
        } catch (Throwable ignored) {
        }
        return actions;
    }

    @SuppressWarnings("unchecked")
    private static void purgeClockEntries(String matchKey, boolean removeAllClock) {
        try {
            ClassLoader cl = NativeDynamicXBridge.class.getClassLoader();
            Class<?> hgCls = Class.forName("o.hg", false, cl);
            Field fLl = hgCls.getDeclaredField("ll");
            Field fL0 = hgCls.getDeclaredField("l0");
            Field fLO = hgCls.getDeclaredField("lO");
            fLl.setAccessible(true);
            fL0.setAccessible(true);
            fLO.setAccessible(true);
            Object flow = fLl.get(null);
            Object lock = fLO.get(null);
            Set<String> keySet = (Set<String>) fL0.get(null);
            if (flow == null || lock == null) return;

            Method mGet = flow.getClass().getMethod("getValue");
            Method mSet = flow.getClass().getMethod("IO", Object.class, Object.class);

            Class<?> fgCls = Class.forName("o.fg", false, cl);
            Field fFgLo = fgCls.getDeclaredField("lo");
            fFgLo.setAccessible(true);
            Map<String, Object> fgMap = (Map<String, Object>) fFgLo.get(null);

            synchronized (lock) {
                Object curObj = mGet.invoke(flow);
                if (!(curObj instanceof Map)) return;
                Map<String, Object> cur = (Map<String, Object>) curObj;
                if (cur.isEmpty()) return;
                HashMap<String, Object> next = new HashMap<>(cur.size());
                boolean changed = false;
                for (Map.Entry<String, Object> e : cur.entrySet()) {
                    String k = e.getKey();
                    boolean drop = (matchKey != null && matchKey.equals(k))
                            || (removeAllClock && k != null && k.toLowerCase(Locale.ROOT).contains("clock"));
                    if (drop) {
                        changed = true;
                        if (keySet != null) keySet.remove(k);
                        if (fgMap != null) {
                            synchronized (fgMap) {
                                fgMap.remove(k);
                            }
                        }
                    } else {
                        next.put(k, e.getValue());
                    }
                }
                if (changed) {
                    mSet.invoke(flow, null, next);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void triggerClockRefresh() {
        try {
            Class<?> ki1Cls = Class.forName("o.ki1", false, NativeDynamicXBridge.class.getClassLoader());
            Method mIl = ki1Cls.getDeclaredMethod("Il");
            mIl.setAccessible(true);
            mIl.invoke(null);
        } catch (Throwable ignored) {
        }
    }

    /**
     * Called from o.lll :pswitch_14 right after tapping a Clock island button (Pause / Stop / Reset).
     * Optimistically updates o.hg.ll on Tap #1 so:
     *  - PAUSE (type 1) freezes the active stopwatch immediately at its exact mm:ss.cc (never 00:00.00!)
     *  - STOP / RESET / CLOSE (type 3 / 4) removes the clock pill immediately on tap #1!
     */
    @SuppressWarnings("unchecked")
    public static void onClockActionClicked(Object clockPlugin, Object actionObj) {
        if (actionObj == null) return;
        try {
            Field fType = actionObj.getClass().getDeclaredField("lo");
            fType.setAccessible(true);
            final int type = fType.getInt(actionObj);
            final long now = SystemClock.elapsedRealtime();
            if (type == 3 || type == 4) {
                // STOP / RESET / CLOSE: trigger real Samsung Clock pause/reset if available, then clear immediately
                sClockDismissedUntilMs = now + 2200L;
                sClockFrozenMs = 0L;
                sClockFreezeUntilMs = 0L;
                try {
                    fireClockUnderlyingStopOrPause();
                } catch (Throwable ignored) {
                }
                purgeClockEntries(null, true);
                MAIN.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        purgeClockEntries(null, true);
                    }
                }, 260L);
                return;
            } else if (type == 1) {
                // PAUSE: immediately freeze running stopwatch at exact current elapsed time (never 00:00!)
                ClassLoader cl = NativeDynamicXBridge.class.getClassLoader();
                Class<?> hgCls = Class.forName("o.hg", false, cl);
                Field fLl = hgCls.getDeclaredField("ll");
                Field fLO = hgCls.getDeclaredField("lO");
                fLl.setAccessible(true);
                fLO.setAccessible(true);
                Object flow = fLl.get(null);
                Object lock = fLO.get(null);
                if (flow != null && lock != null) {
                    Method mGet = flow.getClass().getMethod("getValue");
                    Method mSet = flow.getClass().getMethod("IO", Object.class, Object.class);
                    synchronized (lock) {
                        Object curObj = mGet.invoke(flow);
                        if (curObj instanceof Map) {
                            Map<String, Object> cur = (Map<String, Object>) curObj;
                            HashMap<String, Object> next = new HashMap<>(cur.size());
                            boolean changed = false;
                            for (Map.Entry<String, Object> e : cur.entrySet()) {
                                Object ug = e.getValue();
                                Object updated = freezeRunningClockEntry(ug, now);
                                if (updated != null && updated != ug) {
                                    next.put(e.getKey(), updated);
                                    changed = true;
                                } else {
                                    next.put(e.getKey(), ug);
                                }
                            }
                            if (changed) {
                                mSet.invoke(flow, null, next);
                            }
                        }
                    }
                }
            } else if (type == 2) {
                // RESUME: clear any pause freeze lock
                sClockFreezeUntilMs = 0L;
                sClockDismissedUntilMs = 0L;
            }
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 340L);
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    triggerClockRefresh();
                }
            }, 820L);
        } catch (Throwable ignored) {
        }
    }

    @SuppressWarnings("unchecked")
    private static void fireClockUnderlyingStopOrPause() {
        ClassLoader cl = NativeDynamicXBridge.class.getClassLoader();
        try {
            Class<?> hgCls = Class.forName("o.hg", false, cl);
            Field fLl = hgCls.getDeclaredField("ll");
            fLl.setAccessible(true);
            Object flow = fLl.get(null);
            if (flow == null) return;
            Object curObj = flow.getClass().getMethod("getValue").invoke(flow);
            if (!(curObj instanceof Map)) return;
            Map<String, Object> cur = (Map<String, Object>) curObj;
            Context ctx = sApp;
            for (Object ug : cur.values()) {
                if (ug == null) continue;
                Object actsObj = ug.getClass().getDeclaredField("II").get(ug);
                if (!(actsObj instanceof List)) continue;
                List<?> acts = (List<?>) actsObj;
                // Prefer real Reset/Stop PendingIntent/RemoteViews, fallback to Pause if running
                Object chosen = null;
                for (Object a : acts) {
                    if (a == null) continue;
                    int t = a.getClass().getDeclaredField("lo").getInt(a);
                    Object pi = a.getClass().getDeclaredField("lI").get(a);
                    Object rv = a.getClass().getDeclaredField("l0").get(a);
                    if (pi == null && rv == null) continue;
                    if (t == 3 || t == 4) { chosen = a; break; }
                    if (t == 1 && chosen == null) chosen = a;
                }
                if (chosen != null) {
                    Object pi = chosen.getClass().getDeclaredField("lI").get(chosen);
                    if (pi instanceof android.app.PendingIntent) {
                        ((android.app.PendingIntent) pi).send();
                    } else if (ctx != null) {
                        Object rv = chosen.getClass().getDeclaredField("l0").get(chosen);
                        int vid = chosen.getClass().getDeclaredField("l1").getInt(chosen);
                        if (rv instanceof android.widget.RemoteViews && vid != -1) {
                            android.widget.FrameLayout fl = new android.widget.FrameLayout(ctx);
                            View v = ((android.widget.RemoteViews) rv).apply(ctx, fl);
                            View btn = v.findViewById(vid);
                            if (btn != null) btn.performClick();
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static Object freezeRunningClockEntry(Object ug, long now) {
        if (ug == null) return ug;
        try {
            Class<?> cls = ug.getClass();
            int kind = cls.getDeclaredField("ll").getInt(ug);  // 1=timer, 2=stopwatch
            int state = cls.getDeclaredField("lI").getInt(ug); // 1=running, 2=paused
            if (state != 1) return ug;
            Method mCur = cls.getDeclaredMethod("lo", long.class);
            mCur.setAccessible(true);
            long curVal = ((Long) mCur.invoke(ug, now)).longValue();
            if (curVal <= 0L && sClockFrozenMs > 0L) curVal = sClockFrozenMs;
            if (curVal < 0L) curVal = 0L;
            if (curVal > 0L) {
                sClockFrozenMs = curVal;
                sClockFreezeUntilMs = now + 2000L;
            }

            Constructor<?> ctor = cls.getConstructor(
                    int.class, int.class, long.class, long.class, boolean.class, int.class,
                    String.class, List.class, android.app.PendingIntent.class,
                    String.class, String.class, long.class, boolean.class, boolean.class);
            return ctor.newInstance(
                    Integer.valueOf(kind),
                    Integer.valueOf(2), // PAUSED
                    Long.valueOf(curVal),
                    Long.valueOf(now),
                    Boolean.valueOf(cls.getDeclaredField("l0").getBoolean(ug)),
                    Integer.valueOf(cls.getDeclaredField("l1").getInt(ug)),
                    cls.getDeclaredField("Il").get(ug),
                    cls.getDeclaredField("II").get(ug),
                    cls.getDeclaredField("Io").get(ug),
                    cls.getDeclaredField("IO").get(ug),
                    cls.getDeclaredField("I0").get(ug),
                    Long.valueOf(cls.getDeclaredField("I1").getLong(ug)),
                    Boolean.valueOf(cls.getDeclaredField("ol").getBoolean(ug)),
                    Boolean.valueOf(cls.getDeclaredField("oI").getBoolean(ug)));
        } catch (Throwable ignored) {
            return ug;
        }
    }

    /**
     * Called at the end of o.xh1.l10() so incoming notifications reliably auto-expand wide.
     * Priority promotion is handled NATIVELY by o.xh1.o0()/lII() (priority 4400) so we NEVER
     * mutate wt1's internal slot fields (which previously caused the island to vanish!).
     */
    public static void maybeAutoExpandNotification(final Object notifPlugin) {
        if (notifPlugin == null || isKeyguardLocked()) return;
        if (!isMasterEnabled() || !isPluginEnabled("plugin_notification_enabled")) return;
        if (sControlPanelOpen && sHideDuringSystemPanels) return;
        if (sPendingAutoExpand != null) {
            MAIN.removeCallbacks(sPendingAutoExpand);
        }
        Runnable r = new Runnable() {
            @Override
            public void run() {
                try {
                    if (isKeyguardLocked()) return;
                    if (sControlPanelOpen && sHideDuringSystemPanels) return;
                    Class<?> cls = notifPlugin.getClass();
                    Field fO1 = cls.getDeclaredField("o1");
                    Field fOl = cls.getDeclaredField("ol");
                    Field fOI = cls.getDeclaredField("oI");
                    Field fL0 = cls.getDeclaredField("l0");
                    fO1.setAccessible(true);
                    fOl.setAccessible(true);
                    fOI.setAccessible(true);
                    fL0.setAccessible(true);
                    if (!fO1.getBoolean(notifPlugin)) return;
                    if (fOl.getBoolean(notifPlugin) || fOI.getBoolean(notifPlugin)) return;
                    Object flow = fL0.get(notifPlugin);
                    if (flow == null) return;
                    Object val = flow.getClass().getMethod("getValue").invoke(flow);
                    if (val == null) return;

                    Class<?> superCls = cls.getSuperclass(); // o.l7
                    if (superCls == null) return;
                    Field fState = superCls.getDeclaredField("ll");
                    Field fUn1 = superCls.getDeclaredField("lI");
                    fState.setAccessible(true);
                    fUn1.setAccessible(true);
                    int curState = fState.getInt(notifPlugin);
                    if (curState == 4) return; // 4 = STATE_EXPANDED
                    Object un1 = fUn1.get(notifPlugin);
                    if (un1 == null) return;
                    Field fOo = un1.getClass().getDeclaredField("oo");
                    fOo.setAccessible(true);
                    Object wt1 = fOo.get(un1);
                    if (wt1 != null) {
                        Field fPri = wt1.getClass().getDeclaredField("II");
                        fPri.setAccessible(true);
                        if (fPri.get(wt1) == notifPlugin) {
                            Method mExpand = wt1.getClass().getDeclaredMethod("l0");
                            mExpand.setAccessible(true);
                            mExpand.invoke(wt1);
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
        };
        sPendingAutoExpand = r;
        MAIN.postDelayed(r, 120L);
    }

    private static volatile Method sResetStatusBarMethod;
    private static volatile boolean sStatusBarMethodLookedUp;

    private static void restoreStatusBarViews() {
        try {
            if (!sStatusBarMethodLookedUp) {
                sStatusBarMethodLookedUp = true;
                Class<?> cls = Class.forName("o.yk2", false, NativeDynamicXBridge.class.getClassLoader());
                sResetStatusBarMethod = cls.getDeclaredMethod("ol", RectF.class, boolean.class, boolean.class);
                sResetStatusBarMethod.setAccessible(true);
            }
            Method m = sResetStatusBarMethod;
            if (m != null) {
                m.invoke(null, null, Boolean.FALSE, Boolean.FALSE);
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
                    updateWindowBlurBehind(host, 0);
                } catch (Throwable ignored) {
                }
            }
            restoreStatusBarViews();
            return true;
        }
        long nowMs = SystemClock.uptimeMillis();
        if (nowMs - sLastExitSyncMs >= 300L) {
            sLastExitSyncMs = nowMs;
            syncActiveExitPackage();
        }
        if (sControlPanelOpen && sHideDuringSystemPanels && !isKeyguardLocked()) {
            if (host != null) {
                try {
                    if (host.getAlpha() != 0f) host.setAlpha(0f);
                    if (host.getVisibility() != View.INVISIBLE) host.setVisibility(View.INVISIBLE);
                    updateWindowBlurBehind(host, 0);
                } catch (Throwable ignored) {
                }
            }
            restoreStatusBarViews();
            return true;
        }
        if (host != null) {
            try {
                if (host.getVisibility() != View.VISIBLE) host.setVisibility(View.VISIBLE);
                if (host.getAlpha() == 0f) host.setAlpha(1f);
                View root = host.getRootView();
                if (root != null && root != host) {
                    if (root.getVisibility() != View.VISIBLE) root.setVisibility(View.VISIBLE);
                    if (root.getAlpha() == 0f) root.setAlpha(1f);
                }
            } catch (Throwable ignored) {
            }
        }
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
        refreshVisualPrefs();
        syncHeadsUpSuppression();
        sLastExitSyncMs = 0L;
        setPanelOpen(sControlPanelOpen);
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
        refreshVisualPrefs();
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
                            triggerIslandBounce(sMetaballStyle, sMetaballNormX);
                        }
                    });
            syncHeadsUpSuppression();

            IntentFilter bounceFilter = new IntentFilter("com.zest.DYNAMICX_ISLAND_BOUNCE");
            app.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context context, Intent intent) {
                    int style = intent != null ? intent.getIntExtra("style", 0) : 0;
                    float normX = intent != null ? intent.getFloatExtra("normX", 0.5f) : 0.5f;
                    triggerIslandBounce(style, normX);
                }
            }, bounceFilter, Context.RECEIVER_EXPORTED);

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

    // ==================== LIQUID ISLAND (100% CRYSTAL GLASS, ZERO BLACK, PIXEL-LOCKED) ====================

    private static View getXu0Child(View host) {
        if (host == null) return null;
        try {
            if (!sZu0IllChecked) {
                sZu0IllChecked = true;
                try {
                    Field f = host.getClass().getDeclaredField("Ill");
                    f.setAccessible(true);
                    sZu0IllField = f;
                } catch (Throwable ignored) {
                }
            }
            Field f = sZu0IllField;
            if (f != null && f.getDeclaringClass().isInstance(host)) {
                Object v = f.get(host);
                if (v instanceof View) return (View) v;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static Drawable getOrCreateBlurDrawable(View view) {
        if (view == null) return null;
        synchronized (sBlurDrawables) {
            Drawable existing = sBlurDrawables.get(view);
            if (existing != null) return existing;
        }
        try {
            if (!sBlurReflectChecked) {
                sBlurReflectChecked = true;
                sGetViewRootImpl = View.class.getMethod("getViewRootImpl");
            }
            if (sGetViewRootImpl == null) return null;
            Object vri = sGetViewRootImpl.invoke(view);
            if (vri == null) return null;
            if (sCreateBgBlurDrawable == null) {
                sCreateBgBlurDrawable = vri.getClass().getMethod("createBackgroundBlurDrawable");
            }
            Object raw = sCreateBgBlurDrawable.invoke(vri);
            if (!(raw instanceof Drawable)) return null;
            Drawable d = (Drawable) raw;
            if (sBbdSetBlurRadius == null) {
                Class<?> bc = d.getClass();
                sBbdSetBlurRadius = bc.getMethod("setBlurRadius", int.class);
                try {
                    sBbdSetCornerRadius = bc.getMethod("setCornerRadius", float.class);
                } catch (Throwable ignored) {
                }
                try {
                    sBbdSetColor = bc.getMethod("setColor", int.class);
                } catch (Throwable ignored) {
                }
            }
            if (sBbdSetColor != null) {
                sBbdSetColor.invoke(d, Integer.valueOf(0));
            }
            synchronized (sBlurDrawables) {
                sBlurDrawables.put(view, d);
            }
            return d;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void drawLiveBlurInside(
            View view, Canvas canvas, float l, float t, float r, float b, float corner, Path clipPath) {
        if (view == null || canvas == null || !sLiquidIsland || !sBlurEnabled || sBlurIntensity <= 0) {
            return;
        }
        if (!canvas.isHardwareAccelerated()) return;
        if (r - l < 4f || b - t < 4f) return;
        try {
            Drawable blur = getOrCreateBlurDrawable(view);
            if (blur == null || sBbdSetBlurRadius == null) return;
            // Scale smoothly from 10px..115px directly with user's blur_intensity slider (1..100%)
            int blurPx = Math.max(10, Math.round((sBlurIntensity / 100f) * 115f));
            synchronized (sBlurRadii) {
                Integer prevR = sBlurRadii.get(blur);
                if (prevR == null || prevR.intValue() != blurPx) {
                    sBlurRadii.put(blur, Integer.valueOf(blurPx));
                    sBbdSetBlurRadius.invoke(blur, Integer.valueOf(blurPx));
                }
                if (sBbdSetCornerRadius != null) {
                    Float prevC = sBlurCorners.get(blur);
                    if (prevC == null || Math.abs(prevC.floatValue() - corner) > 1f) {
                        sBlurCorners.put(blur, Float.valueOf(corner));
                        sBbdSetCornerRadius.invoke(blur, Float.valueOf(corner));
                    }
                }
            }
            blur.setAlpha(255);
            blur.setBounds(Math.round(l), Math.round(t), Math.round(r), Math.round(b));
            if (clipPath != null) {
                int save = canvas.save();
                canvas.clipPath(clipPath);
                blur.draw(canvas);
                canvas.restoreToCount(save);
            } else {
                TMP_RECT_PATH.reset();
                TMP_DRAW_BOUNDS.set(l, t, r, b);
                TMP_RECT_PATH.addRoundRect(TMP_DRAW_BOUNDS, corner, corner, Path.Direction.CW);
                int save = canvas.save();
                canvas.clipPath(TMP_RECT_PATH);
                blur.draw(canvas);
                canvas.restoreToCount(save);
            }
        } catch (Throwable ignored) {
        }
    }

    public static boolean isLiquidIslandEnabled() {
        return sLiquidIsland;
    }

    /**
     * Reads DynamicX's real primary plugin state (o.yk2.l1.oo.II.ll == 4 => STATE_EXPANDED)
     * so compact pills AND compact Notch mode ALWAYS stay 100% solid black (#000000),
     * while EVERY genuinely expanded card (Music, Notification, Clock, Recording) gets
     * pure crystal Liquid Glass!
     */
    private static Boolean queryPrimaryExpandedState() {
        try {
            if (!sWt1ReflectChecked) {
                sWt1ReflectChecked = true;
                ClassLoader cl = NativeDynamicXBridge.class.getClassLoader();
                Class<?> yk2 = Class.forName("o.yk2", false, cl);
                Field fL1 = yk2.getDeclaredField("l1");
                fL1.setAccessible(true);
                sYk2L1Field = fL1;
                Class<?> un1 = Class.forName("o.un1", false, cl);
                Field fOo = un1.getDeclaredField("oo");
                fOo.setAccessible(true);
                sUn1OoField = fOo;
                Class<?> wt1 = Class.forName("o.wt1", false, cl);
                Field fIi = wt1.getDeclaredField("II");
                fIi.setAccessible(true);
                sWt1IiField = fIi;
                Class<?> l7 = Class.forName("o.l7", false, cl);
                Field fLl = l7.getDeclaredField("ll");
                fLl.setAccessible(true);
                sL7LlField = fLl;
            }
            if (sYk2L1Field == null || sUn1OoField == null || sWt1IiField == null || sL7LlField == null) {
                return null;
            }
            Object un1 = sYk2L1Field.get(null);
            if (un1 == null) return null;
            Object wt1 = sUn1OoField.get(un1);
            if (wt1 == null) return null;
            Object pri = sWt1IiField.get(wt1);
            if (pri == null) return Boolean.FALSE;
            int st = sL7LlField.getInt(pri);
            return Boolean.valueOf(st == 4);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean isExpandedGlass(View view, float w, float h) {
        if (!sLiquidIsland) return false;
        float d = view != null ? view.getResources().getDisplayMetrics().density : 3f;
        // Require expanded geometry even during spring transition so compact/notch NEVER flash liquid
        float minH = sNotchMode ? (74f * d) : (56f * d);
        Boolean realExpanded = queryPrimaryExpandedState();
        if (realExpanded != null) {
            return realExpanded.booleanValue() && w > 180f * d && h > (sNotchMode ? 64f * d : 50f * d);
        }
        return w > 230f * d && h > minH;
    }

    private static void applyCrystalFillPaint(Paint paint, float top, float bot, int origAlpha) {
        if (paint == null) return;
        if (origAlpha <= 0) {
            paint.setShader(null);
            paint.setColor(0x00000000);
            paint.setAlpha(0);
            return;
        }
        float fade = origAlpha / 255f;
        // Pure neutral dark frosted crystal glass matching reference screenshot (ZERO yellow, ZERO milky white)
        int topA = Math.max(1, Math.min(255, Math.round(58f * fade)));
        int midA = Math.max(1, Math.min(255, Math.round(72f * fade)));
        int botA = Math.max(1, Math.min(255, Math.round(86f * fade)));
        float safeBot = Math.max(top + 2f, bot);
        if (sCachedFillShader == null
                || Math.abs(top - sCachedFillTop) > 1.5f
                || Math.abs(safeBot - sCachedFillBot) > 1.5f
                || origAlpha != sCachedFillAlpha
                || sBlurIntensity != sCachedFillBlur
                || sBlurEnabled != sCachedFillBlurEn) {
            sCachedFillTop = top;
            sCachedFillBot = safeBot;
            sCachedFillAlpha = origAlpha;
            sCachedFillBlur = sBlurIntensity;
            sCachedFillBlurEn = sBlurEnabled;
            int cTop = (topA << 24) | 0x00141820;
            int cMid = (midA << 24) | 0x000E1218;
            int cBot = (botA << 24) | 0x000A0D12;
            sCachedFillShader = new LinearGradient(
                    0f, top, 0f, safeBot,
                    new int[]{cTop, cMid, cBot},
                    new float[]{0f, 0.50f, 1f},
                    Shader.TileMode.CLAMP);
        }
        paint.setColor(0xFFFFFFFF);
        paint.setShader(sCachedFillShader);
        paint.setAlpha(255);
    }

    /** Backwards-compatible paint preparer for legacy hook sites (compact stays black!). */
    public static void preparePillFillPaint(View host, Paint paint) {
        if (host == null || paint == null) return;
        int origAlpha = paint.getAlpha();
        if (!isExpandedGlass(host, host.getWidth(), host.getHeight())) {
            paint.setShader(null);
            paint.setColor((origAlpha << 24));
            return;
        }
        float top = 0f;
        float bot = Math.max(64f, host.getHeight());
        applyCrystalFillPaint(paint, top, bot, origAlpha);
    }

    public static void preparePillPaint(View host, Paint paint, Path pillPath) {
        if (pillPath != null && !pillPath.isEmpty()) {
            pillPath.computeBounds(TMP_PILL_BOUNDS, true);
        }
        preparePillFillPaint(host, paint);
    }

    /**
     * Suppresses opaque black scrim/fade rects inside xu0 & q91 when Liquid Island is ON
     * so content transitions & expanded media stay 100% pure crystal glass.
     */
    public static void prepareScrimPaint(Paint paint) {
        if (paint == null) return;
        if (sLiquidIsland) {
            paint.setShader(null);
            paint.setColor(0x00000000);
            paint.setAlpha(0);
        } else {
            int a = paint.getAlpha();
            paint.setShader(null);
            paint.setColor((a << 24));
        }
    }

    public static int getSnapshotEraseColor() {
        return sLiquidIsland ? 0x00000000 : 0xFF000000;
    }

    /** Replaces Canvas.drawPath(path, paint) for ALL island pill fills: BLACK when compact, PURE GLASS when expanded! */
    public static void drawGlassBackgroundPath(View view, Canvas canvas, Path path, Paint paint) {
        if (canvas == null || path == null || paint == null) return;
        int origAlpha = paint.getAlpha();
        if (origAlpha <= 0 || path.isEmpty()) return;
        path.computeBounds(TMP_DRAW_BOUNDS, true);
        float w = TMP_DRAW_BOUNDS.width();
        float h = TMP_DRAW_BOUNDS.height();
        if (!isExpandedGlass(view, w, h)) {
            paint.setShader(null);
            paint.setColor((origAlpha << 24));
            canvas.drawPath(path, paint);
            return;
        }
        float d = view != null ? view.getResources().getDisplayMetrics().density : 3f;
        float corner = Math.min(36f * d, Math.min(w, h) * 0.5f);
        drawLiveBlurInside(view, canvas,
                TMP_DRAW_BOUNDS.left, TMP_DRAW_BOUNDS.top,
                TMP_DRAW_BOUNDS.right, TMP_DRAW_BOUNDS.bottom, corner, path);
        applyCrystalFillPaint(paint, TMP_DRAW_BOUNDS.top, TMP_DRAW_BOUNDS.bottom, origAlpha);
        canvas.drawPath(path, paint);
        paint.setAlpha(origAlpha);
    }

    /** Replaces Canvas.drawRoundRect(l, t, r, b, rx, ry, paint): BLACK when compact, PURE GLASS when expanded! */
    public static void drawGlassBackgroundRect(
            View view, Canvas canvas, float l, float t, float r, float b, float rx, float ry, Paint paint) {
        if (canvas == null || paint == null) return;
        int origAlpha = paint.getAlpha();
        if (origAlpha <= 0) return;
        if (!isExpandedGlass(view, r - l, b - t)) {
            paint.setShader(null);
            paint.setColor((origAlpha << 24));
            canvas.drawRoundRect(l, t, r, b, rx, ry, paint);
            return;
        }
        float corner = Math.max(rx, ry);
        drawLiveBlurInside(view, canvas, l, t, r, b, corner, null);
        applyCrystalFillPaint(paint, t, b, origAlpha);
        canvas.drawRoundRect(l, t, r, b, rx, ry, paint);
        paint.setAlpha(origAlpha);
    }

    /** Replaces Canvas.drawRoundRect(rectF, rx, ry, paint) for pill fills (zu0, lr1). */
    public static void drawGlassBackgroundRectF(
            View view, Canvas canvas, RectF rect, float rx, float ry, Paint paint) {
        if (rect == null) return;
        drawGlassBackgroundRect(view, canvas, rect.left, rect.top, rect.right, rect.bottom, rx, ry, paint);
    }

    /** 5-arg convenience overload (rx == ry) for zero-clobber smali invoke-static. */
    public static void drawGlassBackgroundRectF(
            View view, Canvas canvas, RectF rect, float r, Paint paint) {
        if (rect == null) return;
        drawGlassBackgroundRect(view, canvas, rect.left, rect.top, rect.right, rect.bottom, r, r, paint);
    }

    /** Replaces Canvas.drawCircle(cx, cy, r, paint) for circular detached pills (always solid black when compact!). */
    public static void drawGlassBackgroundCircle(
            View view, Canvas canvas, float cx, float cy, float radius, Paint paint) {
        if (canvas == null || paint == null) return;
        int origAlpha = paint.getAlpha();
        // Detached secondary circular pill is ALWAYS compact -> keep pure solid black matching the pill!
        paint.setShader(null);
        paint.setColor((origAlpha << 24));
        canvas.drawCircle(cx, cy, radius, paint);
    }

    /** Replaces Canvas.drawColor(0xFF000000) inside xu0.draw(:goto_a): BLACK when compact, GLASS when expanded! */
    public static void drawGlassFillColor(View view, Canvas canvas, Path clipPath) {
        if (canvas == null) return;
        float l = 0f, t = 0f;
        float r = view != null ? view.getWidth() : canvas.getWidth();
        float b = view != null ? view.getHeight() : canvas.getHeight();
        if (clipPath != null && !clipPath.isEmpty()) {
            clipPath.computeBounds(TMP_DRAW_BOUNDS, true);
            l = TMP_DRAW_BOUNDS.left;
            t = TMP_DRAW_BOUNDS.top;
            r = TMP_DRAW_BOUNDS.right;
            b = TMP_DRAW_BOUNDS.bottom;
        }
        float w = r - l;
        float h = b - t;
        if (!isExpandedGlass(view, w, h)) {
            canvas.drawColor(0xFF000000);
            return;
        }
        float d = view != null ? view.getResources().getDisplayMetrics().density : 3f;
        float corner = Math.min(36f * d, Math.min(w, h) * 0.5f);
        drawLiveBlurInside(view, canvas, l, t, r, b, corner, clipPath);
        applyCrystalFillPaint(LIQUID_FILL_PAINT, t, b, 255);
        canvas.drawRect(l, t, r, b, LIQUID_FILL_PAINT);
    }

    private static void drawSecondaryGlassRim(View view, Canvas canvas, Path path, RectF bounds, int alpha) {
        if (bounds.width() < 6f || bounds.height() < 6f) return;
        float d = view.getResources().getDisplayMetrics().density;
        LIQUID_RIM_PAINT.setShader(new LinearGradient(
                bounds.left, bounds.top, bounds.right, bounds.bottom,
                new int[]{0xB8FFFFFF, 0x3CFFFFFF, 0x30FFFFFF, 0x88FFFFFF},
                new float[]{0f, 0.35f, 0.70f, 1f},
                Shader.TileMode.CLAMP));
        LIQUID_RIM_PAINT.setAlpha(alpha);
        LIQUID_RIM_PAINT.setStrokeWidth(1.25f * d);
        canvas.drawPath(path, LIQUID_RIM_PAINT);
    }

    /**
     * Called inside o.xu0.lo(...) so the crisp glass rim is ONLY drawn when EXPANDED
     * (compact mode stays pure solid black!) and pixel-locked to xu0's exact local pillPath.
     */
    public static void drawLiquidGlassSheenAndRim(View view, Canvas canvas, Path pillPath) {
        if (!sLiquidIsland || view == null || canvas == null || pillPath == null || pillPath.isEmpty()) {
            return;
        }
        float d = view.getResources().getDisplayMetrics().density;
        pillPath.computeBounds(TMP_PILL_BOUNDS, true);
        if (!isExpandedGlass(view, TMP_PILL_BOUNDS.width(), TMP_PILL_BOUNDS.height())) return;

        float left = TMP_PILL_BOUNDS.left;
        float right = TMP_PILL_BOUNDS.right;
        float top = TMP_PILL_BOUNDS.top;
        float bot = TMP_PILL_BOUNDS.bottom;
        float h = Math.max(1f, bot - top);
        if (Math.abs(h - sCachedSheenH) > 1f
                || Math.abs(top - sCachedSheenTop) > 1f
                || Math.abs(left - sCachedSheenLeft) > 1f
                || Math.abs(right - sCachedSheenRight) > 1f) {
            sCachedSheenH = h;
            sCachedSheenTop = top;
            sCachedSheenLeft = left;
            sCachedSheenRight = right;
            LIQUID_RIM_PAINT.setShader(new LinearGradient(
                    left, top, right, bot,
                    new int[]{0x72FFFFFF, 0x22FFFFFF, 0x1EFFFFFF, 0x52FFFFFF},
                    new float[]{0f, 0.35f, 0.70f, 1f},
                    Shader.TileMode.CLAMP));
        }
        LIQUID_RIM_PAINT.setAlpha(255);
        LIQUID_RIM_PAINT.setStrokeWidth(1.05f * d);
        canvas.drawPath(pillPath, LIQUID_RIM_PAINT);
    }

    private static void updateWindowBlurBehind(View host, int radiusPx) {
        if (radiusPx == sLastWinBlurRadius) return;
        sLastWinBlurRadius = radiusPx;
        try {
            View root = host.getRootView();
            if (root == null) return;
            ViewGroup.LayoutParams rawLp = root.getLayoutParams();
            if (!(rawLp instanceof WindowManager.LayoutParams)) return;
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) rawLp;
            WindowManager wm = (WindowManager) host.getContext().getSystemService(Context.WINDOW_SERVICE);
            if (wm == null) return;
            if (radiusPx > 0) {
                lp.flags |= WindowManager.LayoutParams.FLAG_BLUR_BEHIND;
                lp.setBlurBehindRadius(radiusPx);
            } else {
                lp.flags &= ~WindowManager.LayoutParams.FLAG_BLUR_BEHIND;
                lp.setBlurBehindRadius(0);
            }
            wm.updateViewLayout(root, lp);
        } catch (Throwable ignored) {
        }
    }

    /**
     * Called at the end of o.zu0.dispatchDraw(Canvas):
     * 1. Syncs window blur-behind for expanded islands (using blur_enabled + blur_intensity).
     * 2. Draws Metaball liquid droplet fusion properly translated to xu0's real screen offset!
     */
    public static void drawActiveIndicator(View host, Canvas canvas, Path pillPath) {
        if (host != null) {
            sIslandHostRef = new WeakReference<>(host);
        }
        if (host == null || canvas == null) return;

        int hostW = host.getWidth();
        int hostH = host.getHeight();
        if (hostW != sLastHostW || hostH != sLastHostH) {
            sLastHostW = hostW;
            sLastHostH = hostH;
            sCachedSheenH = -1f;
            sCachedFillShader = null;
            updateWindowBlurBehind(host, 0);
            return;
        }

        float d = host.getResources().getDisplayMetrics().density;
        View xu0 = getXu0Child(host);
        float pillW = 0f;
        float pillH = 0f;
        float offX = 0f;
        float offY = 0f;
        if (xu0 != null && xu0.getWidth() > 0 && xu0.getHeight() > 0) {
            pillW = xu0.getWidth();
            pillH = xu0.getHeight();
            offX = xu0.getLeft() + xu0.getTranslationX();
            offY = xu0.getTop() + xu0.getTranslationY();
        } else if (pillPath != null && !pillPath.isEmpty()) {
            pillPath.computeBounds(TMP_PILL_BOUNDS, true);
            pillW = TMP_PILL_BOUNDS.width();
            pillH = TMP_PILL_BOUNDS.height();
        }

        boolean visible = pillW > 12f * d && pillH > 10f * d;
        boolean expanded = isExpandedGlass(host, pillW, pillH);
        int wantWinRadius = (visible && expanded && sBlurEnabled && sBlurIntensity > 0)
                ? Math.max(6, Math.round((sBlurIntensity / 100f) * 90f))
                : 0;
        updateWindowBlurBehind(host, wantWinRadius);

        // Draw Metaball liquid fusion droplet/neck aligned to xu0's exact position
        float mp = sMetaballProgress;
        if (visible && !expanded && mp > 0.005f && mp < 0.995f) {
            if (xu0 != null && xu0.getWidth() > 0) {
                TMP_PILL_BOUNDS.set(offX, offY, offX + pillW, offY + pillH);
            } else if (pillPath != null && !pillPath.isEmpty()) {
                pillPath.computeBounds(TMP_PILL_BOUNDS, true);
            } else {
                return;
            }
            drawMetaballFusion(canvas, TMP_PILL_BOUNDS, d, mp, sMetaballStyle, sMetaballNormX);
        }
    }

    private static void drawMetaballFusion(
            Canvas canvas, RectF pill, float d, float p, int style, float normX) {
        // Sleek, matching-color (solid black!) elastic liquid absorption neck when the floating app card merges into the pill
        float wave = (float) Math.sin(p * Math.PI);
        float intensity = wave * wave * wave;
        if (intensity <= 0.015f) return;

        float maxDrop = (style == 2) ? (13f * d) : ((style == 1) ? (9f * d) : (11f * d));
        float dropY = maxDrop * intensity;
        float dropR = ((style == 2) ? (7.5f * d) : (6.5f * d)) * (0.35f + 0.65f * wave);

        float pillCx = pill.centerX();
        float maxShift = Math.max(0f, pill.width() * 0.22f);
        float originBias = (normX - 0.5f) * 2f;
        float dropCx = pillCx + originBias * maxShift * (1f - p * 0.7f);
        float baseY = pill.bottom - 2.5f * d;
        float dropCy = baseY + dropY;

        float neckHalfW = Math.min(pill.width() * 0.24f, dropR * 2.1f);

        METABALL_PATH.reset();
        METABALL_PATH.moveTo(dropCx - neckHalfW, baseY);
        METABALL_PATH.cubicTo(
                dropCx - neckHalfW * 0.50f, baseY + dropY * 0.12f,
                dropCx - dropR * 1.05f, dropCy - dropR * 0.70f,
                dropCx - dropR, dropCy);
        METABALL_PATH.cubicTo(
                dropCx - dropR, dropCy + dropR * 0.75f,
                dropCx + dropR, dropCy + dropR * 0.75f,
                dropCx + dropR, dropCy);
        METABALL_PATH.cubicTo(
                dropCx + dropR * 1.05f, dropCy - dropR * 0.70f,
                dropCx + neckHalfW * 0.50f, baseY + dropY * 0.12f,
                dropCx + neckHalfW, baseY);
        METABALL_PATH.close();

        // Compact pill is ALWAYS solid black -> absorption neck MUST match pure solid black!
        METABALL_PAINT.setColor(0xFF000000);
        canvas.drawPath(METABALL_PATH, METABALL_PAINT);
    }

    private static void maybeTriggerNotificationIndicator(Object sbnObj) {
        if (!(sbnObj instanceof StatusBarNotification)) return;
        try {
            StatusBarNotification sbn = (StatusBarNotification) sbnObj;
            Notification n = sbn.getNotification();
            if (n == null) return;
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
            if (!isPluginEnabled("plugin_notification_enabled")) {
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
            pushForegroundPackage(null);
        }
        XposedBridge.dispatchBefore(key, thisObj);
        XposedBridge.dispatchAfterVoid(key, thisObj);
    }

    public static void onAfter1(String key, Object thisObj, Object a0) {
        if (key != null && key.endsWith("#onTaskMovedToFront")) {
            syncActiveExitPackage(true);
            pushForegroundPackage(a0);
        }
        XposedBridge.dispatchBefore(key, thisObj, a0);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0);
    }

    public static void onAfter2(String key, Object thisObj, Object a0, Object a1) {
        if (key != null && key.endsWith("#onNotificationPosted")) {
            maybeTriggerNotificationIndicator(a0);
            syncActiveExitPackage(true);
            if (a0 instanceof StatusBarNotification) {
                String pkg = ((StatusBarNotification) a0).getPackageName();
                if (pkg != null && pkg.toLowerCase(Locale.ROOT).contains("clock")) {
                    sClockDismissedUntilMs = 0L;
                    MAIN.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            triggerClockRefresh();
                        }
                    }, 100L);
                    MAIN.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            triggerClockRefresh();
                        }
                    }, 380L);
                }
            }
        } else if (key != null && key.endsWith("#onNotificationRemoved") && a0 instanceof StatusBarNotification) {
            try {
                StatusBarNotification sbn = (StatusBarNotification) a0;
                String pkg = sbn.getPackageName();
                if (pkg != null) {
                    sOngoingActivePkgs.remove(pkg);
                    syncActiveExitPackage(true);
                }
                onClockNotificationRemoved(sbn);
            } catch (Throwable ignored) {
            }
        }
        XposedBridge.dispatchBefore(key, thisObj, a0, a1);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1);
    }

    public static void onAfter3(String key, Object thisObj, Object a0, Object a1, Object a2) {
        if (key != null && key.endsWith("#onNotificationRemoved") && a0 instanceof StatusBarNotification) {
            try {
                StatusBarNotification sbn = (StatusBarNotification) a0;
                String pkg = sbn.getPackageName();
                if (pkg != null) {
                    sOngoingActivePkgs.remove(pkg);
                    syncActiveExitPackage(true);
                }
                onClockNotificationRemoved(sbn);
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
            List<MediaController> list = msm.getActiveSessions(null);
            if (list == null || list.isEmpty()) return;
            MediaController ctrl = list.get(0);
            if (ctrl == null) return;
            PlaybackState st = ctrl.getPlaybackState();
            if (st != null && st.getCustomActions() != null) {
                for (PlaybackState.CustomAction ca : st.getCustomActions()) {
                    String a = (ca.getAction() != null ? ca.getAction() : "")
                            + " "
                            + (ca.getName() != null ? ca.getName() : "");
                    String low = a.toLowerCase(Locale.ROOT);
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

    private static volatile long sLastBounceExecMs = 0L;

    public static void triggerIslandBounce() {
        triggerIslandBounce(sMetaballStyle, sMetaballNormX);
    }

    public static void triggerIslandBounce(final int style, final float normX) {
        long now = SystemClock.uptimeMillis();
        if (now - sLastBounceExecMs < 180L) return;
        sLastBounceExecMs = now;
        sMetaballStyle = style;
        sMetaballNormX = normX;
        WeakReference<View> ref = sIslandHostRef;
        final View host = ref != null ? ref.get() : null;
        if (host == null) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    float d = host.getResources().getDisplayMetrics().density;
                    if (sMetaballAnim != null) {
                        sMetaballAnim.cancel();
                    }
                    long metaDur = (style == 2) ? 300L : ((style == 1) ? 400L : 340L);
                    ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
                    va.setDuration(metaDur);
                    va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                        @Override
                        public void onAnimationUpdate(ValueAnimator animation) {
                            sMetaballProgress = ((Float) animation.getAnimatedValue()).floatValue();
                            host.invalidate();
                        }
                    });
                    sMetaballAnim = va;
                    va.start();

                    host.animate().cancel();
                    if (host.getWidth() > 0) host.setPivotX(host.getWidth() * 0.5f);
                    host.setPivotY(0f);

                    final float sx, sy, ty, inDur, outDur, overshoot;
                    if (style == 1) {
                        sx = 1.10f; sy = 1.18f; ty = 2.0f * d;
                        inDur = 140f; outDur = 300f; overshoot = 1.8f;
                    } else if (style == 2) {
                        sx = 1.20f; sy = 1.30f; ty = 3.5f * d;
                        inDur = 90f; outDur = 230f; overshoot = 2.8f;
                    } else {
                        sx = 1.15f; sy = 1.25f; ty = 3.0f * d;
                        inDur = 110f; outDur = 260f; overshoot = 2.4f;
                    }

                    host.animate()
                            .scaleX(sx)
                            .scaleY(sy)
                            .translationY(ty)
                            .setDuration((long) inDur)
                            .setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f))
                            .withEndAction(new Runnable() {
                                @Override
                                public void run() {
                                    host.animate()
                                            .scaleX(1f)
                                            .scaleY(1f)
                                            .translationY(0f)
                                            .setDuration((long) outDur)
                                            .setInterpolator(new android.view.animation.OvershootInterpolator(overshoot))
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
        return false;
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
