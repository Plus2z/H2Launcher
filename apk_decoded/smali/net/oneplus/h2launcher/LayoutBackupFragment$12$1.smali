.class Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

.field final synthetic val$finalError:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$12;Ljava/lang/String;)V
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

    .line 666
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->val$finalError:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 669
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 670
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 673
    :cond_0
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->val$finalError:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 674
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const v2, 0x7f0b0161

    invoke-virtual {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 675
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1200(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    goto :goto_0

    .line 677
    :cond_1
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$12;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$12;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$12$1;->val$finalError:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0b0166

    invoke-virtual {v1, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 679
    :goto_0
    return-void

    .line 671
    :cond_2
    :goto_1
    return-void
.end method
