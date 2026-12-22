.class public final synthetic Lcom/d4trainer/plus/GameWindow$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/GameWindow$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/GameWindow$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    invoke-static {v0}, Lcom/d4trainer/plus/GameWindow;->lambda$attach$0(Landroid/view/View;)V

    return-void
.end method
