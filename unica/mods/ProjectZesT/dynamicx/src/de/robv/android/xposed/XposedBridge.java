package de.robv.android.xposed;

import android.os.Message;
import android.view.MotionEvent;
import android.util.Log;
import java.lang.reflect.Constructor;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;

public final class XposedBridge {
    private static final String TAG = "ZestXposedBridge";
    private static final ConcurrentHashMap<String, CopyOnWriteArrayList<XC_MethodHook>> HOOKS =
            new ConcurrentHashMap<>();
    private static volatile boolean sCcResolved;
    private static volatile Method sCcRegisterMethod;
    private static volatile Method sCcRegisterCtor;

    private XposedBridge() {}

    private static void ensureCcBridge() {
        if (sCcResolved) return;
        sCcResolved = true;
        try {
            Class<?> nb = Class.forName("dev.flexy.controlcenter.NativeBridge");
            sCcRegisterMethod = nb.getMethod(
                    "registerMethodHook", Class.class, String.class, XC_MethodHook.class);
            sCcRegisterCtor = nb.getMethod(
                    "registerCtorHook", Class.class, XC_MethodHook.class);
        } catch (Throwable ignored) {
        }
    }

    public static void log(String text) {
        Log.i(TAG, String.valueOf(text));
    }

    public static void log(Throwable t) {
        Log.e(TAG, "XposedBridge", t);
    }

    public static Set<XC_MethodHook.Unhook> hookAllMethods(
            Class<?> hookClass, String methodName, XC_MethodHook callback) {
        if (hookClass == null || methodName == null || callback == null) {
            return Collections.emptySet();
        }
        String key = hookClass.getName() + "#" + methodName;
        register(key, callback);
        ensureCcBridge();
        if (sCcRegisterMethod != null) {
            try {
                sCcRegisterMethod.invoke(null, hookClass, methodName, callback);
            } catch (Throwable ignored) {
            }
        }
        Set<XC_MethodHook.Unhook> set = new HashSet<>(1);
        set.add(callback.new Unhook(key, callback));
        return set;
    }

    public static Set<XC_MethodHook.Unhook> hookAllConstructors(
            Class<?> hookClass, XC_MethodHook callback) {
        if (hookClass == null || callback == null) {
            return Collections.emptySet();
        }
        String key = hookClass.getName() + "#<init>";
        register(key, callback);
        ensureCcBridge();
        if (sCcRegisterCtor != null) {
            try {
                sCcRegisterCtor.invoke(null, hookClass, callback);
            } catch (Throwable ignored) {
            }
        }
        Set<XC_MethodHook.Unhook> set = new HashSet<>(1);
        set.add(callback.new Unhook(key, callback));
        return set;
    }

    public static Object invokeOriginalMethod(Member method, Object thisObject, Object[] args)
            throws Throwable {
        if (thisObject != null && args != null && args.length == 1 && args[0] instanceof Message) {
            try {
                Method m = thisObject.getClass().getDeclaredMethod(
                        "nativeOriginal_handleMessage", Message.class);
                m.setAccessible(true);
                return m.invoke(thisObject, args[0]);
            } catch (NoSuchMethodException ignored) {
            }
        }
        if (thisObject != null && args != null && args.length == 1 && args[0] instanceof MotionEvent) {
            if (method instanceof Method) {
                try {
                    Method m = thisObject.getClass().getDeclaredMethod(
                            "nativeOriginal_" + ((Method) method).getName(), MotionEvent.class);
                    m.setAccessible(true);
                    return m.invoke(thisObject, args[0]);
                } catch (NoSuchMethodException ignored) {
                }
            }
            String[] touchNames = {
                "nativeOriginal_dispatchTouchEvent",
                "nativeOriginal_onInterceptTouchEvent",
                "nativeOriginal_onTouchEvent"
            };
            for (String n : touchNames) {
                try {
                    Method m = thisObject.getClass().getDeclaredMethod(n, MotionEvent.class);
                    m.setAccessible(true);
                    return m.invoke(thisObject, args[0]);
                } catch (NoSuchMethodException ignored) {
                }
            }
        }
        if (method instanceof Method) {
            Method m = (Method) method;
            m.setAccessible(true);
            return m.invoke(thisObject, args);
        }
        return null;
    }

    public static XC_MethodHook.Unhook hookMethod(Member hookMethod, XC_MethodHook callback) {
        if (hookMethod == null || callback == null) {
            return null;
        }
        String name = (hookMethod instanceof Constructor) ? "<init>" : hookMethod.getName();
        String key = hookMethod.getDeclaringClass().getName() + "#" + name;
        register(key, callback);
        return callback.new Unhook(key, callback);
    }

    private static void register(String key, XC_MethodHook callback) {
        CopyOnWriteArrayList<XC_MethodHook> list = HOOKS.get(key);
        if (list == null) {
            CopyOnWriteArrayList<XC_MethodHook> created = new CopyOnWriteArrayList<>();
            CopyOnWriteArrayList<XC_MethodHook> existing = HOOKS.putIfAbsent(key, created);
            list = existing != null ? existing : created;
        }
        list.add(callback);
    }

    static void unhook(String key, XC_MethodHook callback) {
        CopyOnWriteArrayList<XC_MethodHook> list = HOOKS.get(key);
        if (list != null) {
            list.remove(callback);
        }
    }

    public static XC_MethodHook.MethodHookParam dispatchBefore(
            String key, Object thisObj, Object... args) {
        List<XC_MethodHook> list = HOOKS.get(key);
        if (list == null || list.isEmpty()) return null;
        XC_MethodHook.MethodHookParam param = new XC_MethodHook.MethodHookParam();
        param.thisObject = thisObj;
        param.args = args != null ? args : new Object[0];
        for (XC_MethodHook hook : list) {
            try {
                hook.beforeHookedMethod(param);
            } catch (Throwable t) {
                Log.w(TAG, "beforeHookedMethod failed for " + key, t);
            }
        }
        return param;
    }

    public static Object dispatchAfter(
            String key, XC_MethodHook.MethodHookParam param, Object result) {
        List<XC_MethodHook> list = HOOKS.get(key);
        if (list == null || list.isEmpty()) return result;
        if (param == null) {
            param = new XC_MethodHook.MethodHookParam();
            param.args = new Object[0];
        }
        if (!param.returnEarly) {
            param.result = result;
        }
        for (XC_MethodHook hook : list) {
            try {
                hook.afterHookedMethod(param);
            } catch (Throwable t) {
                Log.w(TAG, "afterHookedMethod failed for " + key, t);
            }
        }
        return param.result;
    }

    public static void dispatchAfterVoid(String key, Object thisObj, Object... args) {
        List<XC_MethodHook> list = HOOKS.get(key);
        if (list == null || list.isEmpty()) return;
        XC_MethodHook.MethodHookParam param = new XC_MethodHook.MethodHookParam();
        param.thisObject = thisObj;
        param.args = args != null ? args : new Object[0];
        for (XC_MethodHook hook : list) {
            try {
                hook.afterHookedMethod(param);
            } catch (Throwable t) {
                Log.w(TAG, "afterHookedMethod failed for " + key, t);
            }
        }
    }
}
