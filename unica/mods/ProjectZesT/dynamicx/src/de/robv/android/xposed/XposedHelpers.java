package de.robv.android.xposed;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class XposedHelpers {
    private XposedHelpers() {}

    public static Class<?> findClassIfExists(String className, ClassLoader classLoader) {
        if (className == null) return null;
        try {
            ClassLoader cl = classLoader != null ? classLoader : XposedHelpers.class.getClassLoader();
            return Class.forName(className, false, cl);
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static Field findFieldIfExists(Class<?> clazz, String fieldName) {
        if (clazz == null || fieldName == null) return null;
        Class<?> cur = clazz;
        while (cur != null) {
            try {
                Field f = cur.getDeclaredField(fieldName);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException ignored) {
                cur = cur.getSuperclass();
            } catch (Throwable ignored) {
                return null;
            }
        }
        return null;
    }

    public static Object callMethod(Object obj, String methodName, Object... args) {
        if (obj == null || methodName == null) {
            throw new IllegalArgumentException("Null target or method");
        }
        return invokeBest(obj.getClass(), obj, methodName, null, args);
    }

    public static Object callMethod(
            Object obj, String methodName, Class<?>[] parameterTypes, Object... args) {
        if (obj == null || methodName == null) {
            throw new IllegalArgumentException("Null target or method");
        }
        return invokeBest(obj.getClass(), obj, methodName, parameterTypes, args);
    }

    public static Object callStaticMethod(Class<?> clazz, String methodName, Object... args) {
        if (clazz == null || methodName == null) {
            throw new IllegalArgumentException("Null class or method");
        }
        return invokeBest(clazz, null, methodName, null, args);
    }

    private static Object invokeBest(
            Class<?> clazz, Object target, String name, Class<?>[] paramTypes, Object[] args) {
        Object[] actualArgs = args != null ? args : new Object[0];
        if (paramTypes != null) {
            Class<?> cur = clazz;
            while (cur != null) {
                try {
                    Method m = cur.getDeclaredMethod(name, paramTypes);
                    m.setAccessible(true);
                    return m.invoke(target, actualArgs);
                } catch (NoSuchMethodException ignored) {
                    cur = cur.getSuperclass();
                } catch (Throwable t) {
                    throw new RuntimeException(t);
                }
            }
        }
        Class<?> cur = clazz;
        while (cur != null) {
            for (Method m : cur.getDeclaredMethods()) {
                if (!m.getName().equals(name)) continue;
                Class<?>[] types = m.getParameterTypes();
                if (types.length != actualArgs.length) continue;
                if (matches(types, actualArgs)) {
                    try {
                        m.setAccessible(true);
                        return m.invoke(target, actualArgs);
                    } catch (Throwable t) {
                        throw new RuntimeException(t);
                    }
                }
            }
            cur = cur.getSuperclass();
        }
        throw new RuntimeException("NoSuchMethod: " + clazz.getName() + "#" + name);
    }

    private static boolean matches(Class<?>[] types, Object[] args) {
        for (int i = 0; i < types.length; i++) {
            Object a = args[i];
            Class<?> t = types[i];
            if (a == null) {
                if (t.isPrimitive()) return false;
                continue;
            }
            if (t.isPrimitive()) {
                if ((t == int.class && a instanceof Integer)
                        || (t == boolean.class && a instanceof Boolean)
                        || (t == float.class && a instanceof Float)
                        || (t == long.class && a instanceof Long)
                        || (t == double.class && a instanceof Double)
                        || (t == byte.class && a instanceof Byte)
                        || (t == short.class && a instanceof Short)
                        || (t == char.class && a instanceof Character)) {
                    continue;
                }
                return false;
            }
            if (!t.isAssignableFrom(a.getClass())) return false;
        }
        return true;
    }
}
