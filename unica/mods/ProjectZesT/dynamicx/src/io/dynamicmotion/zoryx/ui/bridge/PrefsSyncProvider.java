package io.dynamicmotion.zoryx.ui.bridge;

import android.net.Uri;

public final class PrefsSyncProvider {
    public static final Uri oI = Uri.parse("content://io.dynamicx.zoryx.prefs-sync");
    public static final Uri oo = Uri.parse("content://io.dynamicx.zoryx.prefs-sync/changed");

    private PrefsSyncProvider() {}
}
