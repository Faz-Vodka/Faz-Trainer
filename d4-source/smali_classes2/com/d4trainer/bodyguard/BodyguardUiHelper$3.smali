.class Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;

.field final synthetic val$curIdx:[I

.field final synthetic val$host:Lc/v;

.field final synthetic val$options:[Ljava/lang/String;

.field final synthetic val$valView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lc/v;[I[Ljava/lang/String;Landroid/widget/TextView;Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$curIdx:[I

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$options:[Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$valView:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 233
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 234
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$curIdx:[I

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$curIdx:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    add-int/lit8 v0, v0, -0x1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$options:[Ljava/lang/String;

    array-length v2, v2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$options:[Ljava/lang/String;

    array-length v2, v2

    rem-int/2addr v0, v2

    aput v0, p1, v1

    .line 235
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$valView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$options:[Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$curIdx:[I

    aget v2, v2, v1

    aget-object v0, v0, v2

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;->val$curIdx:[I

    aget v0, v0, v1

    invoke-interface {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;->onIndexChanged(I)V

    .line 237
    :cond_0
    return-void
.end method
