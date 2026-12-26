.class Lnet/oneplus/h2launcher/LayoutBackupFragment$9;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->showRenameDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/widget/EditText;Landroid/app/Activity;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 553
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 556
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 557
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 558
    return-void

    .line 560
    :cond_0
    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->val$activity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 561
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$9;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 562
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;

    invoke-direct {v1, p0, p2, p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment$9$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$9;Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 582
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 583
    return-void
.end method
