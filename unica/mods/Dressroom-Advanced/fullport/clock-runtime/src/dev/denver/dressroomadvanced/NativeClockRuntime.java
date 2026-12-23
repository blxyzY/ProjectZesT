package dev.denver.dressroomadvanced;

import android.database.ContentObserver;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;



import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;

public final class NativeClockRuntime {
    private static final NativeClockRuntime INSTANCE = new NativeClockRuntime(DressroomModule.get());
    private final DressroomModule module;
    private boolean unlockObserved;
    private final List<WeakReference<View>> clocks = new ArrayList<>();
    private final Set<View> effects = Collections.newSetFromMap(new WeakHashMap<>());
    private final java.util.Map<View, Bundle> profiles =
            Collections.synchronizedMap(new WeakHashMap<>());
    private final ThreadLocal<Boolean> manual = ThreadLocal.withInitial(() -> false);
    private final Set<View> restoringFont = Collections.newSetFromMap(new WeakHashMap<>());
    private final Set<View> mediaReturnStarted = Collections.newSetFromMap(new WeakHashMap<>());
    private final Set<View> mediaRestorePending = Collections.newSetFromMap(new WeakHashMap<>());
    private final java.util.Map<View, Integer> settingsRetries = new WeakHashMap<>();
    private final java.util.Map<View, Integer> fontRetries = new WeakHashMap<>();
    private final java.util.Map<View, float[]> clockTransforms =
            Collections.synchronizedMap(new WeakHashMap<>());
    private final Set<View> transformListeners = Collections.newSetFromMap(new WeakHashMap<>());
    private final Handler main = new Handler(Looper.getMainLooper());
    private static final java.util.concurrent.atomic.AtomicBoolean observing =
            new java.util.concurrent.atomic.AtomicBoolean();
    public static volatile boolean sLiquidGlassClockEnabled = false;
    private static volatile long sLiquidReadAtMs = 0L;

    static boolean readGlobalLiquidGlass(android.content.Context context) {
        if (context == null) return sLiquidGlassClockEnabled;
        long now = android.os.SystemClock.uptimeMillis();
        if (sLiquidReadAtMs != 0L && (now - sLiquidReadAtMs) < 3000L) {
            return sLiquidGlassClockEnabled;
        }
        try {
            Bundle res = context.getContentResolver().call(
                    SettingsProvider.URI, "readGlobalLiquidGlass", null, null);
            if (res != null && res.containsKey("liquidGlassClock")) {
                sLiquidGlassClockEnabled = res.getBoolean("liquidGlassClock", false);
                sLiquidReadAtMs = now;
            }
        } catch (Throwable ignored) {
        }
        return sLiquidGlassClockEnabled;
    }

    NativeClockRuntime(DressroomModule module) {
        this.module = module;
        ScreenIdentity.observe(() -> main.post(() -> {
            MediaDepthTransition.screenChanged();
            MediaFullscreenExtras.screenChanged();
            for (View clock : new java.util.ArrayList<>(mediaRestorePending)) finishMediaReturn(clock);
            mediaReturnStarted.clear();
            RuntimeClockData.invalidate();
            module.widgetEngine.invalidate();
            clocks.removeIf(ref -> ref.get() == null);
            for (WeakReference<View> ref : clocks) {
                View clock = ref.get();
                if (clock != null && clock.isAttachedToWindow()) {
                    apply(clock);
                    applyBlur(clock);
                    DateEffects.apply(clock);
                }
            }
        }));
    }


