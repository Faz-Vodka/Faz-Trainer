.class Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$builtRef:[Z

.field final synthetic val$chevron:Landroid/widget/TextView;

.field final synthetic val$content:Landroid/widget/LinearLayout;

.field final synthetic val$contentBuilder:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;

.field final synthetic val$expandedRef:[Z

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;[Z[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$builtRef:[Z

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$contentBuilder:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$content:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$chevron:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 135
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 136
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    aput-boolean v0, p1, v1

    .line 137
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    aget-boolean p1, p1, v1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$builtRef:[Z

    aget-boolean p1, p1, v1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$contentBuilder:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$builtRef:[Z

    aput-boolean v2, p1, v1

    .line 139
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$contentBuilder:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$content:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;->build(Landroid/widget/LinearLayout;)V

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$content:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 142
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$chevron:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;->val$expandedRef:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    const-string v0, "\u25be"

    goto :goto_1

    :cond_2
    const-string v0, "\u25b8"

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    return-void
.end method
