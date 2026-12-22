.class Lcom/d4trainer/bodyguard/BodyguardPanel$5;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 413
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$5;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 416
    if-eqz p3, :cond_0

    .line 417
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 418
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$5;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 420
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 424
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 428
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$5;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 429
    return-void
.end method