    public static Bundle profile(View clock) {
        Bundle editor=DressroomModule.get().fontSettings(clock);
        if(editor!=null) return editor;
        try { Object font=ClockBinding.of(clock).font(clock); return font==null?null:INSTANCE.read(clock,font); }
        catch(Exception ignored) { return null; }
    }
    public static void attached(View clock) {
        if (DepthEffects.isEditorClock(clock)) { DressroomModule.get().nativeRendererBound(clock); return; }
        try { INSTANCE.track(clock); DateEffects.attach(INSTANCE.module,clock); INSTANCE.apply(clock); INSTANCE.applyBlur(clock); }
        catch(Exception failure) { DressroomModule.note("Native clock attachment",failure); }
    }
    public static void changed(View clock) {
        if(DepthEffects.isEditorClock(clock)) { DressroomModule.get().nativeRendererBound(clock); return; }
        INSTANCE.apply(clock); INSTANCE.applyBlur(clock); DateEffects.nativeChanged(clock);
    }
    private static final ClassValue<java.lang.reflect.Method> stretchPredicates=new ClassValue<>() {
        @Override protected java.lang.reflect.Method computeValue(Class<?> font) {
            try {return Class.forName("aod.rl2",false,font.getClassLoader()).getDeclaredMethod("w",int.class);}
            catch(ReflectiveOperationException failure){throw new IllegalStateException("Samsung stretch predicate changed",failure);}
        }
    };
    static boolean nativeStretchFont(Object font,int id) {
        try{return Boolean.TRUE.equals(stretchPredicates.get(font.getClass()).invoke(null,id));}catch(Exception ignored){return false;}
    }
    /** Samsung capability, rather than a nonempty/stale saved height list, owns eligibility. */
    static boolean nativeStretchFont(Object font) {
        if (font == null) return false;
        try { return nativeStretchFont(font, ((Number) Reflect.call(font, "getFontType")).intValue()); }
        catch (Exception | LinkageError unavailable) { return false; }
    }

    private static List<Float> savedHeights(Bundle settings, Object font) {
        // Stretch clock removed; preserve Samsung's native clock font & weight.
        return null;
    }

    public static Object lockFont(android.content.Context context,Object original) {
        // One UI 9 DressRoom saves clock font (including Monotype/FlipFont APKs and
        // Tipis/Tebal weight) to LockProfileV3, not legacy LockClockSettingData.
        // Reading legacy LockClockSettingData returned defaults (0, "", -1, -1) and
        // wiped LockProfileV3's saved fontPath and fontWeight immediately on apply.
        return original;
    }
    public static Object font(View clock,Object requested) {
        try {
            if("AOD".equals(String.valueOf(Reflect.call(clock,"getCategory")))) requested=lockFont(clock.getContext(),requested);
            Bundle settings=DepthEffects.isEditorClock(clock)?DressroomModule.get().fontSettings(clock):INSTANCE.read(clock,requested);
            if(settings==null) INSTANCE.profiles.remove(clock); else INSTANCE.profiles.put(clock,settings);
            VariableFonts.configure(INSTANCE.module,clock,settings); VariableFonts.forget(clock);
            return SavedStretch.font(requested,savedHeights(settings,requested));
        } catch(Exception failure) { return requested; }
    }
    public static List<Float> normalized(View clock,Object requested,List<Float> normalized) {
        try {
            if(DepthEffects.isEditorClock(clock)&&DressroomModule.get().nativeManual(clock)) {
                if(nativeStretchFont(requested) && FontAxisSettings.nativeStretch(DressroomModule.get().fontSettings(clock))) return (List<Float>)Reflect.call(requested,"getFontHeights");
            }
            List<Float> saved=savedHeights(INSTANCE.read(clock,requested),requested);return saved==null?normalized:saved;
        }
        catch(Exception ignored) { return normalized; }
    }
    public static int stretchable(View clock,List<?> values) {
        Bundle saved=profile(clock);
        try { if(savedHeights(saved,ClockBinding.of(clock).font(clock))==null) return -1; }
        catch(ReflectiveOperationException | RuntimeException unavailable) { return -1; }
        if(values==null || values.isEmpty()) return 0;
        for(Object value:values) if(!(value instanceof Number n)||!Float.isFinite(n.floatValue())||n.floatValue()<=0) return 0;
        return 1;
    }
    public static android.graphics.Typeface fixed(View clock,android.graphics.Typeface original,android.widget.TextView[] views) { return VariableFonts.nativeFixed(clock,original,views); }
    public static void fixedDone(android.widget.TextView[] views,android.graphics.Typeface typeface) { VariableFonts.nativeApplied(views,typeface); }
    public static boolean variable(View clock,android.widget.TextView[] views) { return VariableFonts.nativeVariable(clock,views); }
    public static Object render(View clock,Object requested) { return VariableFonts.nativeRender(clock,requested); }
    public static android.graphics.Typeface typeface(View clock,android.graphics.Typeface original) { return VariableFonts.nativeTypeface(clock,original); }
    public static void date(View clock) { DateEffects.nativeChanged(clock); }
    public static void effect(View view,android.graphics.RenderEffect original) { view.setRenderEffect(ShadowEffects.nativeEffect(view,original)); }
    public static void drawn(View view) { ClockBlurSync.drawn(view); }
    public static void mediaBefore(View clock,boolean expanded) {
        try {
            boolean was=ClockTransitionBinding.of(clock).mediaExpanded.getBoolean(clock);
            if(was&&!expanded) { INSTANCE.mediaRestorePending.add(clock); AodStretchExtras.mediaReturn(clock,true); BlurEffects.discardOutline(clock); }
            if(expanded) { ClockBlurSync.cancel(clock); INSTANCE.finishMediaReturn(clock); }
        }catch(Exception ignored){}
    }
    public static void mediaAfter(View clock,boolean expanded) {
        MediaDepthTransition.update(clock,expanded);
        if(!expanded&&INSTANCE.mediaRestorePending.contains(clock)) clock.postOnAnimation(()->INSTANCE.restoreAfterMedia(clock));
    }
    public static Object transitionBegin(View clock) { return AodStretchExtras.begin(clock); }
    public static void transitionEnd(View clock,Object token) { AodStretchExtras.end(clock,token); }
    public static Boolean sdkStretch(android.content.Context context,Object font,Boolean original) {
        try {int id=((Number)Reflect.call(font,"getFontType")).intValue();java.util.List<?> heights=(java.util.List<?>)Reflect.call(font,"getFontHeights");return nativeStretchFont(font,id)&&heights!=null&&!heights.isEmpty();}catch(Exception ignored){return original;}
    }
    public static boolean blurForced(View clock) {return BlurEffects.force(clock);}
    public static boolean blurStable(Object strategy) {return BlurEffects.stable(strategy);}
    public static Object blurTone(Object manager) {return BlurEffects.tone(manager);}
    public static boolean blurDefer(Object manager,int color,int retry,boolean force) {return BlurEffects.defer(manager,color,retry,force);}
    public static void blurBegin(Object strategy) { BlurEffects.nativeBegin(strategy); }
    public static void blurEnd() { BlurEffects.nativeEnd(); }
    public static int radius(int nativeRadius) { return BlurEffects.nativeRadius(nativeRadius); }
    public static float visibility(Object manager,float nativeVisibility) { return BlurEffects.nativeVisibility(manager,nativeVisibility); }

