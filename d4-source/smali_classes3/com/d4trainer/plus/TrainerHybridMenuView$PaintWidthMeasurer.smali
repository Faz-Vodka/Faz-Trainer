.class final Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;
.super Ljava/lang/Object;
.source "TrainerHybridMenuView.java"

# interfaces
.implements Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TrainerHybridMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PaintWidthMeasurer"
.end annotation


# instance fields
.field paint:Landroid/text/TextPaint;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/d4trainer/plus/TrainerHybridMenuView-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;-><init>()V

    return-void
.end method


# virtual methods
.method public measure(Ljava/lang/String;)F
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;->paint:Landroid/text/TextPaint;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;->paint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
