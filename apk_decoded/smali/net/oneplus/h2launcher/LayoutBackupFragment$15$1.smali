.class Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

.field final synthetic val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

.field final synthetic val$finalError:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$15;Ljava/lang/String;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V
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

    .line 815
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalError:Ljava/lang/String;

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 818
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 819
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 820
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 823
    :cond_0
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalError:Ljava/lang/String;

    if-nez v1, :cond_1

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    if-eqz v1, :cond_1

    .line 824
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1200(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    .line 825
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    .line 826
    const v2, 0x7f0b015f

    invoke-virtual {v0, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget-object v2, v2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->name:Ljava/lang/String;

    iget-object v3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget v3, v3, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridColumns:I

    .line 829
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    iget v4, v4, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->gridRows:I

    .line 830
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 827
    const v3, 0x7f0b0160

    invoke-virtual {v1, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    .line 831
    const v2, 0x7f0b0169

    invoke-virtual {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    .line 832
    const v2, 0x7f0b0168

    invoke-virtual {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;

    invoke-direct {v2, p0}, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;-><init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 838
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    .line 840
    :cond_1
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalError:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalError:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v2, "import"

    :goto_0
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0b0166

    invoke-virtual {v1, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 842
    :goto_1
    return-void

    .line 821
    :cond_3
    :goto_2
    return-void
.end method
