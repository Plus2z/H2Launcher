.class Lnet/oneplus/h2launcher/LayoutBackupFragment$4;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->refreshList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/content/Context;)V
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

    .line 301
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 304
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->getCurrentLayoutStats(Landroid/content/Context;)[I

    move-result-object v0

    .line 305
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->val$appCtx:Landroid/content/Context;

    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupManager;->listBackups(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 306
    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$300(Lnet/oneplus/h2launcher/LayoutBackupFragment;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;

    invoke-direct {v3, p0, v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$4;[ILjava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 315
    return-void
.end method
