.class public Lnet/oneplus/h2launcher/LayoutBackupFragment;
.super Landroid/support/v4/app/Fragment;
.source "LayoutBackupFragment.java"


# static fields
.field private static final COLOR_ACCENT:I = 0x7f0e020b

.field private static final COLOR_BG:I = 0x7f0e00c3

.field private static final COLOR_CARD_BG:I = 0x7f0e00bc

.field private static final COLOR_DIVIDER:I = 0x7f0e02f9

.field private static final COLOR_SUBTITLE:I = 0x7f0e00bd

.field private static final COLOR_TEXT:I = 0x7f0e00be

.field private static final DIMEN_ACTIONBAR_HEIGHT:I = 0x7f0c002b

.field private static final DIMEN_STATUS_BAR_HEIGHT:I = 0x7f0c0138

.field private static final DRAWABLE_ACTIONBAR_RIPPLE:I = 0x7f020053

.field private static final DRAWABLE_BACK_GREY:I = 0x7f0200d7

.field private static final DRAWABLE_ROW_RIPPLE:I = 0x7f0201ae

.field private static final REQ_EXPORT:I = 0x1005

.field private static final REQ_IMPORT:I = 0x1006

.field private static final STR_ACTION_CREATE:I = 0x7f0b014a

.field private static final STR_ACTION_DELETE:I = 0x7f0b014f

.field private static final STR_ACTION_EXPORT:I = 0x7f0b014d

.field private static final STR_ACTION_IMPORT:I = 0x7f0b014b

.field private static final STR_ACTION_RENAME:I = 0x7f0b014e

.field private static final STR_ACTION_RESTORE:I = 0x7f0b014c

.field private static final STR_AUTO_HINT:I = 0x7f0b0151

.field private static final STR_CREATE_TITLE:I = 0x7f0b0155

.field private static final STR_CURRENT_SUMMARY:I = 0x7f0b0150

.field private static final STR_DEFAULT_NAME:I = 0x7f0b0157

.field private static final STR_DELETE_MESSAGE:I = 0x7f0b015d

.field private static final STR_DELETE_TITLE:I = 0x7f0b015c

.field private static final STR_EMPTY:I = 0x7f0b0152

.field private static final STR_IMPORT_PROMPT_MESSAGE:I = 0x7f0b0160

.field private static final STR_IMPORT_PROMPT_TITLE:I = 0x7f0b015f

.field private static final STR_ITEM_META:I = 0x7f0b0154

.field private static final STR_LATER:I = 0x7f0b0169

.field private static final STR_NAME_HINT:I = 0x7f0b0156

.field private static final STR_RENAME_TITLE:I = 0x7f0b015e

.field private static final STR_RESTORE_MESSAGE:I = 0x7f0b015b

.field private static final STR_RESTORE_NOW:I = 0x7f0b0168

.field private static final STR_RESTORE_TITLE:I = 0x7f0b015a

.field private static final STR_TAG_AUTO:I = 0x7f0b0153

.field private static final STR_TITLE:I = 0x7f0b0147

.field private static final STR_TOAST_CREATED:I = 0x7f0b0161

.field private static final STR_TOAST_DELETED:I = 0x7f0b0164

.field private static final STR_TOAST_EXPORTED:I = 0x7f0b0163

.field private static final STR_TOAST_FAILED:I = 0x7f0b0166

.field private static final STR_TOAST_RENAMED:I = 0x7f0b0165

.field private static final STR_TOAST_RESTORED:I = 0x7f0b0162


# instance fields
.field private mBusy:Z

.field private mListContainer:Landroid/widget/LinearLayout;

.field private final mMainHandler:Landroid/os/Handler;

.field private mPendingExportFileName:Ljava/lang/String;

.field private mSummaryView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 84
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mMainHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showCreateBackupDialog()V

    return-void
.end method

