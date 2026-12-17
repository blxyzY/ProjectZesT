package io.dynamicmotion.zoryx.launcher;

import android.content.Context;
import android.content.Intent;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/**
 * Native, iOneUi-compatible launcher hook for TouchWizHome_2017 (One UI 9).
 * Floats closing live-activity apps (Music, Clock, Recorder, Screen Record, Downloads, Call,
 * Navigation) smoothly along an airy curved path ALL THE WAY into the Dynamic Island pill,
 * morphing cleanly into a rounded card/pill and triggering the elastic island bounce on Close #1.
 */
public final class DynamicXCloseHook {
    private static final String ACTION_ISLAND_BOUNCE = "com.zest.DYNAMICX_ISLAND_BOUNCE";
    private static final float FLOAT_DURATION_MS = 340f;

    private static volatile long sLastCheckMs = 0L;
    private static volatile boolean sMasterEnabled = true;
    private static volatile String[] sActivePkgs = new String[0];
    private static volatile float[] sIslandRect = null;

    private static final class AnimState {
        final boolean matched;
        final long startMs;
        final float startCx, startCy;
        final float startScale;
        final float startCorner;
        final int cropL, cropT, cropR, cropB;
        final float startSpringProg;
        boolean bounceSent;

        AnimState(boolean matched, long startMs, float startCx, float startCy,
                float startScale, float startCorner,
                int cropL, int cropT, int cropR, int cropB, float startSpringProg) {
            this.matched = matched;
            this.startMs = startMs;
            this.startCx = startCx;
            this.startCy = startCy;
            this.startScale = startScale;
            this.startCorner = startCorner;
            this.cropL = cropL;
            this.cropT = cropT;
            this.cropR = cropR;
            this.cropB = cropB;
            this.startSpringProg = startSpringProg;
        }
    }

    private static final class ActiveFrame {
        final Object updateInfo;
        final float scale;
        final float tx;
        final float ty;

        ActiveFrame(Object ui, float scale, float tx, float ty) {
            this.updateInfo = ui;
            this.scale = scale;
            this.tx = tx;
            this.ty = ty;
        }
    }

    private static final WeakHashMap<Object, AnimState> sAnimStates = new WeakHashMap<>();
    private static final ThreadLocal<ActiveFrame> sActiveFrame = new ThreadLocal<>();

    private DynamicXCloseHook() {}

    public static Matrix onAsMatrix(Object updateInfo, Matrix src) {
        if (updateInfo == null || src == null) return src;
        try {
            ActiveFrame af = sActiveFrame.get();
            if (af == null || af.updateInfo != updateInfo) return src;
            Matrix out = new Matrix();
            out.setScale(af.scale, af.scale);
            out.postTranslate(af.tx, af.ty);
            return out;
        } catch (Throwable ignored) {
            return src;
        }
    }

