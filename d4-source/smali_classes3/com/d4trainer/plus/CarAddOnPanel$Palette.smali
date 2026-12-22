.class final Lcom/d4trainer/plus/CarAddOnPanel$Palette;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Palette"
.end annotation


# instance fields
.field final accent:I

.field final accentBorder:I

.field final accentFg:I

.field final accentSoftBg:I

.field final border:I

.field final cardBg:I

.field final cardPressBg:I

.field final cardRadiusPx:I

.field final light:Z

.field final panelBg:I

.field final pillRadiusPx:I

.field final searchBg:I

.field final stageBg:I

.field final strokePx:I

.field final textMuted:I

.field final textPrimary:I

.field final warnMuted:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lg/a;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Lg/a;->i()Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    iget v0, p2, Lg/a;->h:I

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->panelBg:I

    iget v0, p2, Lg/a;->n:I

    if-eqz v0, :cond_0

    iget v0, p2, Lg/a;->n:I

    const/high16 v1, -0x1000000

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const v0, -0xeb1f18

    :goto_0
    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    invoke-static {p2, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smderiveCardBg(Lg/a;Z)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v2, :cond_1

    const v2, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const v2, 0x3e4ccccd    # 0.2f

    :goto_1
    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smblendColor(IIF)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget-boolean v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    invoke-static {p2, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smderiveSearchBg(Lg/a;IZ)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->searchBg:I

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    const/16 v1, 0xe

    if-eqz v0, :cond_2

    const v0, 0xf172a

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    goto :goto_2

    :cond_2
    const v0, 0xffffff

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    :goto_2
    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->stageBg:I

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    invoke-static {p2, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smderiveHairlineBorder(Lg/a;Z)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v2, :cond_3

    const v2, 0x3e0f5c29    # 0.14f

    goto :goto_3

    :cond_3
    const v2, 0x3e3851ec    # 0.18f

    :goto_3
    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smblendColor(IIF)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v1, :cond_4

    const/16 v1, 0x8c

    goto :goto_4

    :cond_4
    const/16 v1, 0x9b

    :goto_4
    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget v0, p2, Lg/a;->i:I

    if-eqz v0, :cond_5

    iget v0, p2, Lg/a;->i:I

    goto :goto_5

    :cond_5
    const/4 v0, -0x1

    :goto_5
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    invoke-static {v0, v1, v2, v3}, La/i;->L(IID)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentFg:I

    iget v0, p2, Lg/a;->i:I

    if-eqz v0, :cond_6

    iget v0, p2, Lg/a;->i:I

    goto :goto_6

    :cond_6
    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v0, :cond_7

    const v0, -0xf0e8d6

    goto :goto_6

    :cond_7
    const v0, -0xe0a07

    :goto_6
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    invoke-static {v0, v1, v2, v3}, La/i;->L(IID)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    iget v0, p2, Lg/a;->v:I

    if-eqz v0, :cond_8

    iget v0, p2, Lg/a;->v:I

    goto :goto_7

    :cond_8
    iget v0, p2, Lg/a;->j:I

    if-eqz v0, :cond_9

    iget v0, p2, Lg/a;->j:I

    goto :goto_7

    :cond_9
    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v0, :cond_a

    const v0, -0x9b8b75

    goto :goto_7

    :cond_a
    const v0, -0x74624b

    :goto_7
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    const-wide v2, 0x400999999999999aL    # 3.2

    invoke-static {v0, v1, v2, v3}, La/i;->L(IID)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v0, :cond_b

    const v0, -0x4bacf7

    goto :goto_8

    :cond_b
    const v0, -0x440dc

    :goto_8
    iget v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    invoke-static {v0, v1, v2, v3}, La/i;->L(IID)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->warnMuted:I

    iget v0, p2, Lg/a;->w:I

    const/4 v1, 0x0

    if-gtz v0, :cond_c

    move v0, v1

    goto :goto_9

    :cond_c
    const/16 v0, 0xc

    :goto_9
    int-to-float v0, v0

    invoke-static {p1, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardRadiusPx:I

    iget p2, p2, Lg/a;->w:I

    if-gtz p2, :cond_d

    goto :goto_a

    :cond_d
    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    :goto_a
    iput v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    return-void
.end method
