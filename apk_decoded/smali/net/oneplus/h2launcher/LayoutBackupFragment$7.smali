.class Lnet/oneplus/h2launcher/LayoutBackupFragment$7;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->showCreateBackupDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment;Landroid/widget/EditText;)V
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

    .line 494
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 497
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$7;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$600(Lnet/oneplus/h2launcher/LayoutBackupFragment;Ljava/lang/String;)V

    .line 498
    return-void
.end method
