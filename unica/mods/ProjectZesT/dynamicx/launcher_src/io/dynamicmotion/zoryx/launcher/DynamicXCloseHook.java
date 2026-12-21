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
import org.json.JSONObject;

/**
 * Native, iOneUi-compatible launcher hook for TouchWizHome_2017 (One UI 9).
 * Supports 3 distinct close-to-island animations with synchronized Metaball liquid fusion:
 *   - Style 0 ("fluid"):  iOS Fluid Absorb (fast ballistic upward arc into Dynamic Island + metaball)
 *   - Style 1 ("float"):  Airy Float Glide (weightless curved drift + soft liquid ripple)
 *   - Style 2 ("vortex"): Snappy Vortex Suction (high-speed magnetic pull + punchy elastic suction)
 */
public final class DynamicXCloseHook {
    private static final String ACTION_ISLAND_BOUNCE = "com.zest.DYNAMICX_ISLAND_BOUNCE";
    private static final int STYLE_FLUID = 0;
    private static final int STYLE_FLOAT = 1;
    private static final int STYLE_VORTEX = 2;
    private static final long STATE_STALE_MS = 260L;

    private static volatile long sLastCheckMs = 0L;
    private static volatile boolean sMasterEnabled = true;
    private static volatile int sCloseStyle = STYLE_FLUID;
    private static volatile String[] sActivePkgs = new String[0];
    private static volatile float[] sIslandRect = null;

    private static final class AnimState {
        final boolean matched;
        final int style;
        final long startMs;
        final float startCx, startCy;
        final float startScale;
        final float startCorner;
        final int cropL, cropT, cropR, cropB;
        final float startSpringProg;
        long lastFrameMs;
        boolean bounceSent;

        AnimState(boolean matched, int style, long startMs, float startCx, float startCy,
                float startScale, float startCorner,
                int cropL, int cropT, int cropR, int cropB, float startSpringProg) {
            this.matched = matched;
            this.style = style;
            this.startMs = startMs;
            this.lastFrameMs = startMs;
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
        final float scaleX;
        final float scaleY;
        final float tx;
        final float ty;

        ActiveFrame(Object ui, float scaleX, float scaleY, float tx, float ty) {
            this.updateInfo = ui;
            this.scaleX = scaleX;
            this.scaleY = scaleY;
            this.tx = tx;
            this.ty = ty;
        }
    }

    private static final WeakHashMap<Object, AnimState> sAnimStates = new WeakHashMap<>();
    private static final ThreadLocal<ActiveFrame> sActiveFrame = new ThreadLocal<>();

    private DynamicXCloseHook() {}

