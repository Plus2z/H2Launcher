.class Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$9;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$newName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$9;Landroid/content/Context;Ljava/lang/String;)V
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

    .line 562
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$9;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->val$newName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 565
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$9;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->val$newName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->renameBackup(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 566
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$9;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1$1;

    invoke-direct {v2, p0, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 581
    return-void
.end method
