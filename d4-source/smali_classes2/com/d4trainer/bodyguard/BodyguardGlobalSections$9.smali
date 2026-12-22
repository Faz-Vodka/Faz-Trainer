.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildProfilesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Landroid/content/Context;Lg/a;Lc/v;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 688
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 691
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 692
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 695
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 696
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 697
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    const-string v4, "Profile name..."

    invoke-static {v2, v3, v4}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    .line 698
    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;

    invoke-direct {v2, p0, v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;Landroid/widget/EditText;)V

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 704
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v2, v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->registerInput(Landroid/widget/EditText;)V

    .line 705
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v2, v1, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iget v3, v3, Lg/a;->n:I

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iget v4, v4, Lg/a;->n:I

    .line 708
    const/4 v9, -0x1

    const-wide/high16 v10, 0x4012000000000000L    # 4.5

    invoke-static {v9, v4, v10, v11}, La/i;->L(IID)I

    move-result v4

    .line 707
    const-string v7, "SAVE NEW"

    invoke-static {v1, v2, v7, v3, v4}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 709
    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;

    invoke-direct {v2, p0, v6, v5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 722
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 723
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 724
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 726
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 727
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 728
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 730
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$theme:Lg/a;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$smpopulateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 731
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 732
    return-void
.end method
