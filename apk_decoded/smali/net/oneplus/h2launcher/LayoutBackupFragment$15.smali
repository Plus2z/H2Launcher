.class Lnet/oneplus/h2launcher/LayoutBackupFragment$15;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;Landroid/net/Uri;)V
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

    .line 803
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 806
    nop

    .line 807
    nop

    .line 809
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->val$appCtx:Landroid/content/Context;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->val$uri:Landroid/net/Uri;

    invoke-static {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupManager;->importBackupFromUri(Landroid/content/Context;Landroid/net/Uri;)Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 812
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    .line 810
    :catchall_0
    move-exception v1

    .line 811
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 813
    :goto_0
    nop

    .line 814
    nop

    .line 815
    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;

    invoke-direct {v3, p0, v1, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$15;Ljava/lang/String;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 844
    return-void
.end method
