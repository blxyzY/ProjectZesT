package de.robv.android.xposed;

import java.lang.reflect.Member;
import java.util.HashMap;

public abstract class XC_MethodHook {
    public XC_MethodHook() {}

    protected void beforeHookedMethod(MethodHookParam param) throws Throwable {}

    protected void afterHookedMethod(MethodHookParam param) throws Throwable {}

    public final void callBefore(MethodHookParam param) throws Throwable {
        beforeHookedMethod(param);
    }

    public final void callAfter(MethodHookParam param) throws Throwable {
        afterHookedMethod(param);
    }

    public static final class MethodHookParam {
        public Member method;
        public Object thisObject;
        public Object[] args;
        public Object result;
        public Throwable throwable;
        public boolean returnEarly;
        private HashMap<String, Object> extras;

        public Object getResult() {
            return result;
        }

        public void setInitialResult(Object result) {
            this.result = result;
        }

        public void setResult(Object result) {
            this.result = result;
            this.throwable = null;
            this.returnEarly = true;
        }

        public Throwable getThrowable() {
            return throwable;
        }

        public boolean hasThrowable() {
            return throwable != null;
        }

        public void setThrowable(Throwable throwable) {
            this.throwable = throwable;
            this.result = null;
            this.returnEarly = true;
        }

        public Object getObjectExtra(String key) {
            return extras == null ? null : extras.get(key);
        }

        public void setObjectExtra(String key, Object value) {
            if (extras == null) extras = new HashMap<>();
            extras.put(key, value);
        }
    }

    public class Unhook {
        private final String key;
        private final XC_MethodHook callback;

        public Unhook(String key, XC_MethodHook callback) {
            this.key = key;
            this.callback = callback;
        }

        public void unhook() {
            XposedBridge.unhook(key, callback);
        }
    }
}
