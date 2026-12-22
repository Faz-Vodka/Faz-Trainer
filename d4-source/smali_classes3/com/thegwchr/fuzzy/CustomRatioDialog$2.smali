.class Lcom/thegwchr/fuzzy/CustomRatioDialog$2;
.super Ljava/lang/Object;
.source "CustomRatioDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/CustomRatioDialog;->show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$edH:Landroid/widget/EditText;

.field final synthetic val$edW:Landroid/widget/EditText;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$idx:I

.field final synthetic val$refreshChips:Ljava/lang/Runnable;

.field final synthetic val$selected:[F


# direct methods
.method constructor <init>([FILandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$selected:[F

    iput p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$idx:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edW:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edH:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$errTv:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$refreshChips:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$selected:[F

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$sfgetPRESET_VALUES()[[F

    move-result-object v0

    iget v1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$idx:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$selected:[F

    invoke-static {}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$sfgetPRESET_VALUES()[[F

    move-result-object v0

    iget v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$idx:I

    aget-object v0, v0, v2

    const/4 v2, 0x1

    aget v0, v0, v2

    aput v0, p1, v2

    iget p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$idx:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edW:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edH:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edW:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$selected:[F

    aget v0, v0, v1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$smfmtNum(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$edH:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$selected:[F

    aget v0, v0, v2

    invoke-static {v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->-$$Nest$smfmtNum(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$errTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;->val$refreshChips:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
