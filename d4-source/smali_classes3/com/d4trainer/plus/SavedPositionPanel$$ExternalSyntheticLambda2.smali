.class public final synthetic Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# instance fields
.field public final synthetic f$0:Lc/v;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lc/v;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;->f$0:Lc/v;

    iput p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final onReply(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;->f$0:Lc/v;

    iget v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->lambda$checkLoad$2(Lc/v;ILjava/lang/String;)V

    return-void
.end method
