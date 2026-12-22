.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 546
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIndexChanged(I)V
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 550
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    .line 551
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 552
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 553
    return-void
.end method
