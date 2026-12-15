package io.dynamicmotion.zoryx.launcher;

import android.content.Context;
import android.graphics.Point;
import android.graphics.RectF;
import android.provider.Settings;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Lightweight, iOneUi-compatible launcher hook for TouchWizHome_2017.
 * When closing an app that has an active live activity in Dynamic Island (e.g. Music),
 * steers PlayerImpl's finalEndRect to the center-top Dynamic Island pill.
 */
public final class DynamicXCloseHook {
    private static volatile long sLastCheckMs = 0L;
    private static volatile boolean sMasterEnabled = true;
    private static volatile String sActivePkg = "";

    private DynamicXCloseHook() {}

    public static void onMakeUpdateInfo(Object player, Object updateInfo) {
        if (player == null || updateInfo == null) return;
        try {
            Context ctx = getContext(player);
            if (ctx == null) return;
            refreshStateIfNeeded(ctx);
            if (!sMasterEnabled || sActivePkg == null || sActivePkg.isEmpty()) return;

            Object inputData = getField(player, "inputData");
            if (inputData == null) return;
            if (getBoolField(inputData, "isForward", true)) return;
            if (getBoolField(inputData, "isRecents", false)) return;
            if (getBoolField(inputData, "isMultiTargets", false)) return;

            // Check if closing target belongs to the active Dynamic Island package
            if (!matchesActivePackage(inputData, sActivePkg)) return;

            Object outputData = getField(player, "outputData");
            if (outputData == null) return;

            float density = ctx.getResources().getDisplayMetrics().density;
            int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
            Object sz = getField(inputData, "screenSize");
            if (sz instanceof Point p && p.x > 0) {
                screenW = p.x;
            }
            float pillW = 126f * density;
            float pillH = 36f * density;
            float top = 10f * density;
            float left = (screenW - pillW) * 0.5f;

            Object endRectObj = getField(outputData, "finalEndRect");
            if (endRectObj instanceof RectF r) {
                r.set(left, top, left + pillW, top + pillH);
            }
            Method getEndRect = findMethod(outputData.getClass(), "getEndRect");
            if (getEndRect != null) {
                Object er = getEndRect.invoke(outputData);
                if (er instanceof RectF r2) {
                    r2.set(left, top, left + pillW, top + pillH);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void refreshStateIfNeeded(Context ctx) {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - sLastCheckMs < 400L) return;
        sLastCheckMs = now;
        try {
            sMasterEnabled = Settings.Secure.getInt(
                    ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
            String pkg = Settings.Secure.getString(
                    ctx.getContentResolver(), "unica_dynamicx_exit_pkg");
            sActivePkg = pkg != null ? pkg : "";
        } catch (Throwable ignored) {
        }
    }

    private static boolean matchesActivePackage(Object inputData, String activePkg) {
        try {
            String dump = String.valueOf(inputData);
            if (dump != null && dump.contains(activePkg)) return true;
        } catch (Throwable ignored) {
        }
        try {
            Object targets = getField(inputData, "targets");
            if (targets != null && String.valueOf(targets).contains(activePkg)) return true;
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static Context getContext(Object player) {
        try {
            Method m = findMethod(player.getClass(), "getContainerView");
            if (m != null) {
                Object v = m.invoke(player);
                if (v instanceof View view && view.getContext() != null) {
                    return view.getContext();
                }
            }
        } catch (Throwable ignored) {
        }
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            if (app instanceof Context c) return c;
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static Object getField(Object obj, String name) {
        Class<?> c = obj.getClass();
        while (c != null && c != Object.class) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(obj);
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            } catch (Throwable t) {
                return null;
            }
        }
        return null;
    }

    private static boolean getBoolField(Object obj, String name, boolean fallback) {
        Object v = getField(obj, name);
        return v instanceof Boolean b ? b.booleanValue() : fallback;
    }

    private static Method findMethod(Class<?> cls, String name) {
        Class<?> c = cls;
        while (c != null && c != Object.class) {
            try {
                Method m = c.getDeclaredMethod(name);
                m.setAccessible(true);
                return m;
            } catch (NoSuchMethodException e) {
                c = c.getSuperclass();
            } catch (Throwable t) {
                return null;
            }
        }
        return null;
    }
}
