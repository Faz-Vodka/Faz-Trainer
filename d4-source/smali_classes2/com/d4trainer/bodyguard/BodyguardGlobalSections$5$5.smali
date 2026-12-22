.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 445
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(IZ)V
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoTeleportDist(F)V

    .line 449
    if-eqz p2, :cond_0

    .line 450
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 451
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1, p2}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 453
    :cond_0
    return-void
.end method
