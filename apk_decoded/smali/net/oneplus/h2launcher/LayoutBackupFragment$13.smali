.class Lnet/oneplus/h2launcher/LayoutBackupFragment$13;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->performRestore(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 692
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 695
    nop

    .line 697
    :try_start_0
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->restoreBackup(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 700
    const/4 v0, 0x0

    goto :goto_0

    .line 698
    :catchall_0
    move-exception v0

    .line 699
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 701
    :goto_0
    nop

    .line 702
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;

    invoke-direct {v2, p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$13;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 718
    return-void
.end method
