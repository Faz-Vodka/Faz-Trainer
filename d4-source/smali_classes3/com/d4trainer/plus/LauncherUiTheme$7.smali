.class Lcom/d4trainer/plus/LauncherUiTheme$7;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->addExitGamePill(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$7;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/AppExitManager;->exitGameNow(Landroid/app/Activity;)V

    return-void
.end method
