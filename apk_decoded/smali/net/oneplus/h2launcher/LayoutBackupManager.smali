.class public Lnet/oneplus/h2launcher/LayoutBackupManager;
.super Ljava/lang/Object;
.source "LayoutBackupManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    }
.end annotation


# static fields
.field private static final ACTION_SHELF_ENABLED_CHANGED:Ljava/lang/String; = "net.oneplus.h2launcher.action.SHELF_ENABLED_CHANGED"

.field private static final BACKUP_DIR_NAME:Ljava/lang/String; = "layout_backups"

.field private static final CHARSET_UTF8:Ljava/lang/String; = "UTF-8"

.field private static final EXTRA_SHELF_ENABLED:Ljava/lang/String; = "net.oneplus.h2launcher.extra.SHELF_ENABLED"

.field private static final FAV_INT_COLS:[Ljava/lang/String;

.field private static final FAV_LONG_COLS:[Ljava/lang/String;

.field private static final FAV_STR_COLS:[Ljava/lang/String;

.field private static final FORMAT_ID:Ljava/lang/String; = "h2launcher_layout_backup"

.field private static final FORMAT_VERSION:I = 0x1

.field private static final GESTURE_BOOL_KEYS:[Ljava/lang/String;

.field private static final GESTURE_PREFS:Ljava/lang/String; = "gesture_settings"

.field private static final ICON_PACK_PREFS:Ljava/lang/String; = "icon_pack_shared_preferences"

.field private static final KEY_BLUR_WALLPAPER_SETTINGS:Ljava/lang/String; = "oneplus_blur_wallpaper_settings"

.field private static final KEY_CLOCK_STYLE:Ljava/lang/String; = "clock_style"

.field private static final KEY_CURRENT_ICON_PACK:Ljava/lang/String; = "current_icon_pack"

.field private static final KEY_CURRENT_ICON_SIZE:Ljava/lang/String; = "current_icon_size"

.field private static final KEY_EMPTY_DATABASE_CREATED:Ljava/lang/String; = "EMPTY_DATABASE_CREATED"

.field private static final KEY_GRID_COLUMNS:Ljava/lang/String; = "desktop_grid_columns"

.field private static final KEY_GRID_ROWS:Ljava/lang/String; = "desktop_grid_rows"

.field private static final KEY_ICON_PACK_SAVED:Ljava/lang/String; = "icon_pack_saved"

.field private static final KEY_LOCKSCREEN_CLOCK_STYLE:Ljava/lang/String; = "pref_lockscreen_clock_style"

.field private static final KEY_MIGRATION_SRC_HOTSEAT_SIZE:Ljava/lang/String; = "migration_src_hotseat_size"

.field private static final KEY_MIGRATION_SRC_WORKSPACE_SIZE:Ljava/lang/String; = "migration_src_workspace_size"

.field private static final KEY_MIGRATION_WIDGET_MIN_SIZE:Ljava/lang/String; = "migration_widget_min_size"

.field private static final KEY_SEARCH_BAR_STYLE:Ljava/lang/String; = "pref_search_bar_style"

.field private static final KEY_WALLPAPER_COLOR:Ljava/lang/String; = "pref_wallpaper_color"

.field private static final KEY_WEATHER:Ljava/lang/String; = "pref_weather"

.field private static final KEY_WELCOME_TITLE:Ljava/lang/String; = "pref_welcome_title"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_AUTO_BACKUPS:I = 0x8

.field private static final MAX_IMPORT_BYTES:I = 0x1000000

.field private static final SCREEN_INT_COLS:[Ljava/lang/String;

.field private static final SCREEN_LONG_COLS:[Ljava/lang/String;

.field private static final STR_AUTO_RESTORE_NAME:I = 0x7f0b0159

.field private static final STR_AUTO_SWITCH_NAME:I = 0x7f0b0158

.field private static final STR_DEFAULT_NAME:I = 0x7f0b0157

.field private static final STR_ERROR_INVALID_FILE:I = 0x7f0b0167

.field private static final SYSTEM_DEFAULT_ICONS:Ljava/lang/String; = "SYSTEM_DEFAULT_ICONS"

.field private static final TAG:Ljava/lang/String; = "LayoutBackupManager"


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 62
    const-string v4, "double_tap_to_lock_enabled_saved"

    const-string v5, "hide_icon_label_enabled_saved"

    const-string v0, "shelf_enabled_saved"

    const-string v1, "swipe_up_enabled_saved"

    const-string v2, "swipe_down_enabled_saved"

    const-string v3, "widgets_enabled_saved"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->GESTURE_BOOL_KEYS:[Ljava/lang/String;

    .line 92
    const-string v0, "screenRank"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_INT_COLS:[Ljava/lang/String;

    .line 93
    const-string v0, "_id"

    const-string v1, "modified"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_LONG_COLS:[Ljava/lang/String;

    .line 95
    const-string v2, "screen"

    const-string v3, "profileId"

    const-string v4, "container"

    filled-new-array {v0, v4, v2, v1, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_LONG_COLS:[Ljava/lang/String;

    .line 96
    const-string v11, "rank"

    const-string v12, "options"

    const-string v1, "cellX"

    const-string v2, "cellY"

    const-string v3, "spanX"

    const-string v4, "spanY"

    const-string v5, "itemType"

    const-string v6, "appWidgetId"

    const-string v7, "isShortcut"

    const-string v8, "iconType"

    const-string v9, "displayMode"

    const-string v10, "restored"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_INT_COLS:[Ljava/lang/String;

    .line 101
    const-string v5, "uri"

    const-string v6, "appWidgetProvider"

    const-string v1, "title"

    const-string v2, "intent"

    const-string v3, "iconPackage"

    const-string v4, "iconResource"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_STR_COLS:[Ljava/lang/String;

    .line 105
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildFileName(ZJII)Ljava/lang/String;
    .locals 1

    .line 265
    if-eqz p0, :cond_0

    const-string p0, "auto_"

    goto :goto_0

    :cond_0
    const-string p0, "manual_"

    .line 266
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "_"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".json"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildSnapshotJson(Landroid/content/Context;Ljava/lang/String;ZIIJ)Lorg/json/JSONObject;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 314
    move/from16 v0, p3

    move/from16 v1, p4

    const-string v2, "icon"

    invoke-static {}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v11

    .line 315
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getWorkspaceScreensTable()Ljava/lang/String;

    move-result-object v4

    .line 316
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getFavoritesTable()Ljava/lang/String;

    move-result-object v12

    .line 318
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 319
    nop

    .line 321
    const/4 v14, 0x0

    :try_start_0
    const-string v10, "screenRank ASC, _id ASC"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 322
    if-eqz v3, :cond_0

    .line 323
    :goto_0
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 324
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 325
    sget-object v5, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_LONG_COLS:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lnet/oneplus/h2launcher/LayoutBackupManager;->putLongColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 326
    sget-object v5, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_INT_COLS:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lnet/oneplus/h2launcher/LayoutBackupManager;->putIntColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 327
    invoke-virtual {v13, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 328
    goto :goto_0

    .line 331
    :catchall_0
    move-exception v0

    move-object v14, v3

    goto/16 :goto_2

    :cond_0
    if-eqz v3, :cond_1

    .line 332
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 336
    :cond_1
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    .line 337
    nop

    .line 338
    nop

    .line 340
    :try_start_2
    const-string v10, "_id ASC"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    move-object v4, v12

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 341
    const/4 v3, 0x0

    if-eqz v14, :cond_4

    .line 342
    invoke-interface {v14, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 343
    const-string v5, "itemType"

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 344
    :goto_1
    invoke-interface {v14}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 345
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 346
    sget-object v7, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_LONG_COLS:[Ljava/lang/String;

    invoke-static {v14, v6, v7}, Lnet/oneplus/h2launcher/LayoutBackupManager;->putLongColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 347
    sget-object v7, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_INT_COLS:[Ljava/lang/String;

    invoke-static {v14, v6, v7}, Lnet/oneplus/h2launcher/LayoutBackupManager;->putIntColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 348
    sget-object v7, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_STR_COLS:[Ljava/lang/String;

    invoke-static {v14, v6, v7}, Lnet/oneplus/h2launcher/LayoutBackupManager;->putStringColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 349
    const/4 v7, 0x2

    if-ltz v4, :cond_2

    invoke-interface {v14, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-nez v8, :cond_2

    .line 350
    invoke-interface {v14, v4}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v8

    .line 351
    if-eqz v8, :cond_2

    array-length v9, v8

    if-lez v9, :cond_2

    .line 352
    invoke-static {v8, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 355
    :cond_2
    if-ltz v5, :cond_3

    invoke-interface {v14, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v7, :cond_3

    .line 356
    add-int/lit8 v3, v3, 0x1

    .line 358
    :cond_3
    invoke-virtual {v15, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 359
    goto :goto_1

    .line 362
    :cond_4
    if-eqz v14, :cond_5

    .line 363
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 367
    :cond_5
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 368
    const-string v4, "format"

    const-string v5, "h2launcher_layout_backup"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 369
    const-string v4, "version"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 370
    const-string v4, "name"

    move-object/from16 v5, p1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    const-string v4, "auto"

    move/from16 v5, p2

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 372
    const-string v4, "createdAt"

    move-wide/from16 v5, p5

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 373
    const-string v4, "gridColumns"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 374
    const-string v4, "gridRows"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 375
    const-string v4, "layoutStyle"

    invoke-static {}, Lnet/oneplus/h2launcher/oos/StyleManager;->getLayoutStyle()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 376
    const-string v4, "primaryProfileId"

    invoke-static/range {p0 .. p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentUserSerial(Landroid/content/Context;)J

    move-result-wide v5

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 377
    const-string v4, "screenCount"

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 378
    const-string v4, "itemCount"

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 379
    const-string v4, "folderCount"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 380
    const-string v3, "screens"

    invoke-virtual {v2, v3, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 381
    const-string v3, "favorites"

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 382
    const-string v3, "settings"

    move-object/from16 v4, p0

    invoke-static {v4, v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->captureSettings(Landroid/content/Context;II)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 383
    return-object v2

    .line 362
    :catchall_1
    move-exception v0

    if-eqz v14, :cond_6

    .line 363
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 365
    :cond_6
    throw v0

    .line 331
    :catchall_2
    move-exception v0

    :goto_2
    if-eqz v14, :cond_7

    .line 332
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 334
    :cond_7
    throw v0
.end method

.method private static captureSettings(Landroid/content/Context;II)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 387
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 389
    const-string v1, "icon_pack_shared_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 390
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 391
    const-string v4, "desktop_grid_columns"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 392
    const-string p1, "desktop_grid_rows"

    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 393
    const-string p1, "current_icon_size"

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 394
    const/4 p2, 0x2

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 396
    :cond_0
    const-string p1, "icon_pack_saved"

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2

    const-string v4, "SYSTEM_DEFAULT_ICONS"

    if-eqz p2, :cond_1

    .line 397
    invoke-interface {v1, p1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 399
    :cond_1
    const-string p1, "current_icon_pack"

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 400
    invoke-interface {v1, p1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 402
    :cond_2
    const-string p1, "iconPackPrefs"

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 404
    const-string p1, "gesture_settings"

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 405
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 406
    move v1, v2

    :goto_0
    sget-object v3, Lnet/oneplus/h2launcher/LayoutBackupManager;->GESTURE_BOOL_KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_4

    .line 407
    sget-object v3, Lnet/oneplus/h2launcher/LayoutBackupManager;->GESTURE_BOOL_KEYS:[Ljava/lang/String;

    aget-object v3, v3, v1

    .line 408
    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 409
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 406
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 412
    :cond_4
    const-string p1, "gesturePrefs"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 414
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 415
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 416
    const-string v1, "pref_search_bar_style"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    const-string v4, ""

    if-eqz v3, :cond_5

    .line 417
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 419
    :cond_5
    const-string v1, "pref_wallpaper_color"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 420
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 422
    :cond_6
    const-string v1, "pref_lockscreen_clock_style"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 423
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 425
    :cond_7
    const-string v1, "pref_weather"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 426
    const/4 v3, 0x1

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {p2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 428
    :cond_8
    const-string v1, "pref_welcome_title"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 429
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 431
    :cond_9
    const-string v1, "oneplus_blur_wallpaper_settings"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 432
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 434
    :cond_a
    const-string p1, "defaultPrefs"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 436
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getSharedPreferencesKey()Ljava/lang/String;

    move-result-object p1

    .line 437
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 438
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 439
    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 440
    const-string p1, "clock_style"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 441
    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 444
    :cond_b
    const-string p0, "launcherPrefs"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 445
    return-object v0
.end method

.method public static createAutoBackupBeforeGridSwitch(Landroid/content/Context;II)V
    .locals 8

    .line 563
    if-nez p0, :cond_0

    .line 564
    return-void

    .line 567
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 568
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 569
    :try_start_1
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridColumns(Landroid/content/Context;)I

    move-result v1

    .line 570
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridRows(Landroid/content/Context;)I

    move-result v2

    .line 571
    if-ne v1, p1, :cond_1

    if-ne v2, p2, :cond_1

    .line 572
    monitor-exit v0

    return-void

    .line 574
    :cond_1
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentLayoutStatsInternal(Landroid/content/Context;)[I

    move-result-object v3

    .line 575
    const/4 v4, 0x3

    aget v3, v3, v4

    if-gtz v3, :cond_2

    .line 576
    monitor-exit v0

    return-void

    .line 578
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Auto ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u00d7"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2192 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u00d7"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 580
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 581
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    .line 578
    const v5, 0x7f0b0158

    invoke-static {p0, v5, v3, v4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 582
    const/4 v4, 0x1

    invoke-static {p0, v3, v4, v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->saveSnapshotLocked(Landroid/content/Context;Ljava/lang/String;ZII)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    .line 583
    const-string p0, "LayoutBackupManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Auto-backed up layout before switch: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    monitor-exit v0

    .line 587
    goto :goto_0

    .line 584
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 585
    :catchall_1
    move-exception p0

    .line 586
    const-string p1, "LayoutBackupManager"

    const-string p2, "Auto backup before grid switch failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 588
    :goto_0
    return-void
.end method

.method public static createAutoBackupBeforeRestore(Landroid/content/Context;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    .locals 7

    .line 592
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 593
    sget-object v1, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 594
    :try_start_1
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridColumns(Landroid/content/Context;)I

    move-result v2

    .line 595
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridRows(Landroid/content/Context;)I

    move-result v3

    .line 596
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentLayoutStatsInternal(Landroid/content/Context;)[I

    move-result-object v4

    .line 597
    const/4 v5, 0x3

    aget v4, v4, v5

    if-gtz v4, :cond_0

    .line 598
    monitor-exit v1

    return-object v0

    .line 600
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Auto before restore ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u00d7"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 602
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 600
    const v6, 0x7f0b0159

    invoke-static {p0, v6, v4, v5}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 603
    const/4 v5, 0x1

    invoke-static {p0, v4, v5, v2, v3}, Lnet/oneplus/h2launcher/LayoutBackupManager;->saveSnapshotLocked(Landroid/content/Context;Ljava/lang/String;ZII)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 604
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 605
    :catchall_1
    move-exception p0

    .line 606
    const-string v1, "LayoutBackupManager"

    const-string v2, "Auto backup before restore failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 607
    return-object v0
.end method

.method public static createManualBackup(Landroid/content/Context;Ljava/lang/String;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 547
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 548
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 549
    :try_start_0
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridColumns(Landroid/content/Context;)I

    move-result v1

    .line 550
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridRows(Landroid/content/Context;)I

    move-result v2

    .line 551
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 552
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 553
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->formatShortDate(J)Ljava/lang/String;

    move-result-object p1

    .line 554
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u00d7"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Backup "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 556
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 554
    const v4, 0x7f0b0157

    invoke-static {p0, v4, v3, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 558
    :cond_1
    const/4 v3, 0x0

    invoke-static {p0, p1, v3, v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->saveSnapshotLocked(Landroid/content/Context;Ljava/lang/String;ZII)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 559
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static deleteBackup(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    .line 714
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 715
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 717
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 718
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    :try_start_1
    monitor-exit v0

    return v1

    .line 719
    :catchall_0
    move-exception p0

    .line 720
    const-string v2, "LayoutBackupManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to delete backup: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 721
    monitor-exit v0

    return v1

    .line 723
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method

.method public static exportBackupToUri(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 749
    if-eqz p2, :cond_4

    .line 752
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 754
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 755
    :try_start_0
    invoke-static {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 756
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 759
    invoke-static {p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readFileBytes(Ljava/io/File;)[B

    move-result-object p1

    .line 760
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 761
    nop

    .line 763
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    .line 764
    if-eqz v0, :cond_1

    .line 767
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 768
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 770
    if-eqz v0, :cond_0

    .line 772
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 774
    :goto_0
    goto :goto_1

    .line 773
    :catch_0
    move-exception p0

    goto :goto_0

    .line 777
    :cond_0
    :goto_1
    return-void

    .line 765
    :cond_1
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to open output stream"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 770
    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    .line 772
    :try_start_4
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 774
    goto :goto_2

    .line 773
    :catch_1
    move-exception p1

    .line 776
    :cond_2
    :goto_2
    throw p0

    .line 757
    :cond_3
    :try_start_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Backup file not found"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 760
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0

    .line 750
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Target URI is null"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static formatShortDate(J)Ljava/lang/String;
    .locals 3

    .line 164
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getBackupCount(Landroid/content/Context;)I
    .locals 5

    .line 653
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 654
    return v0

    .line 657
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 658
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 659
    if-nez p0, :cond_1

    .line 660
    return v0

    .line 662
    :cond_1
    nop

    .line 663
    move v1, v0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_3

    .line 664
    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    .line 665
    add-int/lit8 v2, v2, 0x1

    .line 663
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 668
    :cond_3
    return v2

    .line 669
    :catchall_0
    move-exception p0

    .line 670
    return v0
.end method

.method private static getBackupDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 123
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "layout_backups"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 124
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 125
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 127
    :cond_0
    return-object v0
.end method

.method private static getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-static {p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->isSafeFileName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 144
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 145
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 149
    return-object v0

    .line 147
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid backup path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid backup file name"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getCurrentLayoutStats(Landroid/content/Context;)[I
    .locals 0

    .line 710
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentLayoutStatsInternal(Landroid/content/Context;)[I

    move-result-object p0

    return-object p0
.end method

.method private static getCurrentLayoutStatsInternal(Landroid/content/Context;)[I
    .locals 8

    .line 675
    const-string v0, "SELECT COUNT(*) FROM "

    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridColumns(Landroid/content/Context;)I

    move-result v1

    .line 676
    invoke-static {p0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridRows(Landroid/content/Context;)I

    move-result p0

    .line 677
    nop

    .line 678
    nop

    .line 680
    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 681
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getWorkspaceScreensTable()Ljava/lang/String;

    move-result-object v4

    .line 682
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getFavoritesTable()Ljava/lang/String;

    move-result-object v5

    .line 683
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 684
    if-eqz v4, :cond_1

    .line 686
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 687
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 686
    :cond_0
    move v7, v2

    .line 690
    :goto_0
    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 691
    goto :goto_1

    .line 690
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 691
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 684
    :cond_1
    move v7, v2

    .line 693
    :goto_1
    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v6}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 694
    if-eqz v0, :cond_3

    .line 696
    :try_start_5
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 697
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 700
    :cond_2
    :try_start_6
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 701
    goto :goto_2

    .line 700
    :catchall_1
    move-exception v3

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 701
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 705
    :cond_3
    :goto_2
    goto :goto_4

    .line 703
    :catchall_2
    move-exception v0

    move v3, v2

    move v2, v7

    goto :goto_3

    :catchall_3
    move-exception v0

    move v3, v2

    .line 704
    :goto_3
    const-string v4, "LayoutBackupManager"

    const-string v5, "Failed to query current layout stats"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v7, v2

    move v2, v3

    .line 706
    :goto_4
    filled-new-array {v1, p0, v7, v2}, [I

    move-result-object p0

    return-object p0
.end method

.method private static getCurrentUserSerial(Landroid/content/Context;)J
    .locals 2

    .line 169
    :try_start_0
    invoke-static {p0}, Lnet/oneplus/h2launcher/compat/UserManagerCompat;->getInstance(Landroid/content/Context;)Lnet/oneplus/h2launcher/compat/UserManagerCompat;

    move-result-object p0

    .line 170
    invoke-static {}, Lnet/oneplus/h2launcher/compat/UserHandleCompat;->myUserHandle()Lnet/oneplus/h2launcher/compat/UserHandleCompat;

    move-result-object v0

    .line 171
    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {p0, v0}, Lnet/oneplus/h2launcher/compat/UserManagerCompat;->getSerialNumberForUser(Lnet/oneplus/h2launcher/compat/UserHandleCompat;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 176
    :cond_0
    goto :goto_0

    .line 174
    :catchall_0
    move-exception p0

    .line 175
    const-string v0, "LayoutBackupManager"

    const-string v1, "Failed to get user serial number"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    :goto_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static getDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getLauncherProvider()Lnet/oneplus/h2launcher/LauncherProvider;

    move-result-object v0

    .line 182
    if-eqz v0, :cond_1

    .line 185
    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LauncherProvider;->getWritableDatabaseForBackup()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 186
    if-eqz v0, :cond_0

    .line 189
    return-object v0

    .line 187
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Database unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "LauncherProvider unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static importBackupFromUri(Landroid/content/Context;Landroid/net/Uri;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 780
    if-eqz p1, :cond_6

    .line 783
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 784
    nop

    .line 787
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 788
    if-eqz v0, :cond_4

    .line 791
    const/high16 p1, 0x1000000

    invoke-static {v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readAllBytes(Ljava/io/InputStream;I)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 793
    if-eqz v0, :cond_0

    .line 795
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 797
    :goto_0
    goto :goto_1

    .line 796
    :catch_0
    move-exception v0

    goto :goto_0

    .line 803
    :cond_0
    :goto_1
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    .line 806
    nop

    .line 807
    invoke-static {p0, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->validateBackupJson(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 809
    const-string p1, "gridColumns"

    const/4 v2, 0x4

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 810
    const-string v2, "gridRows"

    const/4 v3, 0x5

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 811
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 813
    :try_start_3
    const-string v5, "auto"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 814
    const-string v5, "name"

    const-string v6, ""

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 815
    invoke-static {v3, v4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->formatShortDate(J)Ljava/lang/String;

    move-result-object v5

    .line 816
    const-string v6, "name"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\u00d7"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Backup "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 818
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 816
    const v8, 0x7f0b0157

    invoke-static {p0, v8, v7, v5}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 820
    :cond_1
    const-string v5, "createdAt"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v5, v8, v6

    if-gtz v5, :cond_2

    .line 821
    const-string v5, "createdAt"

    invoke-virtual {v1, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    .line 825
    :cond_2
    nop

    .line 827
    sget-object v5, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 828
    :try_start_4
    invoke-static {v0, v3, v4, p1, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->buildFileName(ZJII)Ljava/lang/String;

    move-result-object v0

    .line 829
    new-instance v6, Ljava/io/File;

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 830
    const/4 v0, 0x1

    .line 831
    :goto_2
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 832
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "manual_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".json"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 833
    new-instance v7, Ljava/io/File;

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 834
    add-int/lit8 v0, v0, 0x1

    move-object v6, v7

    goto :goto_2

    .line 836
    :cond_3
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {v6, p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->writeFileAtomically(Ljava/io/File;[B)V

    .line 837
    invoke-static {v6, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->parseEntryFromJson(Ljava/io/File;Lorg/json/JSONObject;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object p0

    monitor-exit v5

    return-object p0

    .line 838
    :catchall_0
    move-exception p0

    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0

    .line 823
    :catch_1
    move-exception p0

    .line 824
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Failed to normalize imported backup"

    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 804
    :catch_2
    move-exception p1

    .line 805
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid H2Launcher backup file"

    new-array v0, v0, [Ljava/lang/Object;

    const v3, 0x7f0b0167

    invoke-static {p0, v3, v2, v0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 789
    :cond_4
    :try_start_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to open input stream"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 793
    :catchall_1
    move-exception p0

    if-eqz v0, :cond_5

    .line 795
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 797
    goto :goto_3

    .line 796
    :catch_3
    move-exception p1

    .line 799
    :cond_5
    :goto_3
    throw p0

    .line 781
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Source URI is null"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isIconPackInstalled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 842
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string v0, "SYSTEM_DEFAULT_ICONS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 846
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 847
    return v1

    .line 848
    :catch_0
    move-exception p0

    .line 849
    return v0

    .line 843
    :cond_1
    :goto_0
    return v1
.end method

.method private static isSafeFileName(Ljava/lang/String;)Z
    .locals 2

    .line 131
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 132
    return v1

    .line 134
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 137
    :cond_1
    const-string v0, ".json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 135
    :cond_2
    :goto_0
    return v1
.end method

.method public static listBackups(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;",
            ">;"
        }
    .end annotation

    .line 646
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 647
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_0
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->listBackupsLocked(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 649
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static listBackupsLocked(Landroid/content/Context;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;",
            ">;"
        }
    .end annotation

    .line 612
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 613
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 614
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 615
    if-nez p0, :cond_0

    .line 616
    return-object v0

    .line 618
    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_4

    .line 619
    aget-object v2, p0, v1

    .line 620
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 621
    goto :goto_1

    .line 624
    :cond_1
    :try_start_0
    invoke-static {v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readFileBytes(Ljava/io/File;)[B

    move-result-object v3

    .line 625
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 626
    const-string v3, "h2launcher_layout_backup"

    const-string v5, "format"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 627
    invoke-static {v2, v4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->parseEntryFromJson(Ljava/io/File;Lorg/json/JSONObject;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 631
    :cond_2
    goto :goto_1

    .line 629
    :catchall_0
    move-exception v3

    .line 630
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skipping unreadable backup file: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "LayoutBackupManager"

    invoke-static {v4, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 618
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 633
    :cond_4
    new-instance p0, Lnet/oneplus/h2launcher/LayoutBackupManager$1;

    invoke-direct {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 642
    return-object v0
.end method

.method private static matchesProvider(Landroid/content/ComponentName;Ljava/lang/String;)Z
    .locals 2

    .line 854
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 857
    :cond_0
    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p1

    .line 858
    if-nez p1, :cond_1

    .line 859
    return v0

    .line 861
    :cond_1
    invoke-virtual {p0, p1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 855
    :cond_2
    :goto_0
    return v0
.end method

.method private static parseEntryFromJson(Ljava/io/File;Lorg/json/JSONObject;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    .locals 4

    .line 270
    new-instance v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {v0}, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;-><init>()V

    .line 271
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    .line 272
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->id:Ljava/lang/String;

    .line 273
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    iput-wide v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileSize:J

    .line 274
    const-string v1, "name"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    .line 275
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "auto_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "auto"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->auto:Z

    .line 276
    const-string v1, "createdAt"

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    .line 277
    const-string p0, "gridColumns"

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridColumns:I

    .line 278
    const-string p0, "gridRows"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridRows:I

    .line 279
    const-string p0, "layoutStyle"

    const/4 v2, 0x1

    invoke-virtual {p1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->layoutStyle:I

    .line 280
    const-string p0, "screens"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 281
    const-string v2, "favorites"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 282
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    const-string v3, "screenCount"

    invoke-virtual {p1, v3, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->screenCount:I

    .line 283
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    goto :goto_1

    :cond_1
    move p0, v1

    :goto_1
    const-string v2, "itemCount"

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->itemCount:I

    .line 284
    const-string p0, "folderCount"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->folderCount:I

    .line 285
    return-object v0
.end method

.method private static pruneAutoBackupsLocked(Landroid/content/Context;)V
    .locals 5

    .line 527
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->listBackupsLocked(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 528
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 529
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 530
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    .line 531
    iget-boolean v4, v3, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->auto:Z

    if-eqz v4, :cond_0

    .line 532
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 535
    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 537
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget-object v2, v2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    invoke-static {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 538
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 539
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 542
    :cond_2
    goto :goto_2

    .line 541
    :catchall_0
    move-exception v2

    .line 535
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 544
    :cond_3
    return-void
.end method

.method private static putIntColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 458
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 459
    aget-object v1, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 460
    if-ltz v1, :cond_0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 461
    aget-object v2, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 458
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 464
    :cond_1
    return-void
.end method

.method private static putLongColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 449
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 450
    aget-object v1, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 451
    if-ltz v1, :cond_0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 452
    aget-object v2, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 449
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 455
    :cond_1
    return-void
.end method

.method private static putStringColumns(Landroid/database/Cursor;Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 467
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 468
    aget-object v1, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 469
    if-ltz v1, :cond_0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 470
    aget-object v2, p2, v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 473
    :cond_1
    return-void
.end method

.method private static readAllBytes(Ljava/io/InputStream;I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 251
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 252
    const/4 v2, 0x0

    move v3, v2

    .line 254
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 255
    add-int/2addr v3, v4

    .line 256
    if-gt v3, p1, :cond_0

    .line 259
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 257
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Backup file exceeds maximum allowed size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 261
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readFileBytes(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 232
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    const-wide/32 v2, 0x1000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    .line 235
    nop

    .line 237
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 238
    const/high16 p0, 0x1000000

    :try_start_1
    invoke-static {v1, p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readAllBytes(Ljava/io/InputStream;I)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    nop

    .line 242
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 244
    goto :goto_0

    .line 243
    :catch_0
    move-exception v0

    .line 238
    :goto_0
    return-object p0

    .line 240
    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v0, :cond_0

    .line 242
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 244
    goto :goto_2

    .line 243
    :catch_1
    move-exception v0

    .line 246
    :cond_0
    :goto_2
    throw p0

    .line 233
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Backup file size out of range"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readIntColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V
    .locals 3

    .line 485
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 486
    aget-object v1, p2, v0

    .line 487
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 488
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 485
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 491
    :cond_1
    return-void
.end method

.method private static readLongColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V
    .locals 4

    .line 476
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 477
    aget-object v1, p2, v0

    .line 478
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 479
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 476
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 482
    :cond_1
    return-void
.end method

.method private static readStringColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V
    .locals 3

    .line 494
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 495
    aget-object v1, p2, v0

    .line 496
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 497
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 500
    :cond_1
    return-void
.end method

.method public static renameBackup(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 727
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 730
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 731
    sget-object v0, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 733
    :try_start_0
    invoke-static {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 734
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    .line 735
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v1

    .line 737
    :cond_1
    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readFileBytes(Ljava/io/File;)[B

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 738
    const-string v3, "name"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 739
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p0, p2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->writeFileAtomically(Ljava/io/File;[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 740
    :try_start_3
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 741
    :catchall_0
    move-exception p0

    .line 742
    const-string p2, "LayoutBackupManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to rename backup: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 743
    monitor-exit v0

    return v1

    .line 745
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    .line 728
    :cond_2
    :goto_0
    return v1
.end method

.method public static restoreBackup(Landroid/content/Context;Ljava/lang/String;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 865
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 867
    sget-object v2, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 868
    move-object/from16 v0, p1

    :try_start_0
    invoke-static {v1, v0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 869
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-eqz v3, :cond_22

    .line 873
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-static {v0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readFileBytes(Ljava/io/File;)[B

    move-result-object v0

    const-string v6, "UTF-8"

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 876
    nop

    .line 877
    :try_start_2
    invoke-static {v1, v4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->validateBackupJson(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 878
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 881
    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->createAutoBackupBeforeRestore(Landroid/content/Context;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    .line 883
    sget-object v5, Lnet/oneplus/h2launcher/LayoutBackupManager;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 884
    :try_start_3
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getLauncherProvider()Lnet/oneplus/h2launcher/LauncherProvider;

    move-result-object v0

    .line 885
    if-eqz v0, :cond_21

    .line 888
    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LauncherProvider;->getWritableDatabaseForBackup()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 889
    if-eqz v2, :cond_20

    .line 893
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getWorkspaceScreensTable()Ljava/lang/String;

    move-result-object v6

    .line 894
    invoke-static {}, Lnet/oneplus/h2launcher/launcherProviderHelper/LauncherProviderUtil;->getFavoritesTable()Ljava/lang/String;

    move-result-object v7

    .line 895
    const-string v8, "screens"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 896
    const-string v9, "favorites"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 897
    const-string v10, "gridColumns"

    const/4 v11, 0x4

    invoke-virtual {v4, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 898
    const-string v12, "gridRows"

    const/4 v13, 0x5

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 899
    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentUserSerial(Landroid/content/Context;)J

    move-result-wide v13

    .line 900
    const-string v15, "primaryProfileId"

    invoke-virtual {v4, v15, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v15

    .line 901
    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v11

    .line 903
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 905
    const/4 v3, 0x0

    :try_start_4
    invoke-virtual {v2, v6, v3, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 906
    invoke-virtual {v2, v7, v3, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 908
    const/4 v3, 0x0

    :goto_0
    move-object/from16 v17, v0

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_1

    .line 909
    invoke-virtual {v8, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 910
    if-nez v0, :cond_0

    .line 911
    move-object/from16 v18, v8

    move/from16 v19, v12

    goto :goto_1

    .line 913
    :cond_0
    move-object/from16 v18, v8

    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 914
    move/from16 v19, v12

    sget-object v12, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_LONG_COLS:[Ljava/lang/String;

    invoke-static {v0, v8, v12}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readLongColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V

    .line 915
    sget-object v12, Lnet/oneplus/h2launcher/LayoutBackupManager;->SCREEN_INT_COLS:[Ljava/lang/String;

    invoke-static {v0, v8, v12}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readIntColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V

    .line 916
    const/4 v0, 0x0

    invoke-virtual {v2, v6, v0, v8}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 908
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v17

    move-object/from16 v8, v18

    move/from16 v12, v19

    goto :goto_0

    .line 919
    :cond_1
    move/from16 v19, v12

    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_a

    .line 920
    invoke-virtual {v9, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 921
    if-nez v3, :cond_2

    .line 922
    move-object/from16 v20, v9

    goto/16 :goto_5

    .line 924
    :cond_2
    const-string v8, "itemType"

    const/4 v12, 0x0

    invoke-virtual {v3, v8, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 925
    const-string v12, "appWidgetId"

    const/4 v6, -0x1

    invoke-virtual {v3, v12, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 926
    const/4 v6, 0x4

    if-ne v8, v6, :cond_5

    const/4 v8, -0x1

    if-eq v12, v8, :cond_5

    .line 927
    invoke-virtual {v11, v12}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v8

    .line 928
    const-string v6, "appWidgetProvider"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "appWidgetProvider"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 929
    const-string v6, "appWidgetProvider"

    move-object/from16 v20, v9

    const/4 v9, 0x0

    invoke-virtual {v3, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    .line 928
    :cond_3
    move-object/from16 v20, v9

    .line 929
    const/4 v6, 0x0

    .line 930
    :goto_3
    if-eqz v8, :cond_4

    if-eqz v6, :cond_6

    iget-object v8, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-static {v8, v6}, Lnet/oneplus/h2launcher/LayoutBackupManager;->matchesProvider(Landroid/content/ComponentName;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 931
    :cond_4
    const-string v3, "LayoutBackupManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Skipping stale widget on restore: id="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " expected="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    goto :goto_5

    .line 926
    :cond_5
    move-object/from16 v20, v9

    .line 936
    :cond_6
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 937
    sget-object v8, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_LONG_COLS:[Ljava/lang/String;

    invoke-static {v3, v6, v8}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readLongColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V

    .line 938
    sget-object v8, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_INT_COLS:[Ljava/lang/String;

    invoke-static {v3, v6, v8}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readIntColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V

    .line 939
    sget-object v8, Lnet/oneplus/h2launcher/LayoutBackupManager;->FAV_STR_COLS:[Ljava/lang/String;

    invoke-static {v3, v6, v8}, Lnet/oneplus/h2launcher/LayoutBackupManager;->readStringColumns(Lorg/json/JSONObject;Landroid/content/ContentValues;[Ljava/lang/String;)V

    .line 941
    const-string v8, "profileId"

    invoke-virtual {v6, v8}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 942
    const-string v8, "profileId"

    invoke-virtual {v6, v8}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 943
    cmp-long v8, v8, v15

    if-nez v8, :cond_7

    .line 944
    const-string v8, "profileId"

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 946
    :cond_7
    goto :goto_4

    .line 947
    :cond_8
    const-string v8, "profileId"

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 950
    :goto_4
    const-string v8, "icon"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    const-string v8, "icon"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 951
    const-string v8, "icon"

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 952
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 953
    const/4 v8, 0x2

    invoke-static {v3, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 954
    const-string v8, "icon"

    invoke-virtual {v6, v8, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 957
    :cond_9
    const/4 v3, 0x0

    invoke-virtual {v2, v7, v3, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 919
    :goto_5
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v9, v20

    goto/16 :goto_2

    .line 960
    :cond_a
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 962
    :try_start_5
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 963
    nop

    .line 966
    const-string v0, "settings"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 967
    nop

    .line 968
    nop

    .line 970
    const-string v2, "icon_pack_shared_preferences"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 971
    const-string v3, "desktop_grid_columns"

    invoke-interface {v2, v3, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 972
    const-string v3, "desktop_grid_rows"

    move/from16 v4, v19

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 973
    if-eqz v0, :cond_d

    .line 974
    const-string v3, "iconPackPrefs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 975
    if-eqz v3, :cond_d

    .line 976
    const-string v4, "current_icon_size"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 977
    const-string v4, "current_icon_size"

    const-string v6, "current_icon_size"

    const/4 v7, 0x2

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 979
    :cond_b
    const-string v4, "icon_pack_saved"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 980
    const-string v4, "icon_pack_saved"

    const-string v6, "SYSTEM_DEFAULT_ICONS"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 981
    invoke-static {v1, v3}, Lnet/oneplus/h2launcher/LayoutBackupManager;->isIconPackInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 982
    const-string v3, "SYSTEM_DEFAULT_ICONS"

    .line 984
    :cond_c
    const-string v4, "icon_pack_saved"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 985
    const-string v4, "current_icon_pack"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 989
    :cond_d
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 991
    const/4 v2, 0x1

    if-eqz v0, :cond_19

    .line 992
    const-string v3, "gesturePrefs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 993
    if-eqz v3, :cond_10

    .line 994
    const-string v4, "gesture_settings"

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 995
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_6
    sget-object v8, Lnet/oneplus/h2launcher/LayoutBackupManager;->GESTURE_BOOL_KEYS:[Ljava/lang/String;

    array-length v8, v8

    if-ge v6, v8, :cond_f

    .line 996
    sget-object v8, Lnet/oneplus/h2launcher/LayoutBackupManager;->GESTURE_BOOL_KEYS:[Ljava/lang/String;

    aget-object v8, v8, v6

    .line 997
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 998
    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 999
    invoke-interface {v4, v8, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1000
    const-string v9, "shelf_enabled_saved"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 1001
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    .line 995
    :cond_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 1005
    :cond_f
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_7

    .line 993
    :cond_10
    const/4 v7, 0x0

    .line 1008
    :goto_7
    const-string v3, "defaultPrefs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1009
    if-eqz v3, :cond_17

    .line 1010
    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 1011
    const-string v6, "pref_search_bar_style"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 1012
    const-string v6, "pref_search_bar_style"

    const-string v8, "pref_search_bar_style"

    const-string v9, ""

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1014
    :cond_11
    const-string v6, "pref_wallpaper_color"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 1015
    const-string v6, "pref_wallpaper_color"

    const-string v8, "pref_wallpaper_color"

    const-string v9, ""

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1017
    :cond_12
    const-string v6, "pref_lockscreen_clock_style"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 1018
    const-string v6, "pref_lockscreen_clock_style"

    const-string v8, "pref_lockscreen_clock_style"

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1020
    :cond_13
    const-string v6, "pref_weather"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_14

    .line 1021
    const-string v6, "pref_weather"

    const-string v8, "pref_weather"

    invoke-virtual {v3, v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1023
    :cond_14
    const-string v6, "pref_welcome_title"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 1024
    const-string v6, "pref_welcome_title"

    const-string v8, "pref_welcome_title"

    const-string v9, ""

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1026
    :cond_15
    const-string v6, "oneplus_blur_wallpaper_settings"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_16

    .line 1027
    const-string v6, "oneplus_blur_wallpaper_settings"

    const-string v8, "oneplus_blur_wallpaper_settings"

    const-string v9, ""

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1029
    :cond_16
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1032
    :cond_17
    const-string v3, "launcherPrefs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1033
    if-eqz v0, :cond_18

    const-string v3, "clock_style"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 1034
    const-string v3, "clock_style"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v3, v0

    move-object v0, v7

    goto :goto_8

    .line 1039
    :cond_18
    move-object v0, v7

    const/4 v3, 0x0

    goto :goto_8

    .line 991
    :cond_19
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 1039
    :goto_8
    invoke-virtual/range {v17 .. v17}, Lnet/oneplus/h2launcher/LauncherProvider;->reloadOpenDatabaseHelper()V

    .line 1042
    const/4 v4, 0x0

    sput-object v4, Lnet/oneplus/h2launcher/Workspace;->mPortraitCellLayoutMetrics:Landroid/graphics/Rect;

    .line 1043
    sput-object v4, Lnet/oneplus/h2launcher/Workspace;->mLandscapeCellLayoutMetrics:Landroid/graphics/Rect;

    .line 1044
    new-instance v4, Lnet/oneplus/h2launcher/InvariantDeviceProfile;

    invoke-direct {v4, v1}, Lnet/oneplus/h2launcher/InvariantDeviceProfile;-><init>(Landroid/content/Context;)V

    .line 1045
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getInstance()Lnet/oneplus/h2launcher/LauncherAppState;

    move-result-object v6

    .line 1046
    invoke-virtual {v6, v4}, Lnet/oneplus/h2launcher/LauncherAppState;->setInvariantDeviceProfile(Lnet/oneplus/h2launcher/InvariantDeviceProfile;)V

    .line 1048
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getSharedPreferencesKey()Ljava/lang/String;

    move-result-object v7

    .line 1049
    const/4 v8, 0x0

    invoke-virtual {v1, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    .line 1050
    const-string v9, "EMPTY_DATABASE_CREATED"

    invoke-interface {v7, v9, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1051
    const-string v8, "migration_src_workspace_size"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v4, Lnet/oneplus/h2launcher/InvariantDeviceProfile;->numColumns:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v4, Lnet/oneplus/h2launcher/InvariantDeviceProfile;->numRows:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1052
    const-string v8, "migration_src_hotseat_size"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v4, Lnet/oneplus/h2launcher/InvariantDeviceProfile;->numHotseatIcons:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v4, v4, Lnet/oneplus/h2launcher/InvariantDeviceProfile;->hotseatAllAppsRank:I

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1053
    const-string v4, "migration_widget_min_size"

    invoke-interface {v7, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1054
    if-eqz v3, :cond_1a

    .line 1055
    const-string v4, "clock_style"

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v7, v4, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1057
    :cond_1a
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 1060
    if-eqz v0, :cond_1b

    .line 1062
    :try_start_6
    new-instance v4, Landroid/content/Intent;

    const-string v7, "net.oneplus.h2launcher.action.SHELF_ENABLED_CHANGED"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1063
    const-string v7, "net.oneplus.h2launcher.extra.SHELF_ENABLED"

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v4, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1064
    invoke-virtual {v1, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1066
    goto :goto_9

    .line 1065
    :catchall_0
    move-exception v0

    .line 1069
    :cond_1b
    :goto_9
    :try_start_7
    invoke-static {v1}, Lnet/oneplus/h2launcher/util/WallpaperComposer;->reloadBlurWallpaper(Landroid/content/Context;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 1071
    goto :goto_a

    .line 1070
    :catchall_1
    move-exception v0

    .line 1072
    :goto_a
    if-eqz v3, :cond_1d

    .line 1074
    :try_start_8
    invoke-static {}, Lnet/oneplus/h2launcher/internalwidget/clock/ClockWidget;->getInstance()Lnet/oneplus/h2launcher/internalwidget/clock/ClockWidget;

    move-result-object v0

    .line 1075
    if-eqz v0, :cond_1c

    .line 1076
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/oneplus/h2launcher/internalwidget/clock/ClockWidget;->setClockStyle(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 1079
    :cond_1c
    goto :goto_b

    .line 1078
    :catchall_2
    move-exception v0

    .line 1082
    :cond_1d
    :goto_b
    :try_start_9
    invoke-virtual {v6}, Lnet/oneplus/h2launcher/LauncherAppState;->getAssetCache()Lnet/oneplus/h2launcher/AssetCache;

    move-result-object v0

    .line 1083
    if-eqz v0, :cond_1e

    .line 1084
    invoke-virtual {v0}, Lnet/oneplus/h2launcher/AssetCache;->updateDbIconsForIconPackChanged()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1087
    :cond_1e
    goto :goto_c

    .line 1086
    :catchall_3
    move-exception v0

    .line 1089
    :goto_c
    :try_start_a
    invoke-virtual {v6}, Lnet/oneplus/h2launcher/LauncherAppState;->getModel()Lnet/oneplus/h2launcher/LauncherModel;

    move-result-object v0

    .line 1090
    if-eqz v0, :cond_1f

    .line 1091
    invoke-virtual {v0, v2, v2}, Lnet/oneplus/h2launcher/LauncherModel;->resetLoadedState(ZZ)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 1094
    :cond_1f
    goto :goto_d

    .line 1093
    :catchall_4
    move-exception v0

    .line 1095
    :goto_d
    :try_start_b
    monitor-exit v5

    .line 1096
    return-void

    .line 962
    :catchall_5
    move-exception v0

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 963
    throw v0

    .line 890
    :cond_20
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Database unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 886
    :cond_21
    new-instance v0, Ljava/io/IOException;

    const-string v1, "LauncherProvider unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1095
    :catchall_6
    move-exception v0

    monitor-exit v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    throw v0

    .line 874
    :catch_0
    move-exception v0

    .line 875
    :try_start_c
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Invalid H2Launcher backup file"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    const v6, 0x7f0b0167

    invoke-static {v1, v6, v4, v5}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 870
    :cond_22
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Backup file not found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 878
    :catchall_7
    move-exception v0

    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    throw v0
.end method

.method private static varargs safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 154
    if-eqz p3, :cond_0

    :try_start_0
    array-length v0, p3

    if-lez v0, :cond_0

    .line 155
    invoke-virtual {p0, p1, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 157
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 158
    :catchall_0
    move-exception p0

    .line 159
    return-object p2
.end method

.method private static saveSnapshotLocked(Landroid/content/Context;Ljava/lang/String;ZII)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 504
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 505
    invoke-static {p2, v5, v6, p3, p4}, Lnet/oneplus/h2launcher/LayoutBackupManager;->buildFileName(ZJII)Ljava/lang/String;

    move-result-object v0

    .line 506
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 507
    const/4 v0, 0x1

    move-object v7, v1

    move v1, v0

    .line 508
    :goto_0
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 509
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_0

    const-string v3, "auto_"

    goto :goto_1

    :cond_0
    const-string v3, "manual_"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 510
    new-instance v7, Ljava/io/File;

    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getBackupDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v7, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 511
    add-int/2addr v1, v0

    goto :goto_0

    .line 514
    :cond_1
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    :try_start_0
    invoke-static/range {v0 .. v6}, Lnet/oneplus/h2launcher/LayoutBackupManager;->buildSnapshotJson(Landroid/content/Context;Ljava/lang/String;ZIIJ)Lorg/json/JSONObject;

    move-result-object p1

    .line 515
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "UTF-8"

    invoke-virtual {p3, p4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    .line 516
    invoke-static {v7, p3}, Lnet/oneplus/h2launcher/LayoutBackupManager;->writeFileAtomically(Ljava/io/File;[B)V

    .line 517
    if-eqz p2, :cond_2

    .line 518
    invoke-static {p0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->pruneAutoBackupsLocked(Landroid/content/Context;)V

    .line 520
    :cond_2
    invoke-static {v7, p1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->parseEntryFromJson(Ljava/io/File;Lorg/json/JSONObject;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 521
    :catch_0
    move-exception p0

    .line 522
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Failed to serialize backup JSON"

    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static triggerLauncherRecreate(Landroid/app/Activity;)V
    .locals 3

    .line 1099
    if-nez p0, :cond_0

    .line 1100
    return-void

    .line 1103
    :cond_0
    :try_start_0
    invoke-static {}, Lnet/oneplus/h2launcher/LauncherAppState;->getInstance()Lnet/oneplus/h2launcher/LauncherAppState;

    move-result-object v0

    .line 1104
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LauncherAppState;->getLauncher()Lnet/oneplus/h2launcher/Launcher;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1105
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/Launcher;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/Launcher;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1106
    invoke-virtual {v0}, Lnet/oneplus/h2launcher/Launcher;->recreate()V

    goto :goto_1

    .line 1108
    :cond_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/oneplus/h2launcher/Launcher;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1109
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1110
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1114
    :goto_1
    goto :goto_2

    .line 1112
    :catchall_0
    move-exception v0

    .line 1113
    const-string v1, "LayoutBackupManager"

    const-string v2, "Failed to recreate launcher"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1115
    :goto_2
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 1116
    return-void
.end method

.method private static validateBackupJson(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x7f0b0167

    const-string v3, "Invalid H2Launcher backup file"

    invoke-static {p0, v2, v3, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->safeString(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 290
    const-string v1, "format"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 291
    const-string v2, "h2launcher_layout_backup"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 294
    const-string v1, "version"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 295
    const/4 v3, 0x1

    if-ne v1, v3, :cond_5

    .line 298
    const-string v1, "gridColumns"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 299
    const-string v4, "gridRows"

    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 300
    const/4 v4, 0x3

    const/4 v5, 0x5

    if-ne v1, v4, :cond_0

    if-eq v2, v5, :cond_1

    :cond_0
    const/4 v4, 0x4

    if-ne v1, v4, :cond_2

    if-eq v2, v5, :cond_1

    const/4 v1, 0x6

    if-eq v2, v1, :cond_1

    const/4 v1, 0x7

    if-ne v2, v1, :cond_2

    :cond_1
    move v0, v3

    .line 302
    :cond_2
    if-eqz v0, :cond_4

    .line 305
    const-string v0, "screens"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 306
    const-string v1, "favorites"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 307
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 310
    return-void

    .line 308
    :cond_3
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 303
    :cond_4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 296
    :cond_5
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 292
    :cond_6
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static writeFileAtomically(Ljava/io/File;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 194
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 195
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 197
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 198
    nop

    .line 200
    const/4 v0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 201
    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 202
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 204
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 206
    goto :goto_0

    .line 205
    :catchall_0
    move-exception p1

    .line 207
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 208
    nop

    .line 209
    :try_start_4
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 210
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 211
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 213
    :cond_1
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    .line 214
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Failed to rename temp backup file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 218
    :cond_3
    :goto_1
    nop

    .line 224
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 225
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 228
    :cond_4
    return-void

    .line 218
    :catchall_1
    move-exception p0

    move-object v0, v2

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    if-eqz v0, :cond_5

    .line 220
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 222
    goto :goto_3

    .line 221
    :catch_0
    move-exception p1

    .line 224
    :cond_5
    :goto_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 225
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 227
    :cond_6
    throw p0
.end method
