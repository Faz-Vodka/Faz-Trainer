.class Lcom/thegwchr/fuzzy/CustomRatioDialog$8;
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
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$edH:Landroid/widget/EditText;

.field final synthetic val$edW:Landroid/widget/EditText;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$selectedMode:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edW:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edH:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$selectedMode:[Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$dlg:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$errTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    const-string p1, "Invalid ratio (use positive numbers like 16:9)"

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edW:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edW:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edH:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$edH:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$selectedMode:[Ljava/lang/String;

    aget-object v0, v0, v3

    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p1, v3, v1, v2, v0}, Lcom/thegwchr/fuzzy/CustomRatio;->save(Landroid/content/Context;ZFFLjava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_2
    :try_start_0
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    div-float v2, v0, v1

    const/4 v4, 0x0

    cmpg-float v5, v0, v4

    if-lez v5, :cond_4

    cmpg-float v4, v1, v4

    if-lez v4, :cond_4

    const/high16 v4, 0x3f000000    # 0.5f

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_4

    const/high16 v4, 0x40900000    # 4.5f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$selectedMode:[Ljava/lang/String;

    aget-object v4, v4, v3

    const/4 v5, 0x1

    invoke-static {v2, v5, v0, v1, v4}, Lcom/thegwchr/fuzzy/CustomRatio;->save(Landroid/content/Context;ZFFLjava/lang/String;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_2

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;->val$errTv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_2
    return-void
.end method
