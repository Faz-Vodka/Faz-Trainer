.class Lcom/d4trainer/plus/AnimAddOnPanel$1;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->playAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$displayName:Ljava/lang/String;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$1;->val$displayName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel$1$1;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