    private void applyBlur(View view) {
        if (!ClockBinding.of(view).legacy) BlurEffects.apply(view);
    }

    private Bundle read(View view, Object font) {
        try {
            String category = String.valueOf(Reflect.call(view, "getCategory"));
            if (!category.equals("LOCK_SCREEN") && !category.equals("AOD")) return null;
            if (!ScreenIdentity.supported() && view.getDisplay() != null && view.getDisplay().getDisplayId() != 0) return null;
            if (SettingsBridge.wallpaperId(view.getContext()) < 0)
                throw new IllegalStateException("Wallpaper identity is not ready");
            Bundle query = new Bundle();
            query.putInt("type", ((Number) Reflect.call(view, "getClockType")).intValue());
            query.putInt("font", ((Number) Reflect.call(font, "getFontType")).intValue());
            try {
                Object path = Reflect.call(font, "getFontPath");
                if (path instanceof String && !((String) path).isEmpty())
                    query.putString("fontPath", (String) path);
            } catch (Exception ignored) {
            }
            return SettingsBridge.read(view.getContext(), query);
        } catch (Exception e) {
            throw new IllegalStateException("Runtime settings temporarily unavailable", e);
        }
    }

    private Bundle read(View view, int font) {
        try {
            String category = String.valueOf(Reflect.call(view, "getCategory"));
            if (!category.equals("LOCK_SCREEN") && !category.equals("AOD")) return null;
            if (!ScreenIdentity.supported() && view.getDisplay() != null && view.getDisplay().getDisplayId() != 0) return null;
            if (SettingsBridge.wallpaperId(view.getContext()) < 0)
                throw new IllegalStateException("Wallpaper identity is not ready");
            Bundle query = new Bundle();
            query.putInt("type", ((Number) Reflect.call(view, "getClockType")).intValue());
            query.putInt("font", font);
            return SettingsBridge.read(view.getContext(), query);
        } catch (Exception e) {
            throw new IllegalStateException("Runtime settings temporarily unavailable", e);
        }
    }

