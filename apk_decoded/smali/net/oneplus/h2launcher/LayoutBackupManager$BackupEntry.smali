.class public Lnet/oneplus/h2launcher/LayoutBackupManager$BackupEntry;
.super Ljava/lang/Object;
.source "LayoutBackupManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/oneplus/h2launcher/LayoutBackupManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BackupEntry"
.end annotation


# instance fields
.field public auto:Z

.field public createdAt:J

.field public fileName:Ljava/lang/String;

.field public fileSize:J

.field public folderCount:I

.field public gridColumns:I

.field public gridRows:I

.field public id:Ljava/lang/String;

.field public itemCount:I

.field public layoutStyle:I

.field public name:Ljava/lang/String;

.field public screenCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
