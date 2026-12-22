.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

.field final synthetic val$maskRef:[I


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->val$maskRef:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 139
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->val$maskRef:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachMask(I)V

    .line 140
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 141
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 142
    return-void
.end method