    public static void onMakeUpdateInfo(Object player, Object updateInfo) {
        if (player == null || updateInfo == null) return;
        try {
            Context ctx = getContext(player);
            if (ctx == null) return;

            if (getBoolField(player, "isMultiTargets", false)) return;
            if (getBoolField(player, "isForward", true)) return;

            Object inputData = getField(player, "inputData");
            if (inputData != null && getBoolField(inputData, "isForward", false)) return;

            AnimState state;
            synchronized (sAnimStates) {
                state = sAnimStates.get(player);
            }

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

            if (state == null) {
                // Force immediate refresh on frame 1 of EVERY close so Close #1 NEVER sees stale state!
                refreshState(ctx);
                boolean matched = sMasterEnabled
                        && sActivePkgs.length > 0
                        && matchesActivePackage(player, inputData, sActivePkgs);
                if (!matched) {
                    synchronized (sAnimStates) {
                        sAnimStates.put(player, new AnimState(false, 0L, 0f, 0f, 1f, 0f, 0, 0, screenW, screenH, 0f));
                    }
                    return;
                }

                Rect initCrop = getRectField(updateInfo, "crop");
                int cL = (initCrop != null && initCrop.width() > 10) ? initCrop.left : 0;
                int cT = (initCrop != null && initCrop.height() > 10) ? initCrop.top : 0;
                int cR = (initCrop != null && initCrop.width() > 10) ? initCrop.right : screenW;
                int cB = (initCrop != null && initCrop.height() > 10) ? initCrop.bottom : screenH;

                float initScale = getFloatField(updateInfo, "scale", 1f);
                if (initScale <= 0.02f || initScale > 2f) initScale = 1f;
                float initCorner = getFloatField(updateInfo, "cornerRadius", 28f * density);

                PointF initPt = getPointFField(updateInfo, "point");
                float startCx, startCy;
                if (initPt != null) {
                    startCx = initPt.x + ((cL + cR) * 0.5f) * initScale;
                    startCy = initPt.y + ((cT + cB) * 0.5f) * initScale;
                } else {
                    RectF curRf = readCurrentRectF(player);
                    if (curRf != null && !curRf.isEmpty()) {
                        startCx = curRf.centerX();
                        startCy = curRf.centerY();
                    } else {
                        startCx = screenW * 0.5f;
                        startCy = screenH * 0.5f;
                    }
                }

                float startSpringProg = computeSpringProgress(player, screenH);
                state = new AnimState(
                        true,
                        SystemClock.uptimeMillis(),
                        startCx,
                        startCy,
                        initScale,
                        initCorner,
                        cL, cT, cR, cB,
                        startSpringProg);
                synchronized (sAnimStates) {
                    sAnimStates.put(player, state);
                }

                // Steer PlayerImpl's end rect ONCE on frame 1 so the spring runs cleanly to the island
                float[] pill = resolveIslandPill(screenW, screenH, density);
                float pCx = (pill[0] + pill[2]) * 0.5f;
                float pCy = (pill[1] + pill[3]) * 0.5f;
                float cardW = Math.min((pill[2] - pill[0]) * 0.55f, 58f * density);
                float cardH = Math.min((pill[3] - pill[1]) * 0.80f, 28f * density);
                float tL = pCx - cardW * 0.5f;
                float tT = Math.max(2f * density, pCy - cardH * 0.5f);
                setRectField(player, "finalEndRect", tL, tT, tL + cardW, tT + cardH);
                if (inputData != null) {
                    Method getEndRect = findMethod(inputData.getClass(), "getEndRect");
                    if (getEndRect != null) {
                        Object er = getEndRect.invoke(inputData);
                        if (er instanceof RectF r) {
                            r.set(tL, tT, tL + cardW, tT + cardH);
                        } else if (er instanceof Rect r) {
                            r.set(Math.round(tL), Math.round(tT), Math.round(tL + cardW), Math.round(tT + cardH));
                        }
                    }
                }
            }

            if (!state.matched) return;

            float[] pill = resolveIslandPill(screenW, screenH, density);
            float pillW = pill[2] - pill[0];
            float pillH = pill[3] - pill[1];
            float islandCx = (pill[0] + pill[2]) * 0.5f;
            float islandCy = (pill[1] + pill[3]) * 0.5f;

            // Smooth normalized timeline 0.0 -> 1.0 starting right from user release position (ZERO snap!)
            float elapsed = (float) Math.max(0L, SystemClock.uptimeMillis() - state.startMs);
            float tTime = clamp(elapsed / FLOAT_DURATION_MS, 0f, 1f);
            float curSpring = computeSpringProgress(player, screenH);
            float relSpring = clamp((curSpring - state.startSpringProg)
                    / Math.max(0.18f, 1f - state.startSpringProg), 0f, 1f);
            float t = clamp(tTime * 0.78f + relSpring * 0.22f, tTime * 0.85f, 1f);

            // Airy floating curved path ("seolah-olah melayang") from release center -> Dynamic Island
            float inv = 1f - t;
            float easeX = 1f - inv * inv * inv; // cubicOut horizontal glide
            float easeY = t < 0.5f
                    ? (2f * t * t)
                    : (1f - 2f * inv * inv); // smooth S-curve vertical float
            float floatArc = (float) Math.sin(t * Math.PI);
            // Gentle horizontal drift if starting near center so it visibly floats rather than stiffly shrinking
            float dxFromCenter = islandCx - state.startCx;
            float gentleSway = Math.abs(dxFromCenter) < 30f * density ? (14f * density * floatArc) : 0f;
            float curCx = lerp(state.startCx, islandCx, easeX) + gentleSway;
            float curCy = lerp(state.startCy, islandCy, easeY) - (26f * density * floatArc);

            // Smooth uniform scale (zero aspect squish!) + centered card-to-pill crop morph
            float startCropW = Math.max(1f, (float) (state.cropR - state.cropL));
            float startCropH = Math.max(1f, (float) (state.cropB - state.cropT));
            float endScale = clamp((pillW * 0.78f) / startCropW, 0.05f, 0.45f);
            float easeScale = 1f - inv * inv; // smooth quadratic scale-down
            float curScale = lerp(state.startScale, endScale, easeScale);

            float pillAspect = Math.max(0.28f, (pillH / Math.max(1f, pillW)) * 1.18f);
            float targetCropH = Math.min(startCropH, startCropW * pillAspect);
            float cropMorph = smoothstep(0.10f, 0.88f, t);
            float curCropH = lerp(startCropH, targetCropH, cropMorph);
            float cropMidY = (state.cropT + state.cropB) * 0.5f;
            int newCropL = state.cropL;
            int newCropR = state.cropR;
            int newCropT = Math.round(cropMidY - curCropH * 0.5f);
            int newCropB = Math.round(cropMidY + curCropH * 0.5f);
            if (newCropB <= newCropT + 4) {
                newCropT = state.cropT;
                newCropB = state.cropB;
            }

            Rect cropObj = getRectField(updateInfo, "crop");
            if (cropObj != null) {
                cropObj.set(newCropL, newCropT, newCropR, newCropB);
            }

            float cropCenterX = (newCropL + newCropR) * 0.5f;
            float cropCenterY = (newCropT + newCropB) * 0.5f;
            float tx = curCx - cropCenterX * curScale;
            float ty = curCy - cropCenterY * curScale;

            PointF ptObj = getPointFField(updateInfo, "point");
            if (ptObj != null) {
                ptObj.set(tx, ty);
            }
            setField(updateInfo, "scale", Float.valueOf(curScale));
            sActiveFrame.set(new ActiveFrame(updateInfo, curScale, tx, ty));

            // Smoothly morph corners into a sleek pill shape (clamped to half shortest side)
            float maxRadius = Math.min(startCropW, curCropH) * 0.48f;
            float targetRadius = Math.min(maxRadius, (pillH * 0.52f) / Math.max(curScale, 0.08f));
            float newCorner = lerp(state.startCorner, targetRadius, smoothstep(0.05f, 0.85f, t));
            setField(updateInfo, "cornerRadius", Float.valueOf(newCorner));

            // Stay fully visible while floating into the island, then smoothly absorb inside (>= 82%)
            float targetAlpha;
            if (t < 0.82f) {
                targetAlpha = 1f;
            } else {
                targetAlpha = clamp(1f - (t - 0.82f) / 0.18f, 0f, 1f);
            }
            setField(updateInfo, "alpha", Float.valueOf(targetAlpha));

            // Fire elastic bounce ONCE on Close #1 right as the floating card enters the island!
            if (!state.bounceSent && t >= 0.62f) {
                state.bounceSent = true;
                fireIslandBounce(ctx);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void fireIslandBounce(Context ctx) {
        try {
            Intent bounce = new Intent(ACTION_ISLAND_BOUNCE);
            bounce.setPackage("com.android.systemui");
            ctx.sendBroadcast(bounce);
        } catch (Throwable ignored) {
        }
        try {
            Settings.Secure.putLong(
                    ctx.getContentResolver(),
                    "unica_dynamicx_bounce",
                    SystemClock.uptimeMillis());
        } catch (Throwable ignored) {
        }
    }

    private static float[] resolveIslandPill(int screenW, int screenH, float density) {
        float[] rect = sIslandRect;
        if (rect != null && rect.length == 4
                && rect[2] > rect[0] && rect[3] > rect[1]
                && rect[0] >= 0f && rect[2] <= screenW
                && rect[3] < screenH * 0.25f) {
            return rect;
        }
        float pillW = 126f * density;
        float pillH = 36f * density;
        float top = 10f * density;
        float left = (screenW - pillW) * 0.5f;
        return new float[] {left, top, left + pillW, top + pillH};
    }

    private static RectF readCurrentRectF(Object player) {
        try {
            Object outputData = getField(player, "outputData");
            if (outputData == null) return null;
            Method getCurRect = findMethod(outputData.getClass(), "getCurrentRectF");
            if (getCurRect == null) return null;
            Object curObj = getCurRect.invoke(outputData);
            return curObj instanceof RectF rf ? rf : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static float computeSpringProgress(Object player, int screenH) {
        if (screenH <= 0) return 0f;
        RectF cur = readCurrentRectF(player);
        if (cur == null || cur.isEmpty()) return 0f;
        return clamp(1f - cur.height() / (float) screenH, 0f, 1f);
    }

    private static float lerp(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static float smoothstep(float edge0, float edge1, float x) {
        float u = clamp((x - edge0) / Math.max(0.0001f, edge1 - edge0), 0f, 1f);
        return u * u * (3f - 2f * u);
    }

    private static void refreshState(Context ctx) {
        sLastCheckMs = SystemClock.uptimeMillis();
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

    private static Rect getRectField(Object obj, String name) {
        Object val = getField(obj, name);
        return val instanceof Rect r ? r : null;
    }

    private static PointF getPointFField(Object obj, String name) {
        Object val = getField(obj, name);
        return val instanceof PointF p ? p : null;
    }

    private static float getFloatField(Object obj, String name, float fallback) {
        Object val = getField(obj, name);
        return val instanceof Float f ? f.floatValue() : fallback;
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
