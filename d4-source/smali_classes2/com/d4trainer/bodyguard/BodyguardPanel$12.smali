.class Lcom/d4trainer/bodyguard/BodyguardPanel$12;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->createPresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$preset:Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 727
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$preset:Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 730
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 731
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 732
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$preset:Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPresetModel(Ljava/lang/String;)V

    .line 733
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->saveConfig()V

    .line 734
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 735
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$12;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 736
    return-void
.end method
