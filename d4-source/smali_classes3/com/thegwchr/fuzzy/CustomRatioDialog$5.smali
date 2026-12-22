.class Lcom/thegwchr/fuzzy/CustomRatioDialog$5;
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
.field final synthetic val$refreshMode:Ljava/lang/Runnable;

.field final synthetic val$selectedMode:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;->val$selectedMode:[Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;->val$refreshMode:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;->val$selectedMode:[Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "stretch"

    aput-object v1, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;->val$refreshMode:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
