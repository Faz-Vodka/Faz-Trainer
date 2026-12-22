.class Lcom/d4trainer/plus/AnimAddOnPanel$5;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$5;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$5;->val$host:Lc/v;

    const-string v0, "anim_addons"

    iput-object v0, p1, Lc/v;->h:Ljava/lang/String;

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$5;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    return-void
.end method
