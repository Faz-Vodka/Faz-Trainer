.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIndexChanged(I)V
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 265
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatAbility(I)V

    .line 266
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 267
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 268
    return-void
.end method
