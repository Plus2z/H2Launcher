.class Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

.field final synthetic val$finalError:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$13;Ljava/lang/String;)V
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

    .line 702
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->val$finalError:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 705
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 706
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 707
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez v0, :cond_0

    goto :goto_1

    .line 710
    :cond_0
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->val$finalError:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 711
    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v2, v2, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const v3, 0x7f0b0162

    invoke-virtual {v2, v3}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 712
    invoke-static {v0}, Lnet/oneplus/h2launcher/LayoutBackupManager;->triggerLauncherRecreate(Landroid/app/Activity;)V

    goto :goto_0

    .line 714
    :cond_1
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$13;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$13;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$13$1;->val$finalError:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0b0166

    invoke-virtual {v1, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 716
    :goto_0
    return-void

    .line 708
    :cond_2
    :goto_1
    return-void
.end method
