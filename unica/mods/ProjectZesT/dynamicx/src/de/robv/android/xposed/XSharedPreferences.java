package de.robv.android.xposed;

import android.content.Context;
import android.provider.Settings;
import io.dynamicmotion.zoryx.xposed.NativeDynamicXBridge;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

public class XSharedPreferences {
    public static final String SECURE_KEY = "unica_dynamicx_prefs";
    private static final String[] NON_LOCK_PLUGINS = {
        "plugin_media_enabled",
        "plugin_notification_enabled",
        "plugin_call_enabled",
        "plugin_clock_enabled",
        "plugin_battery_enabled",
        "plugin_bluetooth_enabled",
        "plugin_flashlight_enabled",
        "plugin_hotspot_enabled",
        "plugin_dnd_enabled",
        "plugin_screen_record_enabled",
        "plugin_download_enabled",
        "plugin_navigation_enabled",
        "plugin_transit_enabled",
        "plugin_uber_enabled",
        "plugin_sports_enabled",
        "plugin_custom_enabled",
    };
    private volatile Map<String, Object> cached = buildDefaults();
    private volatile String lastRaw = null;
    private volatile boolean lastLocked = false;
    private volatile String lastAuth = null;

    public XSharedPreferences(String packageName, String prefFileName) {
        reload();
    }

    private static Map<String, Object> buildDefaults() {
        Map<String, Object> m = new HashMap<>();
        // Plugins enabled by default (including Notification Island, with safe non-conflicting mode)
        for (String key : NON_LOCK_PLUGINS) {
            m.put(key, Boolean.TRUE);
        }

        // Geometry defaults (X/Y/margin = 0)
        m.put("island_x", Integer.valueOf(0));
        m.put("island_y", Integer.valueOf(0));
        m.put("island_width", Integer.valueOf(90));
        m.put("island_height", Integer.valueOf(32));
        m.put("island_compact_width", Integer.valueOf(126));
        m.put("island_compact_height", Integer.valueOf(36));
        m.put("island_expanded_margin", Integer.valueOf(0));

        // Visuals: Liquid Island + background blur defaults
        m.put("liquid_island_enabled", Boolean.FALSE);
        m.put("blur_enabled", Boolean.TRUE);
        m.put("blur_intensity", Float.valueOf(1.5f));
        m.put("close_anim_style", "fluid");

        // Restore previous wide auto-expanding notification defaults
        m.put("notification_display_mode", "island");
        m.put("notification_collapse_long", Boolean.FALSE);
        m.put("notification_dock_auto_expand", Boolean.TRUE);
        m.put("notification_dock_auto_expand_duration_sec", Integer.valueOf(4));
        m.put("notification_duration_sec", Integer.valueOf(4));
        m.put("auto_expand_plugins", "notification_plugin,call_plugin,battery_plugin,bluetooth_plugin,dnd_plugin,hotspot_plugin");
        m.put("auto_expand_duration_sec", Integer.valueOf(4));

        // Lock Screen defaults
        m.put("plugin_lock_screen_enabled", Boolean.TRUE);
        m.put("lock_screen_compact_width", Integer.valueOf(126));
        m.put("lock_auth_mode", NativeDynamicXBridge.getDetectedAuthMode());

        // Media Style defaults
        m.put("media_background_style", "classic");
        m.put("media_gradient_enabled", Boolean.TRUE);
        m.put("media_glow_enabled", Boolean.TRUE);
        m.put("media_auto_close_enabled", Boolean.FALSE);
        m.put("media_auto_close_sec", Integer.valueOf(15));

        // Display defaults
        m.put("show_as_notch", Boolean.FALSE);
        m.put("hide_in_landscape", Boolean.FALSE);
        m.put("keep_position_in_landscape", Boolean.TRUE);
        m.put("hide_when_idle", Boolean.TRUE);
        m.put("bubble_ios_behavior", Boolean.TRUE);
        m.put("smart_ios_behavior", Boolean.TRUE);
        m.put("iphone_18_behavior", Boolean.TRUE);
        m.put("triple_island_enabled", Boolean.TRUE);

        // Interaction defaults
        m.put("expand_mode", "one_tap");
        m.put("bubble_direct_expand", Boolean.TRUE);
        m.put("open_app_mode", "tap");
        m.put("open_app_in_compact", Boolean.FALSE);
        m.put("suppress_when_app_open", Boolean.TRUE);
        m.put("hide_during_system_panels", Boolean.TRUE);
        return m;
    }

