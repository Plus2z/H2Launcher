.class Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;
.super Ljava/lang/Object;
.source "LayoutBackupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 832
    iput-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 835
    iget-object p1, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;

    iget-object p1, p1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->this$1:Lnet/oneplus/h2launcher/LayoutBackupFragment$15;

    iget-object p1, p1, Lnet/oneplus/h2launcher/LayoutBackupFragment$15;->this$0:Lnet/oneplus/h2launcher/LayoutBackupFragment;

    iget-object p2, p0, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1$1;->this$2:Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;

    iget-object p2, p2, Lnet/oneplus/h2launcher/LayoutBackupFragment$15$1;->val$finalEntry:Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-static {p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupFragment;->access$1300(Lnet/oneplus/h2launcher/LayoutBackupFragment;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)V

    .line 836
    return-void
.end method
