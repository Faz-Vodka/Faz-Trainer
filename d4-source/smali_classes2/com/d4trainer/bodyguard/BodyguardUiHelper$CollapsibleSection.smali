.class final Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardUiHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CollapsibleSection"
.end annotation


# instance fields
.field final card:Landroid/widget/LinearLayout;

.field final chevronView:Landroid/widget/TextView;

.field final content:Landroid/widget/LinearLayout;

.field final titleView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    .line 50
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->content:Landroid/widget/LinearLayout;

    .line 51
    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->titleView:Landroid/widget/TextView;

    .line 52
    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->chevronView:Landroid/widget/TextView;

    .line 53
    return-void
.end method
