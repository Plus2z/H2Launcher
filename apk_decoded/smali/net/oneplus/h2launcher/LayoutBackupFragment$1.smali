.class Lnet/oneplus/h2launcher/LayoutBackupFragment$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$1;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 163
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$1;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    invoke-virtual {p1}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    .line 164
    if-eqz p1, :cond_0

    .line 165
    invoke-virtual {p1}, Landroid/app/Activity;->onBackPressed()V

    .line 167
    :cond_0
    return-void
.end method
