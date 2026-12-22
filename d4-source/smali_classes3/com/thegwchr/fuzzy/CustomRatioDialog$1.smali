.class Lcom/thegwchr/fuzzy/CustomRatioDialog$1;
.super Ljava/lang/Object;
.source "CustomRatioDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/CustomRatioDialog;->show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$presetViews:[Landroid/widget/TextView;

.field final synthetic val$selected:[F


# direct methods
.method constructor <init>([Landroid/widget/TextView;[FLcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$presetViews:[Landroid/widget/TextView;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$selected:[F

    iput-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$presetViews:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_5

    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$presetViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_5

    :cond_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$selected:[F

    aget v2, v2, v0

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$sfgetPRESET_VALUES()[[F

    move-result-object v3

    aget-object v3, v3, v1

    aget v3, v3, v0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$selected:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$sfgetPRESET_VALUES()[[F

    move-result-object v4

    aget-object v4, v4, v1

    aget v4, v4, v3

    cmpl-float v2, v2, v4

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$presetViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    iget-object v4, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz v3, :cond_2

    const v5, -0x19e3d1b8

    goto :goto_2

    :cond_2
    const v5, -0x19e9e3d9

    :goto_2
    if-eqz v3, :cond_3

    const v6, -0x33a55701    # -5.7320444E7f

    goto :goto_3

    :cond_3
    const v6, 0x28ffffff

    :goto_3
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v4, v5, v6, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;->val$presetViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_4

    const v3, -0xa55701

    goto :goto_4

    :cond_4
    const v3, -0xa0806

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method
