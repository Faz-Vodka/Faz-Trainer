.class public final synthetic Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/d4trainer/plus/D4ExtClient$Request;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/d4trainer/plus/D4ExtClient$Request;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;->f$0:Lcom/d4trainer/plus/D4ExtClient$Request;

    iput-object p2, p0, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;->f$0:Lcom/d4trainer/plus/D4ExtClient$Request;

    iget-object v1, p0, Lcom/d4trainer/plus/D4ExtClient$Request$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/D4ExtClient$Request;->lambda$run$0$com-d4trainer-plus-D4ExtClient$Request(Ljava/lang/String;)V

    return-void
.end method
