.class Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

.field final synthetic val$entries:Ljava/util/List;

.field final synthetic val$stats:[I


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$4;[ILjava/util/List;)V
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

    .line 306
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->val$stats:[I

    iput-object p3, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->val$entries:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 309
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$4;

    iget-object v0, v0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->val$stats:[I

    iget-object v2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$4$1;->val$entries:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$200(Lnet/oneplus/h2launcher/LayoutBackupFragment;[ILjava/util/List;)V

    .line 313
    return-void

    .line 310
    :cond_1
    :goto_0
    return-void
.end method
