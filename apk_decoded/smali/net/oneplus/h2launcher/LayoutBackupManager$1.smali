.class Lnet/oneplus/h2launcher/LayoutBackupManager$1;
.super Ljava/lang/Object;
.source "LayoutBackupManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/oneplus/h2launcher/LayoutBackupManager;->listBackupsLocked(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 633
    check-cast p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    check-cast p2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;

    invoke-virtual {p0, p1, p2}, Lnet/oneplus/h2launcher/LayoutBackupManager$1;->compare(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)I

    move-result p1

    return p1
.end method

.method public compare(Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;)I
    .locals 4

    .line 636
    iget-wide v0, p2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    iget-wide v2, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 637
    iget-wide v0, p2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    iget-wide p1, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->createdAt:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1

    .line 639
    :cond_1
    iget-object p2, p2, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    iget-object p1, p1, Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;->fileName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