    private void restoreAfterMedia(View clock) {
        try {
            if (!mediaRestorePending.contains(clock)) return;
            if (!clock.isAttachedToWindow()) return;
            Object controller = ClockTransitionBinding.of(clock).controller.get(clock);
            if (Boolean.TRUE.equals(Reflect.field(controller, "h"))) {
                finishMediaReturn(clock);
                return;
            }
            boolean dozing = Boolean.TRUE.equals(Reflect.field(controller, "d"));
            if (dozing && !RuntimeExtras.enabled(clock.getContext(), "keepStretch")) return;
            Bundle profile = profiles.get(clock);
            if (profile == null
                    || !FontAxisSettings.nativeStretch(profile)
                    || (!profile.getBoolean("manual") && !profile.getBoolean("depthEnabled"))) {
                finishMediaReturn(clock);
                return;
            }
            Object original = ClockBinding.of(clock).font(clock);
            List<Float> heights = savedHeights(profile, original);
            if (original == null || heights == null) {
                finishMediaReturn(clock);
                return;
            }
            Object restored = SavedStretch.font(original, heights);
            if (restored != original) Reflect.call(clock, "setFontType", restored);
            if (!dozing) {
                android.animation.Animator animation =
                        (android.animation.Animator) Reflect.field(controller, "i");
                if (animation != null && animation.isStarted()) mediaReturnStarted.add(clock);
                if (mediaReturnStarted.add(clock)) {
                    ClockTransitionBinding.of(clock).transition.invoke(clock, 0f, false);
                    animation = (android.animation.Animator) Reflect.field(controller, "i");
                }
                WeakReference<View> reference = new WeakReference<>(clock);
                if (MediaReturnCompletion.await(
                        clock,
                        animation,
                        () -> {
                            View view = reference.get();
                            if (view != null) view.postOnAnimation(() -> restoreAfterMedia(view));
                        })) return;
            }
            ClockBinding.of(clock).render(clock, restored);
            Reflect.call(clock, "refresh");
            clock.requestLayout();
            finishMediaReturn(clock);
        } catch (Exception error) {
            finishMediaReturn(clock);
            module.report("Manual media-exit restore unavailable", error);
        }
    }

    private void finishMediaReturn(View clock) {
        mediaRestorePending.remove(clock);
        mediaReturnStarted.remove(clock);
        MediaReturnCompletion.cancel(clock);
        AodStretchExtras.mediaReturn(clock, false);
    }

