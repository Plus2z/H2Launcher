.class Lnet/oneplus/h2launcher/LayoutBackupFragment$10;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->confirmDelete(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/app/Activity;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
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

    .line 597
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 600
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 601
    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 602
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    invoke-direct {v0, p0, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$10;Landroid/content/Context;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 622
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 623
    return-void
.end method
