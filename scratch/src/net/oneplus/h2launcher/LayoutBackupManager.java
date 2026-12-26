package net.oneplus.h2launcher;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import net.oneplus.h2launcher.compat.UserHandleCompat;
import net.oneplus.h2launcher.compat.UserManagerCompat;
import net.oneplus.h2launcher.internalwidget.clock.ClockWidget;
import net.oneplus.h2launcher.launcherProviderHelper.LauncherProviderUtil;
import net.oneplus.h2launcher.oos.StyleManager;
import net.oneplus.h2launcher.util.WallpaperComposer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class LayoutBackupManager {
    private static final String TAG = "LayoutBackupManager";
    private static final String BACKUP_DIR_NAME = "layout_backups";
    private static final String FORMAT_ID = "h2launcher_layout_backup";
    private static final int FORMAT_VERSION = 1;
    private static final int MAX_AUTO_BACKUPS = 8;
    private static final int MAX_IMPORT_BYTES = 16 * 1024 * 1024;
    private static final String CHARSET_UTF8 = "UTF-8";

    private static final String ICON_PACK_PREFS = "icon_pack_shared_preferences";
    private static final String GESTURE_PREFS = "gesture_settings";
    private static final String SYSTEM_DEFAULT_ICONS = "SYSTEM_DEFAULT_ICONS";

    private static final String KEY_GRID_COLUMNS = "desktop_grid_columns";
    private static final String KEY_GRID_ROWS = "desktop_grid_rows";
    private static final String KEY_CURRENT_ICON_SIZE = "current_icon_size";
    private static final String KEY_ICON_PACK_SAVED = "icon_pack_saved";
    private static final String KEY_CURRENT_ICON_PACK = "current_icon_pack";

    private static final String[] GESTURE_BOOL_KEYS = new String[] {
            "shelf_enabled_saved",
            "swipe_up_enabled_saved",
            "swipe_down_enabled_saved",
            "widgets_enabled_saved",
            "double_tap_to_lock_enabled_saved",
            "hide_icon_label_enabled_saved"
    };

    private static final String KEY_SEARCH_BAR_STYLE = "pref_search_bar_style";
    private static final String KEY_WALLPAPER_COLOR = "pref_wallpaper_color";
    private static final String KEY_LOCKSCREEN_CLOCK_STYLE = "pref_lockscreen_clock_style";
    private static final String KEY_WEATHER = "pref_weather";
    private static final String KEY_WELCOME_TITLE = "pref_welcome_title";
    private static final String KEY_BLUR_WALLPAPER_SETTINGS = "oneplus_blur_wallpaper_settings";
    private static final String KEY_CLOCK_STYLE = "clock_style";

    private static final String KEY_EMPTY_DATABASE_CREATED = "EMPTY_DATABASE_CREATED";
    private static final String KEY_MIGRATION_SRC_WORKSPACE_SIZE = "migration_src_workspace_size";
    private static final String KEY_MIGRATION_SRC_HOTSEAT_SIZE = "migration_src_hotseat_size";
    private static final String KEY_MIGRATION_WIDGET_MIN_SIZE = "migration_widget_min_size";

    private static final String ACTION_SHELF_ENABLED_CHANGED = "net.oneplus.h2launcher.action.SHELF_ENABLED_CHANGED";
    private static final String EXTRA_SHELF_ENABLED = "net.oneplus.h2launcher.extra.SHELF_ENABLED";

    private static final int STR_DEFAULT_NAME = 0x7f0b0157;
    private static final int STR_AUTO_SWITCH_NAME = 0x7f0b0158;
    private static final int STR_AUTO_RESTORE_NAME = 0x7f0b0159;
    private static final int STR_ERROR_INVALID_FILE = 0x7f0b0167;

    private static final String[] SCREEN_INT_COLS = new String[] { "screenRank" };
    private static final String[] SCREEN_LONG_COLS = new String[] { "_id", "modified" };

    private static final String[] FAV_LONG_COLS = new String[] { "_id", "container", "screen", "modified", "profileId" };
    private static final String[] FAV_INT_COLS = new String[] {
            "cellX", "cellY", "spanX", "spanY", "itemType",
            "appWidgetId", "isShortcut", "iconType", "displayMode",
            "restored", "rank", "options"
    };
    private static final String[] FAV_STR_COLS = new String[] {
            "title", "intent", "iconPackage", "iconResource", "uri", "appWidgetProvider"
    };

    private static final Object LOCK = new Object();

    public static class BackupEntry {
        public String id;
        public String fileName;
        public String name;
        public boolean auto;
        public long createdAt;
        public int gridColumns;
        public int gridRows;
        public int layoutStyle;
        public int screenCount;
        public int itemCount;
        public int folderCount;
        public long fileSize;
    }

    private static File getBackupDir(Context context) {
        File dir = new File(context.getFilesDir(), BACKUP_DIR_NAME);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        return dir;
    }

    private static boolean isSafeFileName(String fileName) {
        if (TextUtils.isEmpty(fileName)) {
            return false;
        }
        if (fileName.contains("/") || fileName.contains("\\") || fileName.contains("..")) {
            return false;
        }
        return fileName.endsWith(".json");
    }

    private static File getBackupFile(Context context, String fileName) throws IOException {
        if (!isSafeFileName(fileName)) {
            throw new IOException("Invalid backup file name");
        }
        File dir = getBackupDir(context);
        File file = new File(dir, fileName);
        if (!dir.getCanonicalPath().equals(file.getCanonicalFile().getParent())) {
            throw new IOException("Invalid backup path");
        }
        return file;
    }

    private static String safeString(Context context, int resId, String fallback, Object... args) {
        try {
            if (args != null && args.length > 0) {
                return context.getString(resId, args);
            }
            return context.getString(resId);
        } catch (Throwable t) {
            return fallback;
        }
    }

    private static String formatShortDate(long timeMs) {
        return new SimpleDateFormat("MM-dd HH:mm", Locale.US).format(new Date(timeMs));
    }

    private static long getCurrentUserSerial(Context context) {
        try {
            UserManagerCompat um = UserManagerCompat.getInstance(context);
            UserHandleCompat me = UserHandleCompat.myUserHandle();
            if (um != null && me != null) {
                return um.getSerialNumberForUser(me);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Failed to get user serial number", t);
        }
        return 0L;
    }

    private static SQLiteDatabase getDatabase() throws IOException {
        LauncherProvider provider = LauncherAppState.getLauncherProvider();
        if (provider == null) {
            throw new IOException("LauncherProvider unavailable");
        }
        SQLiteDatabase db = provider.getWritableDatabaseForBackup();
        if (db == null) {
            throw new IOException("Database unavailable");
        }
        return db;
    }

    private static void writeFileAtomically(File target, byte[] bytes) throws IOException {
        File parent = target.getParentFile();
        if (parent != null && !parent.exists()) {
            parent.mkdirs();
        }
        File tmp = new File(parent, target.getName() + ".tmp");
        FileOutputStream fos = null;
        try {
            fos = new FileOutputStream(tmp);
            fos.write(bytes);
            fos.flush();
            try {
                fos.getFD().sync();
            } catch (Throwable ignored) {
            }
            fos.close();
            fos = null;
            if (!tmp.renameTo(target)) {
                if (target.exists()) {
                    target.delete();
                }
                if (!tmp.renameTo(target)) {
                    throw new IOException("Failed to rename temp backup file");
                }
            }
        } finally {
            if (fos != null) {
                try {
                    fos.close();
                } catch (IOException ignored) {
                }
            }
            if (tmp.exists()) {
                tmp.delete();
            }
        }
    }

    private static byte[] readFileBytes(File file) throws IOException {
        long len = file.length();
        if (len <= 0 || len > MAX_IMPORT_BYTES) {
            throw new IOException("Backup file size out of range");
        }
        FileInputStream fis = null;
        try {
            fis = new FileInputStream(file);
            return readAllBytes(fis, MAX_IMPORT_BYTES);
        } finally {
            if (fis != null) {
                try {
                    fis.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static byte[] readAllBytes(InputStream is, int maxBytes) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int total = 0;
        int n;
        while ((n = is.read(buf)) != -1) {
            total += n;
            if (total > maxBytes) {
                throw new IOException("Backup file exceeds maximum allowed size");
            }
            baos.write(buf, 0, n);
        }
        return baos.toByteArray();
    }

    private static String buildFileName(boolean auto, long timestamp, int cols, int rows) {
        String prefix = auto ? "auto_" : "manual_";
        return prefix + timestamp + "_" + cols + "x" + rows + ".json";
    }

    private static BackupEntry parseEntryFromJson(File file, JSONObject obj) {
        BackupEntry entry = new BackupEntry();
        entry.fileName = file.getName();
        entry.id = file.getName();
        entry.fileSize = file.length();
        entry.name = obj.optString("name", file.getName());
        entry.auto = obj.optBoolean("auto", file.getName().startsWith("auto_"));
        entry.createdAt = obj.optLong("createdAt", file.lastModified());
        entry.gridColumns = obj.optInt("gridColumns", 0);
        entry.gridRows = obj.optInt("gridRows", 0);
        entry.layoutStyle = obj.optInt("layoutStyle", 1);
        JSONArray screens = obj.optJSONArray("screens");
        JSONArray favorites = obj.optJSONArray("favorites");
        entry.screenCount = obj.optInt("screenCount", screens != null ? screens.length() : 0);
        entry.itemCount = obj.optInt("itemCount", favorites != null ? favorites.length() : 0);
        entry.folderCount = obj.optInt("folderCount", 0);
        return entry;
    }

    private static void validateBackupJson(Context context, JSONObject root) throws IOException {
        String invalidMsg = safeString(context, STR_ERROR_INVALID_FILE, "Invalid H2Launcher backup file");
        String format = root.optString("format", "");
        if (!FORMAT_ID.equals(format)) {
            throw new IOException(invalidMsg);
        }
        int version = root.optInt("version", -1);
        if (version != FORMAT_VERSION) {
            throw new IOException(invalidMsg);
        }
        int cols = root.optInt("gridColumns", -1);
        int rows = root.optInt("gridRows", -1);
        boolean validGrid = (cols == 3 && rows == 5)
                || (cols == 4 && (rows == 5 || rows == 6 || rows == 7));
        if (!validGrid) {
            throw new IOException(invalidMsg);
        }
        JSONArray screens = root.optJSONArray("screens");
        JSONArray favorites = root.optJSONArray("favorites");
        if (screens == null || screens.length() <= 0 || favorites == null || favorites.length() <= 0) {
            throw new IOException(invalidMsg);
        }
    }

    private static JSONObject buildSnapshotJson(Context context, String name, boolean auto,
                                                int cols, int rows, long nowMs) throws IOException, JSONException {
        SQLiteDatabase db = getDatabase();
        String screensTable = LauncherProviderUtil.getWorkspaceScreensTable();
        String favoritesTable = LauncherProviderUtil.getFavoritesTable();

        JSONArray screensArray = new JSONArray();
        Cursor sc = null;
        try {
            sc = db.query(screensTable, null, null, null, null, null, "screenRank ASC, _id ASC");
            if (sc != null) {
                while (sc.moveToNext()) {
                    JSONObject row = new JSONObject();
                    putLongColumns(sc, row, SCREEN_LONG_COLS);
                    putIntColumns(sc, row, SCREEN_INT_COLS);
                    screensArray.put(row);
                }
            }
        } finally {
            if (sc != null) {
                sc.close();
            }
        }

        JSONArray favoritesArray = new JSONArray();
        int folderCount = 0;
        Cursor fc = null;
        try {
            fc = db.query(favoritesTable, null, null, null, null, null, "_id ASC");
            if (fc != null) {
                int iconIdx = fc.getColumnIndex("icon");
                int itemTypeIdx = fc.getColumnIndex("itemType");
                while (fc.moveToNext()) {
                    JSONObject row = new JSONObject();
                    putLongColumns(fc, row, FAV_LONG_COLS);
                    putIntColumns(fc, row, FAV_INT_COLS);
                    putStringColumns(fc, row, FAV_STR_COLS);
                    if (iconIdx >= 0 && !fc.isNull(iconIdx)) {
                        byte[] blob = fc.getBlob(iconIdx);
                        if (blob != null && blob.length > 0) {
                            row.put("icon", Base64.encodeToString(blob, Base64.NO_WRAP));
                        }
                    }
                    if (itemTypeIdx >= 0 && !fc.isNull(itemTypeIdx) && fc.getInt(itemTypeIdx) == 2) {
                        folderCount++;
                    }
                    favoritesArray.put(row);
                }
            }
        } finally {
            if (fc != null) {
                fc.close();
            }
        }

        JSONObject root = new JSONObject();
        root.put("format", FORMAT_ID);
        root.put("version", FORMAT_VERSION);
        root.put("name", name);
        root.put("auto", auto);
        root.put("createdAt", nowMs);
        root.put("gridColumns", cols);
        root.put("gridRows", rows);
        root.put("layoutStyle", StyleManager.getLayoutStyle());
        root.put("primaryProfileId", getCurrentUserSerial(context));
        root.put("screenCount", screensArray.length());
        root.put("itemCount", favoritesArray.length());
        root.put("folderCount", folderCount);
        root.put("screens", screensArray);
        root.put("favorites", favoritesArray);
        root.put("settings", captureSettings(context, cols, rows));
        return root;
    }

    private static JSONObject captureSettings(Context context, int cols, int rows) throws JSONException {
        JSONObject settings = new JSONObject();

        SharedPreferences iconPrefs = context.getSharedPreferences(ICON_PACK_PREFS, 0);
        JSONObject iconObj = new JSONObject();
        iconObj.put(KEY_GRID_COLUMNS, cols);
        iconObj.put(KEY_GRID_ROWS, rows);
        if (iconPrefs.contains(KEY_CURRENT_ICON_SIZE)) {
            iconObj.put(KEY_CURRENT_ICON_SIZE, iconPrefs.getInt(KEY_CURRENT_ICON_SIZE, 2));
        }
        if (iconPrefs.contains(KEY_ICON_PACK_SAVED)) {
            iconObj.put(KEY_ICON_PACK_SAVED, iconPrefs.getString(KEY_ICON_PACK_SAVED, SYSTEM_DEFAULT_ICONS));
        }
        if (iconPrefs.contains(KEY_CURRENT_ICON_PACK)) {
            iconObj.put(KEY_CURRENT_ICON_PACK, iconPrefs.getString(KEY_CURRENT_ICON_PACK, SYSTEM_DEFAULT_ICONS));
        }
        settings.put("iconPackPrefs", iconObj);

        SharedPreferences gesturePrefs = context.getSharedPreferences(GESTURE_PREFS, 0);
        JSONObject gestureObj = new JSONObject();
        for (int i = 0; i < GESTURE_BOOL_KEYS.length; i++) {
            String key = GESTURE_BOOL_KEYS[i];
            if (gesturePrefs.contains(key)) {
                gestureObj.put(key, gesturePrefs.getBoolean(key, false));
            }
        }
        settings.put("gesturePrefs", gestureObj);

        SharedPreferences defaultPrefs = PreferenceManager.getDefaultSharedPreferences(context);
        JSONObject defaultObj = new JSONObject();
        if (defaultPrefs.contains(KEY_SEARCH_BAR_STYLE)) {
            defaultObj.put(KEY_SEARCH_BAR_STYLE, defaultPrefs.getString(KEY_SEARCH_BAR_STYLE, ""));
        }
        if (defaultPrefs.contains(KEY_WALLPAPER_COLOR)) {
            defaultObj.put(KEY_WALLPAPER_COLOR, defaultPrefs.getString(KEY_WALLPAPER_COLOR, ""));
        }
        if (defaultPrefs.contains(KEY_LOCKSCREEN_CLOCK_STYLE)) {
            defaultObj.put(KEY_LOCKSCREEN_CLOCK_STYLE, defaultPrefs.getInt(KEY_LOCKSCREEN_CLOCK_STYLE, 0));
        }
        if (defaultPrefs.contains(KEY_WEATHER)) {
            defaultObj.put(KEY_WEATHER, defaultPrefs.getBoolean(KEY_WEATHER, true));
        }
        if (defaultPrefs.contains(KEY_WELCOME_TITLE)) {
            defaultObj.put(KEY_WELCOME_TITLE, defaultPrefs.getString(KEY_WELCOME_TITLE, ""));
        }
        if (defaultPrefs.contains(KEY_BLUR_WALLPAPER_SETTINGS)) {
            defaultObj.put(KEY_BLUR_WALLPAPER_SETTINGS, defaultPrefs.getString(KEY_BLUR_WALLPAPER_SETTINGS, ""));
        }
        settings.put("defaultPrefs", defaultObj);

        String spKey = LauncherAppState.getSharedPreferencesKey();
        JSONObject launcherObj = new JSONObject();
        if (!TextUtils.isEmpty(spKey)) {
            SharedPreferences launcherPrefs = context.getSharedPreferences(spKey, 0);
            if (launcherPrefs.contains(KEY_CLOCK_STYLE)) {
                launcherObj.put(KEY_CLOCK_STYLE, launcherPrefs.getInt(KEY_CLOCK_STYLE, 0));
            }
        }
        settings.put("launcherPrefs", launcherObj);
        return settings;
    }

    private static void putLongColumns(Cursor c, JSONObject obj, String[] cols) throws JSONException {
        for (int i = 0; i < cols.length; i++) {
            int idx = c.getColumnIndex(cols[i]);
            if (idx >= 0 && !c.isNull(idx)) {
                obj.put(cols[i], c.getLong(idx));
            }
        }
    }

    private static void putIntColumns(Cursor c, JSONObject obj, String[] cols) throws JSONException {
        for (int i = 0; i < cols.length; i++) {
            int idx = c.getColumnIndex(cols[i]);
            if (idx >= 0 && !c.isNull(idx)) {
                obj.put(cols[i], c.getInt(idx));
            }
        }
    }

    private static void putStringColumns(Cursor c, JSONObject obj, String[] cols) throws JSONException {
        for (int i = 0; i < cols.length; i++) {
            int idx = c.getColumnIndex(cols[i]);
            if (idx >= 0 && !c.isNull(idx)) {
                obj.put(cols[i], c.getString(idx));
            }
        }
    }

    private static void readLongColumns(JSONObject obj, ContentValues cv, String[] cols) {
        for (int i = 0; i < cols.length; i++) {
            String col = cols[i];
            if (obj.has(col) && !obj.isNull(col)) {
                cv.put(col, obj.optLong(col));
            }
        }
    }

    private static void readIntColumns(JSONObject obj, ContentValues cv, String[] cols) {
        for (int i = 0; i < cols.length; i++) {
            String col = cols[i];
            if (obj.has(col) && !obj.isNull(col)) {
                cv.put(col, obj.optInt(col));
            }
        }
    }

    private static void readStringColumns(JSONObject obj, ContentValues cv, String[] cols) {
        for (int i = 0; i < cols.length; i++) {
            String col = cols[i];
            if (obj.has(col) && !obj.isNull(col)) {
                cv.put(col, obj.optString(col, null));
            }
        }
    }

    private static BackupEntry saveSnapshotLocked(Context context, String name, boolean auto,
                                                  int cols, int rows) throws IOException {
        long nowMs = System.currentTimeMillis();
        String fileName = buildFileName(auto, nowMs, cols, rows);
        File target = new File(getBackupDir(context), fileName);
        int suffix = 1;
        while (target.exists()) {
            fileName = (auto ? "auto_" : "manual_") + nowMs + "_" + suffix + "_" + cols + "x" + rows + ".json";
            target = new File(getBackupDir(context), fileName);
            suffix++;
        }
        try {
            JSONObject root = buildSnapshotJson(context, name, auto, cols, rows, nowMs);
            byte[] bytes = root.toString().getBytes(CHARSET_UTF8);
            writeFileAtomically(target, bytes);
            if (auto) {
                pruneAutoBackupsLocked(context);
            }
            return parseEntryFromJson(target, root);
        } catch (JSONException e) {
            throw new IOException("Failed to serialize backup JSON", e);
        }
    }

    private static void pruneAutoBackupsLocked(Context context) {
        List<BackupEntry> all = listBackupsLocked(context);
        List<BackupEntry> autos = new ArrayList<BackupEntry>();
        for (int i = 0; i < all.size(); i++) {
            BackupEntry e = all.get(i);
            if (e.auto) {
                autos.add(e);
            }
        }
        for (int i = MAX_AUTO_BACKUPS; i < autos.size(); i++) {
            try {
                File f = getBackupFile(context, autos.get(i).fileName);
                if (f.exists()) {
                    f.delete();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    public static BackupEntry createManualBackup(Context context, String customName) throws IOException {
        Context appContext = context.getApplicationContext();
        synchronized (LOCK) {
            int cols = Utilities.getDesktopGridColumns(appContext);
            int rows = Utilities.getDesktopGridRows(appContext);
            String trimmed = customName != null ? customName.trim() : "";
            if (TextUtils.isEmpty(trimmed)) {
                String dateStr = formatShortDate(System.currentTimeMillis());
                trimmed = safeString(appContext, STR_DEFAULT_NAME,
                        cols + "×" + rows + " Backup " + dateStr,
                        Integer.valueOf(cols), Integer.valueOf(rows), dateStr);
            }
            return saveSnapshotLocked(appContext, trimmed, false, cols, rows);
        }
    }

    public static void createAutoBackupBeforeGridSwitch(Context context, int targetCols, int targetRows) {
        if (context == null) {
            return;
        }
        try {
            Context appContext = context.getApplicationContext();
            synchronized (LOCK) {
                int oldCols = Utilities.getDesktopGridColumns(appContext);
                int oldRows = Utilities.getDesktopGridRows(appContext);
                if (oldCols == targetCols && oldRows == targetRows) {
                    return;
                }
                int[] stats = getCurrentLayoutStatsInternal(appContext);
                if (stats[3] <= 0) {
                    return;
                }
                String name = safeString(appContext, STR_AUTO_SWITCH_NAME,
                        "Auto (" + oldCols + "×" + oldRows + " → " + targetCols + "×" + targetRows + ")",
                        Integer.valueOf(oldCols), Integer.valueOf(oldRows),
                        Integer.valueOf(targetCols), Integer.valueOf(targetRows));
                saveSnapshotLocked(appContext, name, true, oldCols, oldRows);
                Log.d(TAG, "Auto-backed up layout before switch: " + oldCols + "x" + oldRows + " -> " + targetCols + "x" + targetRows);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Auto backup before grid switch failed", t);
        }
    }

    public static BackupEntry createAutoBackupBeforeRestore(Context context) {
        try {
            Context appContext = context.getApplicationContext();
            synchronized (LOCK) {
                int cols = Utilities.getDesktopGridColumns(appContext);
                int rows = Utilities.getDesktopGridRows(appContext);
                int[] stats = getCurrentLayoutStatsInternal(appContext);
                if (stats[3] <= 0) {
                    return null;
                }
                String name = safeString(appContext, STR_AUTO_RESTORE_NAME,
                        "Auto before restore (" + cols + "×" + rows + ")",
                        Integer.valueOf(cols), Integer.valueOf(rows));
                return saveSnapshotLocked(appContext, name, true, cols, rows);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Auto backup before restore failed", t);
            return null;
        }
    }

    private static List<BackupEntry> listBackupsLocked(Context context) {
        List<BackupEntry> result = new ArrayList<BackupEntry>();
        File dir = getBackupDir(context);
        File[] files = dir.listFiles();
        if (files == null) {
            return result;
        }
        for (int i = 0; i < files.length; i++) {
            File f = files[i];
            if (!f.isFile() || !f.getName().endsWith(".json")) {
                continue;
            }
            try {
                byte[] bytes = readFileBytes(f);
                JSONObject obj = new JSONObject(new String(bytes, CHARSET_UTF8));
                if (FORMAT_ID.equals(obj.optString("format", ""))) {
                    result.add(parseEntryFromJson(f, obj));
                }
            } catch (Throwable t) {
                Log.w(TAG, "Skipping unreadable backup file: " + f.getName(), t);
            }
        }
        Collections.sort(result, new Comparator<BackupEntry>() {
            @Override
            public int compare(BackupEntry a, BackupEntry b) {
                if (b.createdAt != a.createdAt) {
                    return b.createdAt > a.createdAt ? 1 : -1;
                }
                return b.fileName.compareTo(a.fileName);
            }
        });
        return result;
    }

    public static List<BackupEntry> listBackups(Context context) {
        Context appContext = context.getApplicationContext();
        synchronized (LOCK) {
            return listBackupsLocked(appContext);
        }
    }

    public static int getBackupCount(Context context) {
        if (context == null) {
            return 0;
        }
        try {
            File dir = getBackupDir(context.getApplicationContext());
            File[] files = dir.listFiles();
            if (files == null) {
                return 0;
            }
            int count = 0;
            for (int i = 0; i < files.length; i++) {
                if (files[i].isFile() && files[i].getName().endsWith(".json")) {
                    count++;
                }
            }
            return count;
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int[] getCurrentLayoutStatsInternal(Context context) {
        int cols = Utilities.getDesktopGridColumns(context);
        int rows = Utilities.getDesktopGridRows(context);
        int screenCount = 0;
        int itemCount = 0;
        try {
            SQLiteDatabase db = getDatabase();
            String screensTable = LauncherProviderUtil.getWorkspaceScreensTable();
            String favoritesTable = LauncherProviderUtil.getFavoritesTable();
            Cursor c1 = db.rawQuery("SELECT COUNT(*) FROM " + screensTable, null);
            if (c1 != null) {
                try {
                    if (c1.moveToFirst()) {
                        screenCount = c1.getInt(0);
                    }
                } finally {
                    c1.close();
                }
            }
            Cursor c2 = db.rawQuery("SELECT COUNT(*) FROM " + favoritesTable, null);
            if (c2 != null) {
                try {
                    if (c2.moveToFirst()) {
                        itemCount = c2.getInt(0);
                    }
                } finally {
                    c2.close();
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Failed to query current layout stats", t);
        }
        return new int[] { cols, rows, screenCount, itemCount };
    }

    public static int[] getCurrentLayoutStats(Context context) {
        return getCurrentLayoutStatsInternal(context.getApplicationContext());
    }

    public static boolean deleteBackup(Context context, String fileName) {
        Context appContext = context.getApplicationContext();
        synchronized (LOCK) {
            try {
                File f = getBackupFile(appContext, fileName);
                return f.exists() && f.delete();
            } catch (Throwable t) {
                Log.w(TAG, "Failed to delete backup: " + fileName, t);
                return false;
            }
        }
    }

    public static boolean renameBackup(Context context, String fileName, String newName) {
        if (TextUtils.isEmpty(newName) || TextUtils.isEmpty(newName.trim())) {
            return false;
        }
        Context appContext = context.getApplicationContext();
        synchronized (LOCK) {
            try {
                File f = getBackupFile(appContext, fileName);
                if (!f.exists()) {
                    return false;
                }
                JSONObject obj = new JSONObject(new String(readFileBytes(f), CHARSET_UTF8));
                obj.put("name", newName.trim());
                writeFileAtomically(f, obj.toString().getBytes(CHARSET_UTF8));
                return true;
            } catch (Throwable t) {
                Log.w(TAG, "Failed to rename backup: " + fileName, t);
                return false;
            }
        }
    }

    public static void exportBackupToUri(Context context, String fileName, Uri targetUri) throws IOException {
        if (targetUri == null) {
            throw new IOException("Target URI is null");
        }
        Context appContext = context.getApplicationContext();
        byte[] bytes;
        synchronized (LOCK) {
            File f = getBackupFile(appContext, fileName);
            if (!f.exists()) {
                throw new IOException("Backup file not found");
            }
            bytes = readFileBytes(f);
        }
        OutputStream os = null;
        try {
            os = appContext.getContentResolver().openOutputStream(targetUri);
            if (os == null) {
                throw new IOException("Unable to open output stream");
            }
            os.write(bytes);
            os.flush();
        } finally {
            if (os != null) {
                try {
                    os.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    public static BackupEntry importBackupFromUri(Context context, Uri sourceUri) throws IOException {
        if (sourceUri == null) {
            throw new IOException("Source URI is null");
        }
        Context appContext = context.getApplicationContext();
        InputStream is = null;
        byte[] bytes;
        try {
            is = appContext.getContentResolver().openInputStream(sourceUri);
            if (is == null) {
                throw new IOException("Unable to open input stream");
            }
            bytes = readAllBytes(is, MAX_IMPORT_BYTES);
        } finally {
            if (is != null) {
                try {
                    is.close();
                } catch (IOException ignored) {
                }
            }
        }

        JSONObject root;
        try {
            root = new JSONObject(new String(bytes, CHARSET_UTF8));
        } catch (JSONException e) {
            throw new IOException(safeString(appContext, STR_ERROR_INVALID_FILE, "Invalid H2Launcher backup file"), e);
        }
        validateBackupJson(appContext, root);

        int cols = root.optInt("gridColumns", 4);
        int rows = root.optInt("gridRows", 5);
        long nowMs = System.currentTimeMillis();
        try {
            root.put("auto", false);
            if (TextUtils.isEmpty(root.optString("name", ""))) {
                String dateStr = formatShortDate(nowMs);
                root.put("name", safeString(appContext, STR_DEFAULT_NAME,
                        cols + "×" + rows + " Backup " + dateStr,
                        Integer.valueOf(cols), Integer.valueOf(rows), dateStr));
            }
            if (root.optLong("createdAt", 0L) <= 0L) {
                root.put("createdAt", nowMs);
            }
        } catch (JSONException e) {
            throw new IOException("Failed to normalize imported backup", e);
        }

        synchronized (LOCK) {
            String fileName = buildFileName(false, nowMs, cols, rows);
            File target = new File(getBackupDir(appContext), fileName);
            int suffix = 1;
            while (target.exists()) {
                fileName = "manual_" + nowMs + "_" + suffix + "_" + cols + "x" + rows + ".json";
                target = new File(getBackupDir(appContext), fileName);
                suffix++;
            }
            writeFileAtomically(target, root.toString().getBytes(CHARSET_UTF8));
            return parseEntryFromJson(target, root);
        }
    }

    private static boolean isIconPackInstalled(Context context, String iconPack) {
        if (TextUtils.isEmpty(iconPack) || SYSTEM_DEFAULT_ICONS.equalsIgnoreCase(iconPack)) {
            return true;
        }
        try {
            context.getPackageManager().getApplicationInfo(iconPack, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    private static boolean matchesProvider(ComponentName actual, String expectedStr) {
        if (actual == null || TextUtils.isEmpty(expectedStr)) {
            return false;
        }
        ComponentName expected = ComponentName.unflattenFromString(expectedStr);
        if (expected == null) {
            return false;
        }
        return actual.equals(expected);
    }

    public static void restoreBackup(Context context, String fileName) throws IOException {
        Context appContext = context.getApplicationContext();
        JSONObject root;
        synchronized (LOCK) {
            File file = getBackupFile(appContext, fileName);
            if (!file.exists()) {
                throw new IOException("Backup file not found");
            }
            try {
                root = new JSONObject(new String(readFileBytes(file), CHARSET_UTF8));
            } catch (JSONException e) {
                throw new IOException(safeString(appContext, STR_ERROR_INVALID_FILE, "Invalid H2Launcher backup file"), e);
            }
            validateBackupJson(appContext, root);
        }

        // Best-effort safety snapshot before mutating launcher DB/prefs
        createAutoBackupBeforeRestore(appContext);

        synchronized (LOCK) {
            LauncherProvider provider = LauncherAppState.getLauncherProvider();
            if (provider == null) {
                throw new IOException("LauncherProvider unavailable");
            }
            SQLiteDatabase db = provider.getWritableDatabaseForBackup();
            if (db == null) {
                throw new IOException("Database unavailable");
            }

            String screensTable = LauncherProviderUtil.getWorkspaceScreensTable();
            String favoritesTable = LauncherProviderUtil.getFavoritesTable();
            JSONArray screens = root.optJSONArray("screens");
            JSONArray favorites = root.optJSONArray("favorites");
            int cols = root.optInt("gridColumns", 4);
            int rows = root.optInt("gridRows", 5);
            long myUserSerial = getCurrentUserSerial(appContext);
            long backupPrimaryProfileId = root.optLong("primaryProfileId", myUserSerial);
            AppWidgetManager awm = AppWidgetManager.getInstance(appContext);

            db.beginTransaction();
            try {
                db.delete(screensTable, null, null);
                db.delete(favoritesTable, null, null);

                for (int i = 0; i < screens.length(); i++) {
                    JSONObject s = screens.optJSONObject(i);
                    if (s == null) {
                        continue;
                    }
                    ContentValues cv = new ContentValues();
                    readLongColumns(s, cv, SCREEN_LONG_COLS);
                    readIntColumns(s, cv, SCREEN_INT_COLS);
                    db.insertOrThrow(screensTable, null, cv);
                }

                for (int i = 0; i < favorites.length(); i++) {
                    JSONObject f = favorites.optJSONObject(i);
                    if (f == null) {
                        continue;
                    }
                    int itemType = f.optInt("itemType", 0);
                    int appWidgetId = f.optInt("appWidgetId", -1);
                    if (itemType == 4 && appWidgetId != -1) {
                        AppWidgetProviderInfo info = awm.getAppWidgetInfo(appWidgetId);
                        String expectedProvider = f.has("appWidgetProvider") && !f.isNull("appWidgetProvider")
                                ? f.optString("appWidgetProvider", null) : null;
                        if (info == null || (expectedProvider != null && !matchesProvider(info.provider, expectedProvider))) {
                            Log.w(TAG, "Skipping stale widget on restore: id=" + appWidgetId + " expected=" + expectedProvider);
                            continue;
                        }
                    }

                    ContentValues cv = new ContentValues();
                    readLongColumns(f, cv, FAV_LONG_COLS);
                    readIntColumns(f, cv, FAV_INT_COLS);
                    readStringColumns(f, cv, FAV_STR_COLS);

                    if (cv.containsKey("profileId")) {
                        long rowProfileId = cv.getAsLong("profileId").longValue();
                        if (rowProfileId == backupPrimaryProfileId) {
                            cv.put("profileId", Long.valueOf(myUserSerial));
                        }
                    } else {
                        cv.put("profileId", Long.valueOf(myUserSerial));
                    }

                    if (f.has("icon") && !f.isNull("icon")) {
                        String b64 = f.optString("icon", null);
                        if (!TextUtils.isEmpty(b64)) {
                            byte[] blob = Base64.decode(b64, Base64.NO_WRAP);
                            cv.put("icon", blob);
                        }
                    }
                    db.insertOrThrow(favoritesTable, null, cv);
                }

                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
            }

            // Restore SharedPreferences synchronously
            JSONObject settings = root.optJSONObject("settings");
            Boolean restoredShelfEnabled = null;
            Integer restoredClockStyle = null;

            SharedPreferences.Editor iconEditor = appContext.getSharedPreferences(ICON_PACK_PREFS, 0).edit();
            iconEditor.putInt(KEY_GRID_COLUMNS, cols);
            iconEditor.putInt(KEY_GRID_ROWS, rows);
            if (settings != null) {
                JSONObject iconObj = settings.optJSONObject("iconPackPrefs");
                if (iconObj != null) {
                    if (iconObj.has(KEY_CURRENT_ICON_SIZE)) {
                        iconEditor.putInt(KEY_CURRENT_ICON_SIZE, iconObj.optInt(KEY_CURRENT_ICON_SIZE, 2));
                    }
                    if (iconObj.has(KEY_ICON_PACK_SAVED)) {
                        String savedPack = iconObj.optString(KEY_ICON_PACK_SAVED, SYSTEM_DEFAULT_ICONS);
                        if (!isIconPackInstalled(appContext, savedPack)) {
                            savedPack = SYSTEM_DEFAULT_ICONS;
                        }
                        iconEditor.putString(KEY_ICON_PACK_SAVED, savedPack);
                        iconEditor.putString(KEY_CURRENT_ICON_PACK, savedPack);
                    }
                }
            }
            iconEditor.commit();

            if (settings != null) {
                JSONObject gestureObj = settings.optJSONObject("gesturePrefs");
                if (gestureObj != null) {
                    SharedPreferences.Editor gEditor = appContext.getSharedPreferences(GESTURE_PREFS, 0).edit();
                    for (int i = 0; i < GESTURE_BOOL_KEYS.length; i++) {
                        String key = GESTURE_BOOL_KEYS[i];
                        if (gestureObj.has(key)) {
                            boolean val = gestureObj.optBoolean(key, false);
                            gEditor.putBoolean(key, val);
                            if ("shelf_enabled_saved".equals(key)) {
                                restoredShelfEnabled = Boolean.valueOf(val);
                            }
                        }
                    }
                    gEditor.commit();
                }

                JSONObject defaultObj = settings.optJSONObject("defaultPrefs");
                if (defaultObj != null) {
                    SharedPreferences.Editor dEditor = PreferenceManager.getDefaultSharedPreferences(appContext).edit();
                    if (defaultObj.has(KEY_SEARCH_BAR_STYLE)) {
                        dEditor.putString(KEY_SEARCH_BAR_STYLE, defaultObj.optString(KEY_SEARCH_BAR_STYLE, ""));
                    }
                    if (defaultObj.has(KEY_WALLPAPER_COLOR)) {
                        dEditor.putString(KEY_WALLPAPER_COLOR, defaultObj.optString(KEY_WALLPAPER_COLOR, ""));
                    }
                    if (defaultObj.has(KEY_LOCKSCREEN_CLOCK_STYLE)) {
                        dEditor.putInt(KEY_LOCKSCREEN_CLOCK_STYLE, defaultObj.optInt(KEY_LOCKSCREEN_CLOCK_STYLE, 0));
                    }
                    if (defaultObj.has(KEY_WEATHER)) {
                        dEditor.putBoolean(KEY_WEATHER, defaultObj.optBoolean(KEY_WEATHER, true));
                    }
                    if (defaultObj.has(KEY_WELCOME_TITLE)) {
                        dEditor.putString(KEY_WELCOME_TITLE, defaultObj.optString(KEY_WELCOME_TITLE, ""));
                    }
                    if (defaultObj.has(KEY_BLUR_WALLPAPER_SETTINGS)) {
                        dEditor.putString(KEY_BLUR_WALLPAPER_SETTINGS, defaultObj.optString(KEY_BLUR_WALLPAPER_SETTINGS, ""));
                    }
                    dEditor.commit();
                }

                JSONObject launcherObj = settings.optJSONObject("launcherPrefs");
                if (launcherObj != null && launcherObj.has(KEY_CLOCK_STYLE)) {
                    restoredClockStyle = Integer.valueOf(launcherObj.optInt(KEY_CLOCK_STYLE, 0));
                }
            }

            // Refresh DB helper ID counters
            provider.reloadOpenDatabaseHelper();

            // Rebuild InvariantDeviceProfile and sync GridSizeMigrationTask markers
            Workspace.mPortraitCellLayoutMetrics = null;
            Workspace.mLandscapeCellLayoutMetrics = null;
            InvariantDeviceProfile newIdp = new InvariantDeviceProfile(appContext);
            LauncherAppState appState = LauncherAppState.getInstance();
            appState.setInvariantDeviceProfile(newIdp);

            String spKey = LauncherAppState.getSharedPreferencesKey();
            SharedPreferences.Editor lEditor = appContext.getSharedPreferences(spKey, 0).edit();
            lEditor.putBoolean(KEY_EMPTY_DATABASE_CREATED, false);
            lEditor.putString(KEY_MIGRATION_SRC_WORKSPACE_SIZE, newIdp.numColumns + "," + newIdp.numRows);
            lEditor.putString(KEY_MIGRATION_SRC_HOTSEAT_SIZE, newIdp.numHotseatIcons + "," + newIdp.hotseatAllAppsRank);
            lEditor.remove(KEY_MIGRATION_WIDGET_MIN_SIZE);
            if (restoredClockStyle != null) {
                lEditor.putInt(KEY_CLOCK_STYLE, restoredClockStyle.intValue());
            }
            lEditor.commit();

            // Sync live broadcasts / caches
            if (restoredShelfEnabled != null) {
                try {
                    Intent intent = new Intent(ACTION_SHELF_ENABLED_CHANGED);
                    intent.putExtra(EXTRA_SHELF_ENABLED, restoredShelfEnabled.booleanValue());
                    appContext.sendBroadcast(intent);
                } catch (Throwable ignored) {
                }
            }
            try {
                WallpaperComposer.reloadBlurWallpaper(appContext);
            } catch (Throwable ignored) {
            }
            if (restoredClockStyle != null) {
                try {
                    ClockWidget cw = ClockWidget.getInstance();
                    if (cw != null) {
                        cw.setClockStyle(restoredClockStyle.intValue());
                    }
                } catch (Throwable ignored) {
                }
            }
            try {
                AssetCache cache = appState.getAssetCache();
                if (cache != null) {
                    cache.updateDbIconsForIconPackChanged();
                }
            } catch (Throwable ignored) {
            }
            try {
                LauncherModel model = appState.getModel();
                if (model != null) {
                    model.resetLoadedState(true, true);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    public static void triggerLauncherRecreate(Activity hostActivity) {
        if (hostActivity == null) {
            return;
        }
        try {
            LauncherAppState appState = LauncherAppState.getInstance();
            Launcher launcher = appState != null ? appState.getLauncher() : null;
            if (launcher != null && !launcher.isFinishing() && !launcher.isDestroyed()) {
                launcher.recreate();
            } else {
                Intent intent = new Intent(hostActivity, Launcher.class);
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                hostActivity.startActivity(intent);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Failed to recreate launcher", t);
        }
        hostActivity.finish();
    }
}
