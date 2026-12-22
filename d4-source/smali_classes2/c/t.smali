.class public final Lc/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lc/t;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 3

    iget-object v0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast v0, Lc/v;

    if-nez p1, :cond_1

    iget-object v1, v0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "veh_manage_cars"

    iget-object v2, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0, p1}, Lc/v;->u(Z)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    iput-object p1, p0, Lc/v;->i:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc/v;->q(Z)V

    return-void
.end method

.method public c(ILe/h;F)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/perf/PerfRuntime;->onSliderTouch(Lc/t;ILe/h;F)V

    return-void
.end method
