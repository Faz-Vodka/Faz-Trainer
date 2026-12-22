.class Lcom/thegwchr/fuzzy/CustomRatioDialog$6;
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


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v0, 0x41100000    # 9.0f

    const-string v1, "fit"

    const/4 v2, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v2, v3, v0, v1}, Lcom/thegwchr/fuzzy/CustomRatio;->save(Landroid/content/Context;ZFFLjava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
