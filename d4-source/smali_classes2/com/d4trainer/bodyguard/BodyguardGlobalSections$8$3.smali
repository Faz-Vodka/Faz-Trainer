.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 661
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggled(Z)V
    .locals 1

    .line 664
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 665
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoReplaceMissing(Z)V

    .line 666
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 667
    return-void
.end method
