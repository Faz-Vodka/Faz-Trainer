.class final Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ViewRefs"
.end annotation


# instance fields
.field final allInputs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field countBadge:Landroid/widget/TextView;

.field countSeekBar:Landroid/widget/SeekBar;

.field final ctx:Landroid/content/Context;

.field dismissAllButton:Landroid/widget/TextView;

.field inspectorContainer:Landroid/widget/LinearLayout;

.field final inspectorInputs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field lastOrderMode:I

.field lastPresetSelectionKey:Ljava/lang/String;

.field lastSquadSignature:Ljava/lang/String;

.field final manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final menuHost:Lc/v;

.field orderBadge:Landroid/widget/TextView;

.field final presetButtons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field final presetModels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field qcmdAttackBtn:Landroid/widget/TextView;

.field qcmdCeaseBtn:Landroid/widget/TextView;

.field qcmdFollowBtn:Landroid/widget/TextView;

.field qcmdHoldBtn:Landroid/widget/TextView;

.field renderedInspectorSlotId:I

.field spawnButton:Landroid/widget/TextView;

.field squadHeaderTitle:Landroid/widget/TextView;

.field squadListContainer:Landroid/widget/LinearLayout;

.field statusSubtitle:Landroid/widget/TextView;

.field statusTitle:Landroid/widget/TextView;

.field final theme:Lg/a;


# direct methods
.method constructor <init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetModels:Ljava/util/ArrayList;

    .line 65
    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->renderedInspectorSlotId:I

    .line 68
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastOrderMode:I

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastPresetSelectionKey:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastSquadSignature:Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->allInputs:Ljava/util/ArrayList;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorInputs:Ljava/util/ArrayList;

    .line 77
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    .line 78
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 79
    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 80
    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    .line 81
    return-void
.end method
