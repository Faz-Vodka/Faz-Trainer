.class Lcom/thegwchr/fuzzy/SandboxModeManager$3;
.super Ljava/lang/Object;
.source "SandboxModeManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SandboxModeManager;->attachResetSandboxToolRow(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$3;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$3;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance v0, Lcom/thegwchr/fuzzy/SandboxModeManager$3$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/SandboxModeManager$3$1;-><init>(Lcom/thegwchr/fuzzy/SandboxModeManager$3;)V

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SandboxModeManager;->showResetSandboxDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
