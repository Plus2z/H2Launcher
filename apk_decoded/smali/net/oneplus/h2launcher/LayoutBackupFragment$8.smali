.class Lnet/oneplus/h2launcher/LayoutBackupFragment$8;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->showEntryActionsDialog(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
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

    .line 516
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 519
    if-nez p2, :cond_0

    .line 520
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$500(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    goto :goto_0

    .line 521
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 522
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$700(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    goto :goto_0

    .line 523
    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 524
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$800(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    goto :goto_0

    .line 525
    :cond_2
    const/4 p1, 0x3

    if-ne p2, p1, :cond_3

    .line 526
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$8;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$900(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    .line 528
    :cond_3
    :goto_0
    return-void
.end method