    public void reload() {
        String raw = null;
        Context ctx = NativeDynamicXBridge.getAppContext();
        if (ctx != null) {
            try {
                raw = Settings.Secure.getString(ctx.getContentResolver(), SECURE_KEY);
            } catch (Throwable ignored) {
            }
        }
        boolean locked = NativeDynamicXBridge.isKeyguardLocked();
        String detected = NativeDynamicXBridge.getDetectedAuthMode();
        if (cached != null
                && locked == lastLocked
                && (raw == null ? lastRaw == null : raw.equals(lastRaw))
                && (detected == null ? lastAuth == null : detected.equals(lastAuth))) {
            return;
        }
        Map<String, Object> map = buildDefaults();
        if (raw != null && !raw.isEmpty()) {
            try {
                JSONObject obj = new JSONObject(raw);
                Iterator<String> it = obj.keys();
                while (it.hasNext()) {
                    String k = it.next();
                    Object v = obj.opt(k);
                    if (v != null && v != JSONObject.NULL) {
                        if (v instanceof Double) {
                            map.put(k, Float.valueOf(((Double) v).floatValue()));
                        } else {
                            map.put(k, v);
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
        }

        // When Liquid Island is ON, disable colored album gradient & bottom glow so expanded Media is 100% pure crystal glass
        if (Boolean.TRUE.equals(map.get("liquid_island_enabled"))) {
            map.put("media_gradient_enabled", Boolean.FALSE);
            map.put("media_glow_enabled", Boolean.FALSE);
            map.put("media_background_style", "classic");
        }

        // Convert Settings blur_intensity (0..100 int) to DynamicX expected float (0.0f..3.0f)
        Object rawBlurInt = map.get("blur_intensity");
        if (rawBlurInt instanceof Number) {
            float fv = ((Number) rawBlurInt).floatValue();
            if (fv > 3.0f) {
                fv = Math.max(0f, Math.min(3.0f, (fv / 100.0f) * 3.0f));
            }
            map.put("blur_intensity", Float.valueOf(fv));
        }

        // Propagate compact width/height to media if unset
        Object cw = map.get("island_compact_width");
        if (cw instanceof Integer && !map.containsKey("media_compact_width")) {
            map.put("media_compact_width", cw);
        }
        Object ch = map.get("island_compact_height");
        if (ch instanceof Integer && !map.containsKey("media_compact_height")) {
            map.put("media_compact_height", ch);
        }

        // Apply internal camera-cutout vertical offset (-60) while Settings shows 0 dp.
        // When Mode Notch (show_as_notch) is ON, pull the overlay flush to the top bezel (lo1 = 0)
        // and keep the notch visible even when idle so the notch mode works immediately.
        boolean notchMode = Boolean.TRUE.equals(map.get("show_as_notch"));
        Object rawY = map.get("island_y");
        int userY = (rawY instanceof Number) ? ((Number) rawY).intValue() : 0;
        if (notchMode) {
            map.put("island_y", Integer.valueOf(userY - 90));
            map.put("hide_when_idle", Boolean.FALSE);
        } else {
            map.put("island_y", Integer.valueOf(userY - 60));
        }

        // Keep notifications auto-expanding wide inside Dynamic Island unless explicitly disabled
        boolean notifEnabled = !Boolean.FALSE.equals(map.get("plugin_notification_enabled"));
        if (!notifEnabled) {
            map.put("plugin_notification_enabled", Boolean.FALSE);
            map.put("notification_display_mode", "disabled");
        } else {
            map.put("plugin_notification_enabled", Boolean.TRUE);
            map.put("notification_display_mode", "island");
            map.put("notification_collapse_long", Boolean.FALSE);
            map.put("bubble_direct_expand", Boolean.TRUE);
            map.put("notification_dock_auto_expand", Boolean.TRUE);
            Object rawAuto = map.get("auto_expand_plugins");
            String curAuto = (rawAuto == null) ? "" : String.valueOf(rawAuto);
            if (!curAuto.contains("notification_plugin")) {
                curAuto = curAuto.isEmpty() ? "notification_plugin" : curAuto + ",notification_plugin";
            }
            if (!curAuto.contains("call_plugin")) {
                curAuto = curAuto.isEmpty() ? "call_plugin" : curAuto + ",call_plugin";
            }
            map.put("auto_expand_plugins", curAuto);
            if (!map.containsKey("auto_expand_duration_sec")) {
                map.put("auto_expand_duration_sec", Integer.valueOf(4));
            }
            if (!map.containsKey("notification_duration_sec")) {
                map.put("notification_duration_sec", Integer.valueOf(4));
            }
        }

        // Reflect live biometric detection (fingerprint vs face_id_compact) when mode is auto or unset
        Object curAuth = map.get("lock_auth_mode");
        if (curAuth == null || "auto".equals(curAuth)) {
            if (detected != null) {
                map.put("lock_auth_mode", detected);
            }
        }

        // When Dynamic Island master switch is OFF, disable ALL plugins
        if (!NativeDynamicXBridge.isMasterEnabled()) {
            for (String key : NON_LOCK_PLUGINS) {
                map.put(key, Boolean.FALSE);
            }
            map.put("plugin_lock_screen_enabled", Boolean.FALSE);
            map.put("plugin_ringer_enabled", Boolean.FALSE);
            map.put("plugin_silent_enabled", Boolean.FALSE);
            map.put("plugin_volume_enabled", Boolean.FALSE);
        } else if (locked) {
            // On lock screen, show ONLY Fingerprint/Face ID island + incoming/ongoing calls
            for (String key : NON_LOCK_PLUGINS) {
                if ("plugin_call_enabled".equals(key)) continue;
                map.put(key, Boolean.FALSE);
            }
        }
        lastRaw = raw;
        lastLocked = locked;
        lastAuth = detected;
        cached = map;
    }

    public Map<String, ?> getAll() {
        return cached;
    }
}
