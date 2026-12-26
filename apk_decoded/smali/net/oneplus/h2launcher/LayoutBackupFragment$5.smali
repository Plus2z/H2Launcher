.class Lnet/oneplus/h2launcher/LayoutBackupFragment$5;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment;->renderList([ILjava/util/List;)V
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

    .line 358
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iput-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 361
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object v0, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$5;->val$entry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, v0}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$400(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    .line 362
    return-void
.end method
