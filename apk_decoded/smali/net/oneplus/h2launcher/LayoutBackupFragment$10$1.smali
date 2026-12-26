.class Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$10;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 602
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 605
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->deleteBackup(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 606
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;

    invoke-direct {v2, p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 621
    return-void
.end method
