.class Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$host:Lc/v;

.field final synthetic val$pill:Landroid/widget/TextView;

.field final synthetic val$state:[Z

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Lc/v;[ZLandroid/content/Context;Lg/a;Landroid/widget/TextView;Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$state:[Z

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$theme:Lg/a;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$pill:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 173
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 174
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$state:[Z

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$state:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    xor-int/lit8 v0, v0, 0x1

    aput-boolean v0, p1, v1

    .line 175
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$pill:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$state:[Z

    aget-boolean v3, v3, v1

    invoke-static {p1, v0, v2, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleTogglePill(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 176
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;

    if-eqz p1, :cond_0

    .line 177
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;->val$state:[Z

    aget-boolean v0, v0, v1

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;->onToggled(Z)V

    .line 179
    :cond_0
    return-void
.end method
