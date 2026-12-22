.class Lcom/d4trainer/bodyguard/BodyguardPanel$6;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->buildSpawnControlCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 442
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 443
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    const/4 v0, 0x7

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 444
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v0, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 445
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 446
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countSeekBar:Landroid/widget/SeekBar;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 447
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$6;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 448
    return-void
.end method
