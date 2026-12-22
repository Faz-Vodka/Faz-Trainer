.class Lcom/thegwchr/fuzzy/CustomRatioDialog$3;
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

.field final synthetic val$fitBtn:Landroid/widget/TextView;

.field final synthetic val$modeHint:Landroid/widget/TextView;

.field final synthetic val$selectedMode:[Ljava/lang/String;

.field final synthetic val$stretchBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>([Ljava/lang/String;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$selectedMode:[Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$fitBtn:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$stretchBtn:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$modeHint:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$selectedMode:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v1, "stretch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$fitBtn:Landroid/widget/TextView;

    xor-int/lit8 v3, v0, 0x1

    invoke-static {v1, v2, v3}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$smstyleModeChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$stretchBtn:Landroid/widget/TextView;

    invoke-static {v1, v2, v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$smstyleModeChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;->val$modeHint:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v0, "Fills the whole screen using custom aspect FOV & resolution."

    goto :goto_0

    :cond_0
    const-string v0, "Centers exact ratio with pure black bars & zero stretch distortion."

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
