package net.oneplus.h2launcher.compat;

import android.content.Context;

public abstract class UserManagerCompat {
    public static UserManagerCompat getInstance(Context context) { return null; }
    public abstract long getSerialNumberForUser(UserHandleCompat user);
}
