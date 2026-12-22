.class Lcom/d4trainer/plus/TouchControlHud$14;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->buildSpoonerRightCluster()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$14;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$14;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    const/16 v0, 0x20

    invoke-static {p1, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$mfireAction(Lcom/d4trainer/plus/TouchControlHud;I)V

    return-void
.end method
