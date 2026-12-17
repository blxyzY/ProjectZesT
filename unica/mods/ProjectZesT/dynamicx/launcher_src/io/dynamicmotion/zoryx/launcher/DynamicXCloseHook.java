package io.dynamicmotion.zoryx.launcher;

import android.content.Context;
import android.graphics.Matrix;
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

    private static final class ActiveFrame {
        final Object updateInfo;
        final float targetCx, targetCy, targetW, targetH;
        final float progress;
        final int screenW, screenH;
        ActiveFrame(Object ui, float cx, float cy, float w, float h, float p, int sw, int sh) {
            this.updateInfo = ui;
            this.targetCx = cx;
            this.targetCy = cy;
            this.targetW = w;
            this.targetH = h;
            this.progress = p;
            this.screenW = sw;
            this.screenH = sh;
        }
    }

    private static final ThreadLocal<ActiveFrame> sActiveFrame = new ThreadLocal<>();

    public static Matrix onAsMatrix(Object updateInfo, Matrix src) {
        if (updateInfo == null || src == null) return src;
        try {
            ActiveFrame af = sActiveFrame.get();
            if (af == null || af.updateInfo != updateInfo) return src;
            sActiveFrame.remove();
            if (af.screenW <= 0 || af.screenH <= 0) return src;

            // Ease progress smoothly so the closing window flies cleanly INTO the Dynamic Island pill
            float p = Math.max(0f, Math.min(1f, af.progress));
            float ease = p * p * (3f - 2f * p);
            float[] vals = new float[9];
            src.getValues(vals);
            float curSx = vals[Matrix.MSCALE_X];
            float curSy = vals[Matrix.MSCALE_Y];
            float curTx = vals[Matrix.MTRANS_X];
            float curTy = vals[Matrix.MTRANS_Y];

            float targetSx = af.targetW / (float) af.screenW;
            float targetSy = af.targetH / (float) af.screenH;
            float targetTx = af.targetCx - af.targetW * 0.5f;
            float targetTy = af.targetCy - af.targetH * 0.5f;

            // Blend progressively harder as progress approaches 1.0 so final landing is dead-center inside pill
            float blend = Math.max(0f, Math.min(1f, ease * 1.18f));
            float newSx = curSx + (targetSx - curSx) * blend;
            float newSy = curSy + (targetSy - curSy) * blend;
            float newTx = curTx + (targetTx - curTx) * blend;
            float newTy = curTy + (targetTy - curTy) * blend;

            Matrix out = new Matrix(src);
            out.setScale(newSx, newSy);
            out.postTranslate(newTx, newTy);
            return out;
        } catch (Throwable ignored) {
            return src;
        }
    }

    private DynamicXCloseHook() {}

    public static void onMakeUpdateInfo(Object player, Object updateInfo) {
        if (player == null || updateInfo == null) return;
        try {
            // Use verified One UI 9 PlayerImpl fields: context, isForward, isMultiTargets,
            // screenSize (int[2]), finalRemoteTargets, originalView, finalEndRect, outputData.
            Context ctx = getContext(player);
            if (ctx == null) return;
            refreshStateIfNeeded(ctx);
            if (!sMasterEnabled || sActivePkgs.length == 0) return;

            if (getBoolField(player, "isMultiTargets", false)) return;
            if (getBoolField(player, "isForward", true)) return;

            Object inputData = getField(player, "inputData");
            if (inputData != null && getBoolField(inputData, "isForward", false)) return;

            if (!matchesActivePackage(player, inputData, sActivePkgs)) return;

            float density = ctx.getResources().getDisplayMetrics().density;
            int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
            int screenH = ctx.getResources().getDisplayMetrics().heightPixels;
            Object sz = getField(player, "screenSize");
            if (sz instanceof int[] arr && arr.length >= 2 && arr[0] > 0 && arr[1] > 0) {
                screenW = arr[0];
                screenH = arr[1];
            } else if (sz instanceof Point p && p.x > 0 && p.y > 0) {
                screenW = p.x;
                screenH = p.y;
            }

            float left, top, right, bottom;
            float[] rect = sIslandRect;
            if (rect != null && rect.length == 4
                    && rect[2] > rect[0] && rect[3] > rect[1]
                    && rect[0] >= 0f && rect[2] <= screenW
                    && rect[3] < screenH * 0.25f) {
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

            // Target a compact rect DEAD-CENTER inside the Dynamic Island pill so the closing app
            // shrinks all the way INTO the island instead of stopping large below it.
            float cardW = Math.min(pillW * 0.48f, 52f * density);
            float cardH = Math.min(pillH * 0.78f, 26f * density);
            float cx = (left + right) * 0.5f;
            float cy = (top + bottom) * 0.5f;
            float tLeft = cx - cardW * 0.5f;
            float tTop = Math.max(2f * density, cy - cardH * 0.5f);
            float tRight = tLeft + cardW;
            float tBottom = tTop + cardH;

            // 1. Steer player.finalEndRect and inputData.getEndRect() directly to the Dynamic Island
            setRectField(player, "finalEndRect", tLeft, tTop, tRight, tBottom);
            Method getEndRect = findMethod(inputData.getClass(), "getEndRect");
            if (getEndRect != null) {
                Object er = getEndRect.invoke(inputData);
                if (er instanceof RectF r) {
                    r.set(tLeft, tTop, tRight, tBottom);
                } else if (er instanceof Rect r) {
                    r.set(Math.round(tLeft), Math.round(tTop), Math.round(tRight), Math.round(tBottom));
                }
            }

            // 2. Smoothly shape alpha & cornerRadius without fighting PlayerImpl's native spring physics
            Object outputData = getField(player, "outputData");
            if (outputData != null && screenH > 0) {
                Method getCurRect = findMethod(outputData.getClass(), "getCurrentRectF");
                if (getCurRect != null) {
                    Object curObj = getCurRect.invoke(outputData);
                    if (curObj instanceof RectF cur && !cur.isEmpty()) {
                        float progress = 1f - Math.max(0f, Math.min(1f, cur.height() / (float) screenH));
                        sActiveFrame.set(new ActiveFrame(updateInfo, cx, cy, cardW, cardH, progress, screenW, screenH));

                        // Trigger Dynamic Island thick bounce ("membal tebal") right as the card enters
                        if (progress >= 0.72f) {
                            long now = android.os.SystemClock.uptimeMillis();
                            if (now - sLastBounceMs > 500L) {
                                sLastBounceMs = now;
                                try {
                                    Settings.Secure.putLong(ctx.getContentResolver(), "unica_dynamicx_bounce", now);
                                } catch (Throwable ignored) {
                                }
                            }
                        }

                        // Keep card visible until it enters the island (>= 90%), then fade smoothly
                        Object alphaObj = getField(updateInfo, "alpha");
                        if (alphaObj instanceof Float) {
                            float targetAlpha;
                            if (progress < 0.90f) {
                                targetAlpha = 1f;
                            } else {
                                float t = (progress - 0.90f) / 0.10f;
                                targetAlpha = Math.max(0f, Math.min(1f, 1f - t));
                            }
                            setField(updateInfo, "alpha", Float.valueOf(targetAlpha));
                        }

                        // Smoothly round corners into a sleek playing card / pill shape
                        Object cornerObj = getField(updateInfo, "cornerRadius");
                        if (cornerObj instanceof Float f) {
                            float pillRadius = pillH * 0.5f;
                            float blended = f + (pillRadius - f) * Math.min(1f, progress * 1.05f);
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
        if (activePkgs == null || activePkgs.length == 0) return false;
        StringBuilder sb = new StringBuilder(512);
        // One UI 9 PlayerImpl stores the closing app's RemoteAnimationTarget(s) in finalRemoteTargets!
        Object remoteTargets = getField(player, "finalRemoteTargets");
        if (remoteTargets != null) {
            sb.append(safeToString(remoteTargets)).append(' ');
            appendTargetsInfo(sb, invokeNoArg(remoteTargets, "getApps"));
            appendTargetsInfo(sb, invokeNoArg(remoteTargets, "getUnfilteredApps"));
            appendTargetsInfo(sb, getField(remoteTargets, "apps"));
            appendTargetsInfo(sb, getField(remoteTargets, "unfilteredApps"));
        }
        sb.append(safeToString(getField(player, "originalView"))).append(' ');
        sb.append(safeToString(getField(player, "id"))).append(' ');
        if (inputData != null) {
            sb.append(safeToString(inputData)).append(' ');
        }
        String combined = sb.toString();
        for (String pkg : activePkgs) {
            if (pkg == null || pkg.isEmpty()) continue;
            if (combined.contains(pkg)) {
                return true;
            }
        }
        return false;
    }

    private static Object invokeNoArg(Object obj, String methodName) {
        if (obj == null) return null;
        try {
            Method m = findMethod(obj.getClass(), methodName);
            if (m != null) return m.invoke(obj);
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static void appendTargetsInfo(StringBuilder sb, Object targetsObj) {
        if (targetsObj == null) return;
        try {
            if (targetsObj instanceof Object[] arr) {
                for (Object t : arr) appendSingleTarget(sb, t);
            } else if (targetsObj instanceof Iterable<?> it) {
                for (Object t : it) appendSingleTarget(sb, t);
            } else {
                appendSingleTarget(sb, targetsObj);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void appendSingleTarget(StringBuilder sb, Object target) {
        if (target == null) return;
        sb.append(safeToString(target)).append(' ');
        Object taskInfo = getField(target, "taskInfo");
        if (taskInfo != null) {
            sb.append(safeToString(getField(taskInfo, "topActivity"))).append(' ');
            sb.append(safeToString(getField(taskInfo, "baseActivity"))).append(' ');
            sb.append(safeToString(getField(taskInfo, "realActivity"))).append(' ');
            sb.append(safeToString(getField(taskInfo, "baseIntent"))).append(' ');
        }
        Object component = getField(target, "componentName");
        if (component != null) sb.append(safeToString(component)).append(' ');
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
        Object direct = getField(player, "context");
        if (direct instanceof Context c) return c;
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
