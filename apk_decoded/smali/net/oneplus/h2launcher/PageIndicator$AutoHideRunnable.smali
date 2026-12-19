.class Lnet/oneplus/h2launcher/PageIndicator$AutoHideRunnable;
.super Ljava/lang/Object;
.source "PageIndicator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/oneplus/h2launcher/PageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoHideRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/oneplus/h2launcher/PageIndicator;


# direct methods
.method constructor <init>(Lnet/oneplus/h2launcher/PageIndicator;)V
    .locals 0
    .param p1, "this$0"    # Lnet/oneplus/h2launcher/PageIndicator;

    .prologue
    iput-object p1, p0, Lnet/oneplus/h2launcher/PageIndicator$AutoHideRunnable;->this$0:Lnet/oneplus/h2launcher/PageIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    iget-object v0, p0, Lnet/oneplus/h2launcher/PageIndicator$AutoHideRunnable;->this$0:Lnet/oneplus/h2launcher/PageIndicator;

    invoke-virtual {v0}, Lnet/oneplus/h2launcher/PageIndicator;->fadeOutOverlay()V

    return-void
.end method
