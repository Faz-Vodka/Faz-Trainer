.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;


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

.field final synthetic val$weapons:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;Ljava/util/List;)V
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

    .line 81
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->val$weapons:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIndexChanged(I)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 85
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->val$weapons:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->weaponId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    .line 86
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRandomWeapon(Z)V

    .line 87
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->applyGlobalConfig(I)La/c;

    .line 88
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onGlobalConfigApplied(I)V

    .line 89
    return-void
.end method
