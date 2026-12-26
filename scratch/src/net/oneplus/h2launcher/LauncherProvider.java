package net.oneplus.h2launcher;

import android.database.sqlite.SQLiteDatabase;

public class LauncherProvider {
    public SQLiteDatabase getWritableDatabaseForBackup() { return null; }
    public void reloadOpenDatabaseHelper() {}
}
