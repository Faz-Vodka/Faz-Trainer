.class Lcom/thegwchr/fuzzy/SandboxModeManager$2;
.super Ljava/lang/Object;
.source "SandboxModeManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SandboxModeManager;->attachSandboxTabClick(Landroid/view/View;Lcom/thegwchr/fuzzy/LauncherActivity;)V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$2;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SandboxModeManager$2;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectMode(I)V

    return-void
.end method
