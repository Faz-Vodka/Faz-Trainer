.class Lcom/d4trainer/plus/DisplayLaunchHelper$1;
.super Ljava/lang/Object;
.source "DisplayLaunchHelper.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/DisplayLaunchHelper;->attachDoneAction(Landroid/widget/EditText;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$applyButton:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/DisplayLaunchHelper$1;->val$applyButton:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/16 p1, 0xa0

    const/16 v0, 0x42

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    if-eq p2, v0, :cond_0

    if-ne p2, p1, :cond_1

    :cond_0
    move v1, v2

    :cond_1
    return v1

    :cond_2
    const/4 v3, 0x6

    if-eq p2, v3, :cond_4

    const/4 v3, 0x2

    if-ne p2, v3, :cond_3

    goto :goto_0

    :cond_3
    move p2, v1

    goto :goto_1

    :cond_4
    :goto_0
    move p2, v2

    :goto_1
    if-eqz p3, :cond_6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    if-eq v3, v0, :cond_5

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p3

    if-ne p3, p1, :cond_6

    :cond_5
    move p1, v2

    goto :goto_2

    :cond_6
    move p1, v1

    :goto_2
    if-nez p2, :cond_8

    if-eqz p1, :cond_7

    goto :goto_3

    :cond_7
    return v1

    :cond_8
    :goto_3
    iget-object p1, p0, Lcom/d4trainer/plus/DisplayLaunchHelper$1;->val$applyButton:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/d4trainer/plus/DisplayLaunchHelper$1;->val$applyButton:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_9
    return v2
.end method
