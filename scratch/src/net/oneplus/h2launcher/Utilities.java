package net.oneplus.h2launcher;

import android.content.Context;
import android.graphics.Point;

public class Utilities {
    public static Point getScreenDimensions(Context context, boolean real) {
        return new Point(1080, 2400);
    }
    public static int getDesktopGridColumns(Context context) { return 4; }
    public static int getDesktopGridRows(Context context) { return 5; }
}