    /**
     * Returns true when this PlayerImpl is closing an app with an active Dynamic Island session
     * so iOneUi's 3D Genie renderer yields immediately and does not draw a giant black capsule.
     */
    public static boolean isClosingToIsland(Object player) {
        if (player == null) return false;
        try {
            if (getBoolField(player, "isMultiTargets", false)) return false;
            if (getBoolField(player, "isForward", true)) return false;
            Object inputData = getField(player, "inputData");
            if (inputData != null && getBoolField(inputData, "isForward", false)) return false;

            long now = SystemClock.uptimeMillis();
            AnimState existing;
            synchronized (sAnimStates) {
                existing = sAnimStates.get(player);
                if (existing != null && (now - existing.lastFrameMs) > STATE_STALE_MS) {
                    sAnimStates.remove(player);
                    existing = null;
                }
            }
            if (existing != null) {
                return existing.matched;
            }
            Context ctx = getContext(player);
            if (ctx == null) return false;
            if (now - sLastCheckMs > 120L) {
                refreshState(ctx);
            }
            return sMasterEnabled
                    && sActivePkgs.length > 0
                    && matchesActivePackage(player, inputData, sActivePkgs);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static Matrix onAsMatrix(Object updateInfo, Matrix src) {
        if (updateInfo == null || src == null) return src;
        try {
            ActiveFrame af = sActiveFrame.get();
            if (af == null || af.updateInfo != updateInfo) return src;
            Matrix out = new Matrix();
            out.setScale(af.scaleX, af.scaleY);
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

            if (getBoolField(player, "isMultiTargets", false)) { sActiveFrame.remove(); return; }
            if (getBoolField(player, "isForward", true)) { sActiveFrame.remove(); return; }

            Object inputData = getField(player, "inputData");
            if (inputData != null && getBoolField(inputData, "isForward", false)) { sActiveFrame.remove(); return; }

            long nowMs = SystemClock.uptimeMillis();
            AnimState state;
            synchronized (sAnimStates) {
                state = sAnimStates.get(player);
                if (state != null && (nowMs - state.lastFrameMs) > STATE_STALE_MS) {
                    sAnimStates.remove(player);
                    state = null;
                }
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
                    sActiveFrame.remove();
                    synchronized (sAnimStates) {
                        sAnimStates.put(player, new AnimState(false, STYLE_FLUID, nowMs, 0f, 0f, 1f, 0f, 0, 0, screenW, screenH, 0f));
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
                        sCloseStyle,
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

            if (!state.matched) {
                state.lastFrameMs = nowMs;
                sActiveFrame.remove();
                return;
            }
            state.lastFrameMs = nowMs;

            float[] pill = resolveIslandPill(screenW, screenH, density);
            float pillW = pill[2] - pill[0];
            float pillH = pill[3] - pill[1];
            float islandCx = (pill[0] + pill[2]) * 0.5f;
            float islandCy = (pill[1] + pill[3]) * 0.5f;

            float durationMs;
            float bounceThreshold;
            float fadeStart;
            switch (state.style) {
                case STYLE_FLOAT:
                    durationMs = 390f;
                    bounceThreshold = 0.60f;
                    fadeStart = 0.84f;
                    break;
                case STYLE_VORTEX:
                    durationMs = 250f;
                    bounceThreshold = 0.52f;
                    fadeStart = 0.80f;
                    break;
                case STYLE_FLUID:
                default:
                    durationMs = 320f;
                    bounceThreshold = 0.56f;
                    fadeStart = 0.82f;
                    break;
            }

            float elapsed = (float) Math.max(0L, SystemClock.uptimeMillis() - state.startMs);
            float t = clamp(elapsed / durationMs, 0f, 1f);

            float inv = 1f - t;
            float arc = (float) Math.sin(t * Math.PI);
            float curCx;
            float curCy;
            float scaleX;
            float scaleY;
            float cardCropBlend;
            float pillCropBlend;

            float startCropW = Math.max(1f, (float) (state.cropR - state.cropL));
            float startCropH = Math.max(1f, (float) (state.cropB - state.cropT));
            // Target 1: floating mini card size in mid-air; Target 2: final absorption inside island pill
            float floatCardScale = clamp((74f * density) / startCropW, 0.16f, 0.30f);
            float endScale = clamp((pillW * 0.50f) / startCropW, 0.06f, 0.18f);

            if (state.style == STYLE_FLOAT) {
                // Style 1 ("float"): Airy Float Card — quickly forms an ~84dp floating square card,
                // hovers upward in a wide buoyant arc with gentle drift, then softly melts into the island!
                float cardScaleT = smoothstep(0.0f, 0.40f, t);
                float absorbT = smoothstep(0.56f, 1.0f, t);
                float midScale = lerp(state.startScale, floatCardScale * 1.14f, cardScaleT);
                float baseScale = lerp(midScale, endScale, absorbT);
                float easeX = smoothstep(0.0f, 0.96f, t);
                float easeY = 1f - inv * inv;
                float gentleDriftX = (float) Math.sin(t * Math.PI * 1.5) * 26f * density * inv;
                curCx = lerp(state.startCx, islandCx, easeX) + gentleDriftX;
                curCy = lerp(state.startCy, islandCy, easeY) - 48f * density * arc;
                scaleX = baseScale;
                scaleY = baseScale;
                cardCropBlend = smoothstep(0.04f, 0.36f, t);
                pillCropBlend = smoothstep(0.76f, 0.98f, t);
            } else if (state.style == STYLE_VORTEX) {
                // Style 2 ("vortex"): Snappy Vortex Suction — fast compact floating card (~58dp)
                // pulled along a crisp swirling S-curve directly into the island!
                float cardScaleT = 1f - inv * inv * inv;
                float absorbT = smoothstep(0.50f, 1.0f, t);
                float midScale = lerp(state.startScale, floatCardScale * 0.78f, cardScaleT);
                float baseScale = lerp(midScale, endScale * 0.82f, absorbT);
                float easePos = 1f - (float) Math.pow(inv, 2.8);
                float swirlX = (float) Math.sin(t * Math.PI * 2.0) * 44f * density * (1f - t * 0.65f);
                curCx = lerp(state.startCx, islandCx, easePos) + swirlX;
                curCy = lerp(state.startCy, islandCy, easePos) - 18f * density * arc;
                float aero = (float) Math.sin(clamp((t - 0.56f) / 0.38f, 0f, 1f) * Math.PI);
                scaleX = baseScale * (1f - 0.10f * aero);
                scaleY = baseScale * (1f + 0.12f * aero);
                cardCropBlend = smoothstep(0.03f, 0.28f, t);
                pillCropBlend = smoothstep(0.68f, 0.95f, t);
            } else {
                // Style 0 ("fluid"): iOS Fluid Absorb — shrinks cleanly into a floating ~74dp rounded card,
                // glides smoothly along a soft upward curve, and pulls organically into the island pill!
                float cardScaleT = smoothstep(0.0f, 0.44f, t);
                float absorbT = smoothstep(0.56f, 1.0f, t);
                float midScale = lerp(state.startScale, floatCardScale, cardScaleT);
                float baseScale = lerp(midScale, endScale, absorbT);
                float easeX = 1f - inv * inv * inv;
                float easeY = 1f - (inv * inv * inv);
                curCx = lerp(state.startCx, islandCx, easeX);
                curCy = lerp(state.startCy, islandCy, easeY) - 24f * density * arc;
                float aero = (float) Math.sin(clamp((t - 0.64f) / 0.32f, 0f, 1f) * Math.PI);
                scaleX = baseScale * (1f - 0.05f * aero);
                scaleY = baseScale * (1f + 0.06f * aero);
                cardCropBlend = smoothstep(0.05f, 0.38f, t);
                pillCropBlend = smoothstep(0.72f, 0.96f, t);
            }

            // Suppress One UI's floating icon/background ContainerView so ONLY the floating mini-card glides into the island
            suppressContainerOverlay(player);

            // Morph window cleanly into a 1:1 rounded floating mini-card, then smoothly taper into pill shape on entry
            float cardCropH = Math.min(startCropH, startCropW * 1.02f);
            float pillAspect = Math.max(0.32f, (pillH / Math.max(1f, pillW)) * 1.10f);
            float pillCropH = Math.min(cardCropH, startCropW * pillAspect);
            float curCropH = lerp(lerp(startCropH, cardCropH, cardCropBlend), pillCropH, pillCropBlend);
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
            float tx = curCx - cropCenterX * scaleX;
            float ty = curCy - cropCenterY * scaleY;

            PointF ptObj = getPointFField(updateInfo, "point");
            if (ptObj != null) {
                ptObj.set(tx, ty);
            }
            setField(updateInfo, "scale", Float.valueOf(scaleX));
            sActiveFrame.set(new ActiveFrame(updateInfo, scaleX, scaleY, tx, ty));

            float maxRadius = Math.min(startCropW, curCropH) * 0.48f;
            float cardRadius = Math.min(maxRadius, (22f * density) / Math.max(scaleX, 0.12f));
            float pillRadius = Math.min(maxRadius, (pillH * 0.54f) / Math.max(scaleX, 0.08f));
            float newCorner = lerp(lerp(state.startCorner, cardRadius, cardCropBlend), pillRadius, pillCropBlend);
            setField(updateInfo, "cornerRadius", Float.valueOf(newCorner));

            float targetAlpha = (t < fadeStart)
                    ? 1f
                    : clamp(1f - (t - fadeStart) / Math.max(0.05f, 1f - fadeStart), 0f, 1f);
            setField(updateInfo, "alpha", Float.valueOf(targetAlpha));

            if (!state.bounceSent && t >= bounceThreshold) {
                state.bounceSent = true;
                float normX = screenW > 0 ? clamp(state.startCx / (float) screenW, 0.1f, 0.9f) : 0.5f;
                fireIslandBounce(ctx, state.style, normX);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void suppressContainerOverlay(Object player) {
        try {
            Object outputData = getField(player, "outputData");
            if (outputData != null) {
                Float zero = Float.valueOf(0f);
                setField(outputData, "fgAlpha", zero);
                setField(outputData, "bgAlpha", zero);
                setField(outputData, "containerAlpha", zero);
            }
            Object cv = invokeNoArg(player, "getContainerView");
            if (cv instanceof View v) {
                v.setAlpha(0f);
            }
            Object cwv = getField(player, "containerWidgetView");
            if (cwv instanceof View v) {
                v.setAlpha(0f);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void fireIslandBounce(Context ctx, int style, float normX) {
        try {
            Intent bounce = new Intent(ACTION_ISLAND_BOUNCE);
            bounce.setPackage("com.android.systemui");
            bounce.putExtra("style", style);
            bounce.putExtra("normX", normX);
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
            String rawPrefs = Settings.Secure.getString(
                    ctx.getContentResolver(), "unica_dynamicx_prefs");
            if (rawPrefs != null && !rawPrefs.isEmpty()) {
                JSONObject obj = new JSONObject(rawPrefs);
                String st = obj.optString("close_anim_style", "fluid");
                if ("float".equals(st)) {
                    sCloseStyle = STYLE_FLOAT;
                } else if ("vortex".equals(st)) {
                    sCloseStyle = STYLE_VORTEX;
                } else {
                    sCloseStyle = STYLE_FLUID;
                }
            }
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