    private void apply(View view) {
        boolean providerReady = false;
        try {
            Object clockFont = ClockBinding.of(view).font(view);
            Bundle settings =
                    clockFont != null
                            ? read(view, clockFont)
                            : read(view, ClockBinding.of(view).fontId(view));
            providerReady = true;
            VariableFonts.configure(module, view, settings);
            if (settings != null) settingsRetries.remove(view);
            if (settings == null && ClockBinding.of(view).fontId(view) == 0) {
                Bundle previous = profiles.get(view);
                if (previous != null
                        && previous.getInt("wallpaperId", -1)
                                == SettingsBridge.wallpaperId(view.getContext())
                        && previous.getInt(LayoutOrientation.FIELD)
                                == LayoutOrientation.current(view.getContext()))
                    settings = previous;
            }
            if (settings == null) {
                profiles.remove(view);
                if (effects.remove(view)) ShadowEffects.apply(view, false, 0, 0, 0, 0);
                boolean globalLiquid = readGlobalLiquidGlass(view.getContext());
                previewLiquidClock(view, globalLiquid);
                DepthEffects.apply(view, false, null);
                DepthEffects.applyDigits(view, false, null);
                settingsRetries.remove(view);
                return;
            }
            profiles.put(view, settings);
            if (FontAxisSettings.nativeStretch(settings)
                    && (settings.getBoolean("manual") || settings.getBoolean("depthEnabled"))
                    && settings.getFloatArray("manualHeights") != null
                    && restoringFont.add(view)) {
                try {
                    Object current = ClockBinding.of(view).font(view);
                    if (current != null) {
                        java.util.List<Float> heights =
                                savedHeights(settings, current);
                        Object restored = SavedStretch.font(current, heights);
                        if (restored != current) Reflect.call(view, "setFontType", restored);
                        fontRetries.remove(view);
                    } else if (fontRetries.getOrDefault(view, 0) < 4 && view.isAttachedToWindow()) {
                        int attempt = fontRetries.getOrDefault(view, 0);
                        fontRetries.put(view, attempt + 1);
                        WeakReference<View> reference = new WeakReference<>(view);
                        main.postDelayed(
                                () -> {
                                    View clock = reference.get();
                                    if (clock != null && clock.isAttachedToWindow()) apply(clock);
                                },
                                250L << attempt);
                    }
                } catch (Exception error) {
                    module.report("Saved runtime stretch restore unavailable", error);
                } finally {
                    restoringFont.remove(view);
                }
            }
            boolean wantLiquid = settings.getBoolean("liquidGlassClock", readGlobalLiquidGlass(view.getContext()));
            sLiquidGlassClockEnabled = wantLiquid;
            boolean isLockScreen = false;
            try {
                String cat = String.valueOf(Reflect.call(view, "getCategory"));
                isLockScreen = "LOCK_SCREEN".equals(cat);
                if (isLockScreen) {
                    // Restore saved Clock size if Samsung reset it after apply/reboot
                    float savedScale = settings.getFloat("clockScale", Float.NaN);
                    if (Float.isFinite(savedScale) && savedScale >= 0.5f && savedScale <= 2.5f) {
                        try {
                            float curScale = ((Number) Reflect.call(view, "getScale")).floatValue();
                            if (!Float.isFinite(curScale) || Math.abs(curScale - savedScale) > 0.01f) {
                                Reflect.call(view, "setScale", savedScale);
                            }
                        } catch (Exception ignored) {
                        }
                    }
                    if (transformListeners.add(view)) {
                        view.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> {
                            Bundle curP = profiles.get(v);
                            boolean want = curP != null
                                    ? curP.getBoolean("liquidGlassClock", sLiquidGlassClockEnabled)
                                    : sLiquidGlassClockEnabled;
                            if (want) {
                                applyLockscreenLiquidClock(v);
                            } else {
                                clearLockscreenLiquidClock(v);
                            }
                        });
                    }
                }
            } catch (Exception ignored) {
            }
            float scale = ((Number) Reflect.call(view, "getScale")).floatValue();
            if (!Float.isFinite(scale) || scale <= 0) scale = 1f;
            ShadowEffects.apply(
                    view,
                    settings.getBoolean("enabled"),
                    settings.getFloat("radius") / scale,
                    settings.getFloat("dx") / scale,
                    settings.getFloat("dy") / scale,
                    settings.getInt("color"));
            if (isLockScreen && wantLiquid) {
                previewLiquidClock(view, true);
            } else {
                clearLockscreenLiquidClock(view);
            }
            if (DepthBinding.provider(view)) {
                DepthEffects.apply(
                        view,
                        settings.getBoolean("depthEnabled"),
                        settings.getByteArray("depthMask"));
                DepthEffects.applyDigits(
                        view,
                        settings.getBoolean("depthEnabled"),
                        settings.getByteArray("depthMask"));
            }
            effects.add(view);
            ClockBinding.of(view).refreshAppearance(view);
            if (VariableFonts.needsRefresh(view, settings)) {
                Object font = ClockBinding.of(view).font(view);
                if (font != null) {
                    ClockBinding.of(view).render(view, font);
                    view.requestLayout();
                }
            }
            view.invalidate();
        } catch (Exception e) {
            module.report("Runtime settings apply deferred", e);
            int attempt = settingsRetries.getOrDefault(view, 0);
            if (!providerReady && attempt < 3 && view.isAttachedToWindow()) {
                settingsRetries.put(view, attempt + 1);
                WeakReference<View> reference = new WeakReference<>(view);
                main.postDelayed(
                        () -> {
                            View clock = reference.get();
                            if (clock != null && clock.isAttachedToWindow()) apply(clock);
                        },
                        Math.min(1500L, 250L << attempt));
            }
        }
    }

    private static final String LIQUID_GLASS_CLOCK_AGSL =
            "uniform shader content;\n"
            + "uniform float2 resolution;\n"
            + "half4 main(float2 p) {\n"
            + "    half4 c = content.eval(p);\n"
            + "    if (c.a <= 0.005) return half4(0.0);\n"
            + "    float r1 = clamp(min(resolution.x, resolution.y) * 0.014, 2.0, 4.5);\n"
            + "    float r2 = r1 * 2.2;\n"
            + "    float in1 = (content.eval(p + float2(-r1, 0.0)).a + content.eval(p + float2(r1, 0.0)).a\n"
            + "               + content.eval(p + float2(0.0, -r1)).a + content.eval(p + float2(0.0, r1)).a) * 0.25;\n"
            + "    float in2 = (content.eval(p + float2(-r2, -r2)).a + content.eval(p + float2(r2, -r2)).a\n"
            + "               + content.eval(p + float2(-r2, r2)).a + content.eval(p + float2(r2, r2)).a) * 0.25;\n"
            + "    float innerFrost = clamp(1.0 - (in1 * 0.55 + in2 * 0.45), 0.0, 1.0);\n"
            + "    float v = clamp(p.y / max(resolution.y, 1.0), 0.0, 1.0);\n"
            + "    float botGlow = smoothstep(0.60, 1.0, v);\n"
            + "    float topSheen = smoothstep(0.32, 0.0, v) * 0.14;\n"
            + "    float3 bodyCol = mix(float3(0.76, 0.79, 0.83), float3(0.86, 0.92, 0.99), botGlow);\n"
            + "    float3 frostCol = clamp(bodyCol + float3(topSheen + innerFrost * 0.16 + botGlow * 0.10), 0.0, 1.0);\n"
            + "    float a = c.a * clamp(0.62 + 0.18 * innerFrost + 0.14 * botGlow, 0.0, 0.90);\n"
            + "    return half4(half3(frostCol * a), half(a));\n"
            + "}\n";

    private static final class CachedLiquid {
        final int w;
        final int h;
        final android.graphics.RenderEffect effect;

        CachedLiquid(int w, int h, android.graphics.RenderEffect effect) {
            this.w = w;
            this.h = h;
            this.effect = effect;
        }
    }

    private static final java.util.Map<View, CachedLiquid> sLiquidClockCache =
            Collections.synchronizedMap(new WeakHashMap<>());

    private static View resolveClockDigitsTarget(View root) {
        if (root == null) return null;
        if (root instanceof android.view.ViewGroup vg) {
            View found = findByEntryName(vg, "common_time_area_container");
            if (found != null && found.getVisibility() == View.VISIBLE
                    && found.getWidth() > 0 && found.getHeight() > 0) {
                return found;
            }
            found = findByEntryName(vg, "common_stretch_time_area");
            if (found != null && found.getVisibility() == View.VISIBLE
                    && found.getWidth() > 0 && found.getHeight() > 0) {
                return found;
            }
        }
        return root;
    }

    private static View findByEntryName(android.view.ViewGroup vg, String targetName) {
        int count = vg.getChildCount();
        for (int i = 0; i < count; i++) {
            View c = vg.getChildAt(i);
            int id = c.getId();
            if (id != View.NO_ID) {
                try {
                    if (targetName.equals(c.getResources().getResourceEntryName(id))) {
                        return c;
                    }
                } catch (Throwable ignored) {
                }
            }
            if (c instanceof android.view.ViewGroup childVg) {
                View r = findByEntryName(childVg, targetName);
                if (r != null) return r;
            }
        }
        return null;
    }

    static void clearLockscreenLiquidClock(View root) {
        if (root == null) return;
        sLiquidClockCache.remove(root);
        View target = resolveClockDigitsTarget(root);
        if (target != null && target != root) {
            sLiquidClockCache.remove(target);
        }
        try {
            if (android.os.Build.VERSION.SDK_INT >= 31) {
                ShadowEffects.setLiquidEffect(root, null);
                if (target != null && target != root) {
                    ShadowEffects.setLiquidEffect(target, null);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    static void previewLiquidClock(View root, boolean enabled) {
        if (root == null) return;
        if (!enabled) {
            clearLockscreenLiquidClock(root);
            return;
        }
        if (root.getWidth() > 0 && root.getHeight() > 0) {
            applyLockscreenLiquidClock(root);
        } else {
            root.post(() -> {
                if (root.isAttachedToWindow()) applyLockscreenLiquidClock(root);
            });
        }
    }

    static void applyLockscreenLiquidClock(View root) {
        if (root == null) return;
        try {
            if (android.os.Build.VERSION.SDK_INT >= 33 && root.getWidth() > 0 && root.getHeight() > 0) {
                View target = resolveClockDigitsTarget(root);
                if (target != root) {
                    ShadowEffects.setLiquidEffect(root, null);
                }
                int w = target.getWidth();
                int h = target.getHeight();
                if (w <= 0 || h <= 0) {
                    target = root;
                    w = root.getWidth();
                    h = root.getHeight();
                }
                CachedLiquid cached = sLiquidClockCache.get(target);
                android.graphics.RenderEffect effect;
                if (cached != null && cached.w == w && cached.h == h) {
                    effect = cached.effect;
                } else {
                    android.graphics.RuntimeShader shader =
                            new android.graphics.RuntimeShader(LIQUID_GLASS_CLOCK_AGSL);
                    shader.setFloatUniform("resolution", (float) w, (float) h);
                    effect = android.graphics.RenderEffect.createRuntimeShaderEffect(shader, "content");
                    sLiquidClockCache.put(target, new CachedLiquid(w, h, effect));
                }
                ShadowEffects.setLiquidEffect(target, effect);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void applyClockTransform(View view, float ratioX, float ratioY) {
        if (view == null) return;
        if (view.getWidth() > 0) view.setPivotX(view.getWidth() * 0.5f);
        view.setPivotY(0f);
        if (Math.abs(view.getScaleX() - ratioX) > 0.002f) view.setScaleX(ratioX);
        if (Math.abs(view.getScaleY() - ratioY) > 0.002f) view.setScaleY(ratioY);
        if (ratioX > 1.01f || ratioY > 1.01f) {
            android.view.ViewParent p = view.getParent();
            for (int depth = 0; depth < 3 && p instanceof android.view.ViewGroup vg; depth++) {
                vg.setClipChildren(false);
                vg.setClipToPadding(false);
                p = vg.getParent();
            }
        }
    }

    private void track(View view) {
        if(!unlockObserved) {
            android.content.Context app=view.getContext().getApplicationContext();if(app==null)app=view.getContext();
            android.content.IntentFilter unlockFilter = new android.content.IntentFilter();
            unlockFilter.addAction(android.content.Intent.ACTION_USER_UNLOCKED);
            unlockFilter.addAction(android.content.Intent.ACTION_USER_PRESENT);
            unlockFilter.addAction(android.content.Intent.ACTION_BOOT_COMPLETED);
            app.registerReceiver(new android.content.BroadcastReceiver(){
                @Override public void onReceive(android.content.Context context,android.content.Intent intent) {
                    if(intent==null)return;
                    main.post(()->{
                        RuntimeClockData.invalidate();NativeWidgets.profileChanged();RuntimeExtras.userUnlocked();
                        clocks.removeIf(reference->reference.get()==null);
                        for(WeakReference<View> reference:clocks){View clock=reference.get();if(clock!=null&&clock.isAttachedToWindow()){apply(clock);applyBlur(clock);DateEffects.apply(clock);}}
                    });
                }
            },unlockFilter,android.content.Context.RECEIVER_EXPORTED);
            unlockObserved=true;
        }

        if (!ClockBinding.of(view).legacy) MediaClockContrast.track(view);
        clocks.removeIf(reference -> reference.get() == null);
        for (WeakReference<View> ref : clocks) if (ref.get() == view) return;
        clocks.add(new WeakReference<>(view));
        view.addOnLayoutChangeListener(
                (clock, l, t, r, b, oldL, oldT, oldR, oldB) -> {
                    Bundle profile = profiles.get(clock);
                    if (profile == null
                            || profile.getInt(LayoutOrientation.FIELD)
                                    != LayoutOrientation.current(clock.getContext())
                            || ScreenIdentity.value(profile) != ScreenIdentity.current()) {
                        apply(clock);
                        applyBlur(clock);
                        DateEffects.apply(clock);
                        profile = profiles.get(clock);
                    }
                    if (profile != null && DepthBinding.provider(clock)) {
                        boolean depthOn = profile.getBoolean("depthEnabled");
                        byte[] mask = profile.getByteArray("depthMask");
                        DepthEffects.apply(clock, depthOn, mask);
                        DepthEffects.applyDigits(clock, depthOn, mask);
                    }
                });
        if (!observing.compareAndSet(false, true)) return;
        view.getContext()
                .getContentResolver()
                .registerContentObserver(
                        SettingsProvider.URI,
                        false,
                        new ContentObserver(new Handler(Looper.getMainLooper())) {
                            @Override
                            public void onChange(boolean selfChange) {
                                sLiquidReadAtMs = 0L;
                                RuntimeClockData.invalidate();
                                clocks.removeIf(ref -> ref.get() == null);
                                for (WeakReference<View> ref : clocks) {
                                    View clock = ref.get();
                                    if (clock != null && clock.isAttachedToWindow()) {
                                        apply(clock);
                                        applyBlur(clock);
                                        DateEffects.apply(clock);
                                    }
                                }
                            }
                        });
    }
}
