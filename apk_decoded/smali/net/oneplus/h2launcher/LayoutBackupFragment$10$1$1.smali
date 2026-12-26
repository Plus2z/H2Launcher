.class Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;Z)V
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

    .line 606
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iput-boolean p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 609
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1002(Lnet/oneplus/h2launcher/LayoutBackupFragment;Z)Z

    .line 610
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 613
    :cond_0
    iget-boolean v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->val$ok:Z

    if-eqz v0, :cond_1

    .line 614
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const v2, 0x7f0b0164

    invoke-virtual {v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 615
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-static {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1200(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V

    goto :goto_0

    .line 617
    :cond_1
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$10;

    iget-object v1, v1, Lnet/oneplus/h2launcher/LayoutBackupFragment$10;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    const-string v2, "delete"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f0b0166

    invoke-virtual {v1, v3, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1100(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 619
    :goto_0
    return-void

    .line 611
    :cond_2
    :goto_1
    return-void
.end method
