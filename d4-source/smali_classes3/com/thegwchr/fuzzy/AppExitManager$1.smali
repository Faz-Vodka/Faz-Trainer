.class Lcom/thegwchr/fuzzy/AppExitManager$1;
.super Ljava/lang/Object;
.source "AppExitManager.java"

# interfaces
.implements Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/AppExitManager;->wrapPillTarget(Landroid/view/View;Z)Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pill:Landroid/view/View;

.field final synthetic val$playAcceptOnKey:Z


# direct methods
.method constructor <init>(Landroid/view/View;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$playAcceptOnKey:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public focus()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smfocusPill(Landroid/view/View;)V

    return-void
.end method

.method public isActive()Z
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public playAcceptSound()V
    .locals 1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$playAcceptOnKey:Z

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method public playMoveSound()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method public triggerClick()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    return-void
.end method

.method public unfocus()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$1;->val$pill:Landroid/view/View;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smunfocusPill(Landroid/view/View;)V

    return-void
.end method
