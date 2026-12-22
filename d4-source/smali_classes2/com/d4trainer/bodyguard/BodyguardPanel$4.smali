.class Lcom/d4trainer/bodyguard/BodyguardPanel$4;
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

    .line 396
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 399
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 400
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 401
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v1, p1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 402
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 403
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countSeekBar:Landroid/widget/SeekBar;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 404
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$4;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 405
    return-void
.end method
