.class public final synthetic Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lc/v;


# direct methods
.method public synthetic constructor <init>(ILc/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;->f$1:Lc/v;

    return-void
.end method


# virtual methods
.method public final onReply(Ljava/lang/String;)V
    .locals 2

    iget v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;->f$1:Lc/v;

    invoke-static {v0, v1, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->lambda$syncTopDown$0(ILc/v;Ljava/lang/String;)V

    return-void
.end method
