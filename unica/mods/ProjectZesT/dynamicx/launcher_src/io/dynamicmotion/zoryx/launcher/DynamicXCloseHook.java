package io.dynamicmotion.zoryx.launcher;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.provider.Settings;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Native, iOneUi-compatible launcher hook for TouchWizHome_2017.
 * Smoothly steers & pulls closing live-activity apps (Music, Recorder, Screen Record, Timer, Call,
 * Navigation) ALL THE WAY into the live Dynamic Island pill without vanishing prematurely.
 */
public final class DynamicXCloseHook {
    private static volatile long sLastCheckMs = 0L;
    private static volatile long sLastBounceMs = 0L;
    private static volatile boolean sMasterEnabled = true;
    private static volatile String[] sActivePkgs = new String[0];
    private static volatile float[] sIslandRect = null;

    private DynamicXCloseHook() {}

    public static void onMakeUpdateInfo(Object player, Object updateInfo) {
        if (player == null || updateInfo == null) return;
        try {
            Context ctx = getContext(player);
            if (ctx == null) return;
            refreshStateIfNeeded(ctx);
            if (!sMasterEnabled || sActivePkgs.length == 0) return;

            if (getBoolField(player, "isMultiTargets", false)) return;

            Object inputData = getField(player, "inputData");
            if (inputData == null) return;
            if (getBoolField(inputData, "isForward", true)) return;
            if (getBoolField(inputData, "isRecents", false)) return;

            if (!matchesActivePackage(player, inputData, sActivePkgs)) return;

            float density = ctx.getResources().getDisplayMetrics().density;
            int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
            int screenH = ctx.getResources().getDisplayMetrics().heightPixels;
            Object sz = getField(inputData, "screenSize");
            if (sz instanceof Point p && p.x > 0 && p.y > 0) {
                screenW = p.x;
                screenH = p.y;
            }

            float left, top, right, bottom;
            float[] rect = sIslandRect;
            if (rect != null && rect.length == 4 && rect[2] > rect[0] && rect[3] > rect[1]) {
                left = rect[0];
                top = rect[1];
                right = rect[2];
                bottom = rect[3];
            } else {
                float pillW = 126f * density;
                float pillH = 36f * density;
                top = 10f * density;
                left = (screenW - pillW) * 0.5f;
                right = left + pillW;
                bottom = top + pillH;
            }
            float pillW = right - left;
            float pillH = bottom - top;

            // 1. Steer player.finalEndRect and inputData.getEndRect() directly to the Dynamic Island pill
            setRectField(player, "finalEndRect", left, top, right, bottom);
            Method getEndRect = findMethod(inputData.getClass(), "getEndRect");
            if (getEndRect != null) {
                Object er = getEndRect.invoke(inputData);
                if (er instanceof RectF r) {
                    r.set(left, top, right, bottom);
                } else if (er instanceof Rect r) {
                    r.set(Math.round(left), Math.round(top), Math.round(right), Math.round(bottom));
                }
            }

            // 2. Pull the live animated frame smoothly UP into the Dynamic Island pill so it never
            //    shrinks toward the home icon or vanishes before entering the island!
            Object outputData = getField(player, "outputData");
            if (outputData != null && screenH > 0) {
                Method getCurRect = findMethod(outputData.getClass(), "getCurrentRectF");
                if (getCurRect != null) {
                    Object curObj = getCurRect.invoke(outputData);
                    if (curObj instanceof RectF cur && !cur.isEmpty()) {
                        float progress = 1f - Math.max(0f, Math.min(1f, cur.height() / (float) screenH));
                        // Fast ease-out pull (pow 0.5) so the card visibly flies ALL THE WAY into the
                        // Dynamic Island pill before the close animation ends!
                        float pull = (float) Math.pow(Math.max(0f, Math.min(1f, progress)), 0.50);
                        float targetL = cur.left + (left - cur.left) * pull;
                        float targetT = cur.top + (top - cur.top) * pull;
                        float targetR = cur.right + (right - cur.right) * pull;
                        float targetB = cur.bottom + (bottom - cur.bottom) * pull;
                        if (targetR - targetL < pillW) {
                            float cx = (targetL + targetR) * 0.5f;
                            targetL = cx - pillW * 0.5f;
                            targetR = cx + pillW * 0.5f;
                        }
                        if (targetB - targetT < pillH) {
                            float cy = (targetT + targetB) * 0.5f;
                            targetT = cy - pillH * 0.5f;
                            targetB = cy + pillH * 0.5f;
                        }
                        cur.set(targetL, targetT, targetR, targetB);
                        setRectField(updateInfo, "currentRectF", targetL, targetT, targetR, targetB);

                        // Trigger Dynamic Island thick bounce ("tebal") right as the app enters the pill
                        if (progress >= 0.78f) {
                            long now = android.os.SystemClock.uptimeMillis();
                            if (now - sLastBounceMs > 500L) {
                                sLastBounceMs = now;
                                try {
                                    Settings.Secure.putLong(ctx.getContentResolver(), "unica_dynamicx_bounce", now);
                                } catch (Throwable ignored) {
                                }
                            }
                        }

                        // Keep card 100% opaque until it is fully inside the island (>=96%)
                        Object alphaObj = getField(updateInfo, "alpha");
                        if (alphaObj instanceof Float) {
                            float targetAlpha;
                            if (progress < 0.96f) {
                                targetAlpha = 1f;
                            } else {
                                float t = (progress - 0.96f) / 0.04f;
                                targetAlpha = Math.max(0f, Math.min(1f, 1f - t));
                            }
                            setField(updateInfo, "alpha", Float.valueOf(targetAlpha));
                        }

                        // Morph corner radius cleanly into pill shape as it enters the island
                        Object cornerObj = getField(updateInfo, "cornerRadius");
                        if (cornerObj instanceof Float f) {
                            float pillRadius = pillH * 0.5f;
                            float blended = f + (pillRadius - f) * Math.min(1f, progress * 1.1f);
                            if (blended > f) {
                                setField(updateInfo, "cornerRadius", Float.valueOf(blended));
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void refreshStateIfNeeded(Context ctx) {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - sLastCheckMs < 300L) return;
        sLastCheckMs = now;
        try {
            sMasterEnabled = Settings.Secure.getInt(
                    ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
            String pkg = Settings.Secure.getString(
                    ctx.getContentResolver(), "unica_dynamicx_exit_pkg");
            if (pkg != null && !pkg.isEmpty()) {
                sActivePkgs = pkg.split(",");
            } else {
                sActivePkgs = new String[0];
            }
            String rectStr = Settings.Secure.getString(
                    ctx.getContentResolver(), "unica_dynamicx_island_rect");
            if (rectStr != null && !rectStr.isEmpty()) {
                String[] parts = rectStr.split(",");
                if (parts.length == 4) {
                    sIslandRect = new float[] {
                        Float.parseFloat(parts[0]),
                        Float.parseFloat(parts[1]),
                        Float.parseFloat(parts[2]),
                        Float.parseFloat(parts[3])
                    };
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static boolean matchesActivePackage(Object player, Object inputData, String[] activePkgs) {
        String dump1 = safeToString(inputData);
        String dump2 = safeToString(getField(inputData, "targets"));
        String dump3 = safeToString(getField(player, "targetView"));
        for (String pkg : activePkgs) {
            if (pkg == null || pkg.isEmpty()) continue;
            if (dump1.contains(pkg) || dump2.contains(pkg) || dump3.contains(pkg)) {
                return true;
            }
        }
        return false;
    }

    private static String safeToString(Object o) {
        if (o == null) return "";
        try {
            String s = String.valueOf(o);
            return s != null ? s : "";
        } catch (Throwable ignored) {
            return "";
        }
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

    private static void setRectField(Object obj, String name, float l, float t, float r, float b) {
        Object val = getField(obj, name);
        if (val instanceof RectF rf) {
            rf.set(l, t, r, b);
        } else if (val instanceof Rect rc) {
            rc.set(Math.round(l), Math.round(t), Math.round(r), Math.round(b));
        }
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

    private static void setField(Object obj, String name, Object value) {
        Class<?> c = obj.getClass();
        while (c != null && c != Object.class) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                f.set(obj, value);
                return;
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            } catch (Throwable t) {
                return;
            }
        }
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