.method static synthetic access$100(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->startImportPicker()V

    return-void
.end method

.method static synthetic access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    return p1
.end method

.method static synthetic access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->refreshList()V

    return-void
.end method

.method static synthetic access$1300(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->performRestore(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method static synthetic access$200(Lnet/oneplus/h2launcher/LayoutBackupFragment;[ILjava/util/List;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->renderList([ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;
    .locals 0

    .line 35
    iget-object p0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showEntryActionsDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method static synthetic access$500(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->confirmRestore(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method static synthetic access$600(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->performCreateBackup(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->startExportPicker(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method static synthetic access$800(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showRenameDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method static synthetic access$900(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->confirmDelete(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    return-void
.end method

.method private confirmDelete(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 4

    .line 589
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 590
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 593
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 594
    const v2, 0x7f0b015c

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 595
    const v3, 0x7f0b015d

    invoke-virtual {p0, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 596
    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 597
    const v2, 0x7f0b014f

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    invoke-direct {v3, p0, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/app/Activity;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 625
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 626
    return-void

    .line 591
    :cond_1
    :goto_0
    return-void
.end method

.method private confirmRestore(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 7

    .line 629
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 630
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 633
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 634
    const v0, 0x7f0b015a

    invoke-virtual {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    iget v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridColumns:I

    .line 636
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridRows:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->screenCount:I

    .line 637
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->itemCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->folderCount:I

    .line 638
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v1

    .line 635
    const v2, 0x7f0b015b

    invoke-virtual {p0, v2, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 639
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 640
    const v1, 0x7f0b014c

    invoke-virtual {p0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$11;

    invoke-direct {v2, p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$11;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 646
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 647
    return-void

    .line 631
    :cond_1
    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 2

    .line 91
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 92
    if-nez v0, :cond_0

    .line 93
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1

    .line 95
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private getSystemDimen(Ljava/lang/String;II)I
    .locals 3

    .line 99
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 100
    if-nez v0, :cond_0

    .line 101
    return p3

    .line 103
    :cond_0
    const-string v1, "dimen"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 104
    if-eqz p1, :cond_1

    .line 105
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

    .line 107
    :cond_1
    if-eqz p2, :cond_2

    .line 109
    :try_start_0
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 110
    :catchall_0
    move-exception p1

    .line 113
    :cond_2
    return p3
.end method

.method private performCreateBackup(Ljava/lang/String;)V
    .locals 3

    .line 650
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 651
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 654
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 655
    const/4 v1, 0x1

    iput-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    .line 656
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    invoke-direct {v2, p0, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 682
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 683
    return-void

    .line 652
    :cond_1
    :goto_0
    return-void
.end method

.method private performRestore(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 3

    .line 686
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 687
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 690
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 691
    const/4 v1, 0x1

    iput-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    .line 692
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    invoke-direct {v2, p0, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 719
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 720
    return-void

    .line 688
    :cond_1
    :goto_0
    return-void
.end method

.method private refreshList()V
    .locals 3

    .line 296
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 297
    if-nez v0, :cond_0

    .line 298
    return-void

    .line 300
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 301
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

    invoke-direct {v2, p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 316
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 317
    return-void
.end method

.method private renderList([ILjava/util/List;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Ljava/util/List<",
            "Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;",
            ">;)V"
        }
    .end annotation

    .line 320
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    .line 321
    if-eqz v2, :cond_6

    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_6

    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 324
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 325
    const v4, 0x7f0e00be

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    .line 326
    const v5, 0x7f0e00bd

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    .line 327
    const v6, 0x7f0e020b

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    .line 328
    const v7, 0x7f0e02f9

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 330
    iget-object v7, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    const/4 v8, 0x0

    aget v9, p1, v8

    .line 331
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x1

    aget v11, p1, v10

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x2

    aget v13, p1, v12

    .line 332
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x3

    aget v14, p1, v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v11, v13, v14}, [Ljava/lang/Object;

    move-result-object v9

    .line 330
    const v11, 0x7f0b0150

    invoke-virtual {v0, v11, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object v7, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 335
    if-eqz v1, :cond_5

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    goto/16 :goto_2

    .line 347
    :cond_1
    new-instance v11, Ljava/text/SimpleDateFormat;

    const-string v13, "yyyy-MM-dd HH:mm"

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v11, v13, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 348
    const v13, 0x7f0b0153

    invoke-virtual {v0, v13}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 349
    const v14, 0x7f0b014c

    invoke-virtual {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 351
    move v15, v8

    :goto_0
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v15, v7, :cond_4

    .line 352
    invoke-interface {v1, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    .line 353
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 354
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 355
    const/16 v8, 0x10

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 356
    const v8, 0x7f0201ae

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 357
    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v1

    move/from16 v17, v3

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    invoke-virtual {v12, v9, v10, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 358
    new-instance v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;

    invoke-direct {v1, v0, v7}, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v3, v10, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 371
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 372
    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 374
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 375
    iget-object v10, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 377
    const/high16 v10, 0x41700000    # 15.0f

    const/4 v9, 0x2

    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 378
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 379
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 380
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v16, v4

    move/from16 v18, v15

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v15, -0x2

    invoke-direct {v9, v10, v15, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 382
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 385
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 386
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridColumns:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u00d7"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridRows:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 387
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 388
    const/high16 v8, 0x41300000    # 11.0f

    const/4 v9, 0x2

    invoke-virtual {v4, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 389
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v0, v15}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    move/from16 v19, v6

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    invoke-direct {v0, v15}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v8

    invoke-virtual {v4, v9, v10, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 390
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 391
    const v8, 0x1a2196f3

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 392
    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    int-to-float v8, v9

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 393
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 394
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 396
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 397
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    iget-boolean v4, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->auto:Z

    if-eqz v4, :cond_2

    .line 401
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 402
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 404
    const/high16 v6, 0x41280000    # 10.5f

    const/4 v8, 0x2

    invoke-virtual {v4, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 405
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v15

    invoke-virtual {v4, v8, v10, v6, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 406
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 407
    const/high16 v8, 0x14000000

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 408
    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 409
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 412
    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 413
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    :cond_2
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    new-instance v3, Ljava/util/Date;

    iget-wide v8, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    invoke-direct {v3, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v11, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 420
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 421
    iget v6, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->screenCount:I

    .line 422
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v8, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->itemCount:I

    .line 423
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v7, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->folderCount:I

    .line 424
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v6, v8, v9}, [Ljava/lang/Object;

    move-result-object v3

    .line 421
    const v6, 0x7f0b0154

    invoke-virtual {v0, v6, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 426
    const/high16 v3, 0x41480000    # 12.5f

    const/4 v6, 0x2

    invoke-virtual {v4, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 427
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 429
    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 430
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 435
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 436
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    move/from16 v3, v19

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 438
    const/high16 v4, 0x41580000    # 13.5f

    const/4 v8, 0x2

    invoke-virtual {v1, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 439
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 440
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v4

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    invoke-virtual {v1, v8, v10, v4, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    const v4, 0x7f0201ae

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 442
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 444
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 445
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v4, Lnet/oneplus/h2launcher/LayoutBackupFragment$6;

    invoke-direct {v4, v0, v7}, Lnet/oneplus/h2launcher/LayoutBackupFragment$6;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 454
    iget-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x1

    sub-int/2addr v1, v4

    move/from16 v8, v18

    if-ge v8, v1, :cond_3

    .line 457
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 458
    move/from16 v7, v17

    invoke-virtual {v1, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 459
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 461
    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 462
    invoke-virtual {v1, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget-object v6, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 456
    :cond_3
    move/from16 v7, v17

    .line 351
    :goto_1
    add-int/lit8 v15, v8, 0x1

    move-object/from16 v1, p2

    move v6, v3

    move v10, v4

    move v3, v7

    move/from16 v4, v16

    const/4 v8, 0x0

    const/4 v12, 0x2

    goto/16 :goto_0

    .line 466
    :cond_4
    return-void

    .line 336
    :cond_5
    :goto_2
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 337
    const v2, 0x7f0b0152

    invoke-virtual {v0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 339
    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 340
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 341
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {v0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    const/high16 v4, 0x42400000    # 48.0f

    invoke-direct {v0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v5

    invoke-direct {v0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v2

    invoke-direct {v0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 342
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 343
    iget-object v2, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 344
    return-void

    .line 322
    :cond_6
    :goto_3
    return-void
.end method

.method private setKeepAliveForResult(Z)V
    .locals 2

    .line 117
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 118
    instance-of v1, v0, Lnet/oneplus/h2launcher/CustomizationSettingsActivity;

    if-eqz v1, :cond_0

    .line 119
    check-cast v0, Lnet/oneplus/h2launcher/CustomizationSettingsActivity;

    invoke-virtual {v0, p1}, Lnet/oneplus/h2launcher/CustomizationSettingsActivity;->setKeepAliveForResult(Z)V

    .line 121
    :cond_0
    return-void
.end method

.method private showCreateBackupDialog()V
    .locals 6

    .line 469
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 470
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 473
    :cond_0
    invoke-static {v0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridColumns(Landroid/content/Context;)I

    move-result v1

    .line 474
    invoke-static {v0}, Lnet/oneplus/h2launcher/Utilities;->getDesktopGridRows(Landroid/content/Context;)I

    move-result v2

    .line 475
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MM-dd HH:mm"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 476
    nop

    .line 477
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 476
    const v2, 0x7f0b0157

    invoke-virtual {p0, v2, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 479
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 480
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 481
    const v3, 0x7f0b0156

    invoke-virtual {p0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 482
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 483
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 485
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 486
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    .line 487
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v4, v3, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 488
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 490
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 491
    const v0, 0x7f0b0155

    invoke-virtual {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 492
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 493
    const/high16 v1, 0x1040000

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;

    invoke-direct {v1, p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/widget/EditText;)V

    .line 494
    const v2, 0x104000a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 500
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 501
    return-void

    .line 471
    :cond_1
    :goto_0
    return-void
.end method

.method private showEntryActionsDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 4

    .line 504
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 505
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 508
    :cond_0
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 509
    const v2, 0x7f0b014c

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 510
    const v2, 0x7f0b014d

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 511
    const v2, 0x7f0b014e

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 512
    const v2, 0x7f0b014f

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 514
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    .line 515
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;

    invoke-direct {v2, p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    .line 516
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 530
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 531
    return-void

    .line 506
    :cond_1
    :goto_0
    return-void
.end method

.method private showRenameDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 6

    .line 534
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 535
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 538
    :cond_0
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 539
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 540
    const v2, 0x7f0b0156

    invoke-virtual {p0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 541
    iget-object v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 542
    iget-object v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 544
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 545
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    .line 546
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v3, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 547
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 549
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 550
    const v4, 0x7f0b015e

    invoke-virtual {p0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 551
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 552
    const/high16 v3, 0x1040000

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;

    invoke-direct {v3, p0, v1, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/widget/EditText;Landroid/app/Activity;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    .line 553
    const p1, 0x104000a

    invoke-virtual {v2, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 585
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 586
    return-void

    .line 536
    :cond_1
    :goto_0
    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 2

    .line 850
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 851
    if-eqz v0, :cond_0

    .line 852
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 854
    :cond_0
    return-void
.end method

.method private startExportPicker(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 4

    .line 723
    iget-boolean v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v0, :cond_0

    .line 724
    return-void

    .line 726
    :cond_0
    iget-object v0, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    iput-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mPendingExportFileName:Ljava/lang/String;

    .line 727
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 728
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "H2Launcher_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridColumns:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridRows:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".json"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 729
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 730
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 731
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 732
    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 733
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 735
    const/16 p1, 0x1005

    :try_start_0
    invoke-virtual {p0, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 739
    goto :goto_1

    .line 736
    :catchall_0
    move-exception p1

    .line 737
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 738
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, "picker"

    :goto_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f0b0166

    invoke-virtual {p0, v0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showToast(Ljava/lang/String;)V

    .line 740
    :goto_1
    return-void
.end method

.method private startImportPicker()V
    .locals 2

    .line 743
    iget-boolean v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    if-eqz v0, :cond_0

    .line 744
    return-void

    .line 746
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 747
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 748
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 749
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 751
    const/16 v1, 0x1006

    :try_start_0
    invoke-virtual {p0, v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 755
    goto :goto_1

    .line 752
    :catchall_0
    move-exception v0

    .line 753
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 754
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "picker"

    :goto_0
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0b0166

    invoke-virtual {p0, v1, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->showToast(Ljava/lang/String;)V

    .line 756
    :goto_1
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 760
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 761
    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_2

    .line 764
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 765
    invoke-virtual {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    .line 766
    if-nez p3, :cond_1

    .line 767
    return-void

    .line 769
    :cond_1
    invoke-virtual {p3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    .line 771
    const/16 v0, 0x1005

    const/4 v1, 0x1

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mPendingExportFileName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 772
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mPendingExportFileName:Ljava/lang/String;

    .line 773
    const/4 v0, 0x0

    iput-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mPendingExportFileName:Ljava/lang/String;

    .line 774
    iput-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    .line 775
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$14;

    invoke-direct {v1, p0, p3, p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment$14;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 800
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 801
    :cond_2
    const/16 v0, 0x1006

    if-ne p1, v0, :cond_3

    .line 802
    iput-boolean v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mBusy:Z

    .line 803
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    invoke-direct {v0, p0, p3, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Landroid/net/Uri;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 845
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 801
    :cond_3
    :goto_0
    nop

    .line 847
    :goto_1
    return-void

    .line 762
    :cond_4
    :goto_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 16

    .line 125
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    .line 126
    invoke-virtual/range {p0 .. p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 127
    const v3, 0x7f0e00c3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 128
    const v4, 0x7f0e00bc

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    .line 129
    const v5, 0x7f0e00be

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    .line 130
    const v6, 0x7f0e00bd

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    .line 131
    const v7, 0x7f0e020b

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    .line 132
    const v8, 0x7f0e02f9

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    .line 133
    const v9, 0x7f0c002b

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 134
    const/high16 v9, 0x41c00000    # 24.0f

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    const-string v10, "status_bar_height"

    const v11, 0x7f0c0138

    invoke-direct {v0, v10, v11, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getSystemDimen(Ljava/lang/String;II)I

    move-result v9

    .line 135
    const/high16 v10, 0x41800000    # 16.0f

    invoke-direct {v0, v10}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v11

    const-string v12, "navigation_bar_height"

    const/4 v13, 0x0

    invoke-direct {v0, v12, v13, v11}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getSystemDimen(Ljava/lang/String;II)I

    move-result v11

    .line 137
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 138
    const/4 v14, 0x1

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 140
    new-instance v15, Landroid/view/ViewGroup$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v15, v10, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 147
    invoke-virtual {v15, v13, v9, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    const/16 v9, 0x10

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 156
    const v13, 0x7f0200d7

    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 157
    const v13, 0x7f020053

    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 158
    sget-object v13, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 159
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$1;

    invoke-direct {v2, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    invoke-virtual {v9, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    const v9, 0x7f0b0147

    invoke-virtual {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    const/high16 v9, 0x41900000    # 18.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 175
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 176
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-direct {v9, v14, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 178
    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 179
    const/high16 v14, 0x41800000    # 16.0f

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 180
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 188
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x1

    const/4 v10, -0x1

    invoke-direct {v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 193
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 194
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 195
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v4

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-direct {v0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v14

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v10, v14, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 197
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    .line 198
    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 199
    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 200
    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 201
    iget-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mSummaryView:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 204
    const v4, 0x7f0b0151

    invoke-virtual {v0, v4}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    const/high16 v4, 0x41480000    # 12.5f

    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 207
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 209
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 210
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 218
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 219
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 222
    const v6, 0x7f0b014a

    invoke-virtual {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 224
    const/4 v6, 0x2

    invoke-virtual {v4, v6, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 225
    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 226
    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    const/high16 v14, 0x41200000    # 10.0f

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v15

    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v5

    invoke-virtual {v4, v10, v15, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 228
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 229
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 230
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 231
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v5, v10, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 232
    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 233
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    new-instance v5, Lnet/oneplus/h2launcher/LayoutBackupFragment$2;

    invoke-direct {v5, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$2;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 243
    const v5, 0x7f0b014b

    invoke-virtual {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    const/4 v5, 0x2

    invoke-virtual {v4, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 246
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 247
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v9

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v5

    invoke-direct {v0, v14}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v14

    invoke-virtual {v4, v9, v10, v5, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 248
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 249
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 250
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v9}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v10

    invoke-virtual {v5, v10, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 251
    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 252
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 253
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    invoke-direct {v5, v7, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 254
    invoke-direct {v0, v6}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 255
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    new-instance v5, Lnet/oneplus/h2launcher/LayoutBackupFragment$3;

    invoke-direct {v5, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$3;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 269
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x1

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 274
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 275
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    .line 279
    iget-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 280
    iget-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->dp(F)I

    move-result v3

    add-int/2addr v11, v3

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 281
    iget-object v1, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment;->mListContainer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    return-object v12
.end method

.method public onResume()V
    .locals 1

    .line 290
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 291
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->setKeepAliveForResult(Z)V

    .line 292
    invoke-direct {p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->refreshList()V

    .line 293
    return-void
.end method
