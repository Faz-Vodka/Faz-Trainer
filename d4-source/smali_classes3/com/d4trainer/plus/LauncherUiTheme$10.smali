.class Lcom/d4trainer/plus/LauncherUiTheme$10;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->addTrainerTogglePill(Landroid/app/Activity;Landroid/view/ViewGroup;FFIII)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$applyVisual:Ljava/lang/Runnable;

.field final synthetic val$state:[Z


# direct methods
.method constructor <init>([ZLandroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$state:[Z

    iput-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$applyVisual:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {}, Lcom/thegwchr/fuzzy/AppExitManager;->playAcceptSoundSafe()V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$state:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    xor-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$state:[Z

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$activity:Landroid/app/Activity;

    invoke-static {v2, p1}, Lcom/d4trainer/plus/D4ServiceHelper;->setTrainerEnabled(Landroid/app/Activity;Z)Z

    move-result p1

    aput-boolean p1, v1, v0

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$10;->val$applyVisual:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
