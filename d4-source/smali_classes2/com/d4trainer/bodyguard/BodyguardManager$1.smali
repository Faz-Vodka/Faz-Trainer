.class Lcom/d4trainer/bodyguard/BodyguardManager$1;
.super Ljava/lang/Object;
.source "BodyguardManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardManager;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardManager$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->-$$Nest$fputpollingScheduled(Lcom/d4trainer/bodyguard/BodyguardManager;Z)V

    .line 92
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->checkStatus(Z)V

    .line 93
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardManager$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->-$$Nest$mscheduleNextPollIfNeeded(Lcom/d4trainer/bodyguard/BodyguardManager;)V

    .line 94
    return-void
.end method
