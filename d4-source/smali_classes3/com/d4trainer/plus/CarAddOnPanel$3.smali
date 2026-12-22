.class Lcom/d4trainer/plus/CarAddOnPanel$3;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/CarAddOnPanel;->triggerLiveFilterCheckIfNeeded(Lc/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeSub:Ljava/lang/String;

.field final synthetic val$codesCsv:Ljava/lang/String;

.field final synthetic val$expectLen:I

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(ILjava/lang/String;Lc/v;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$expectLen:I

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$codesCsv:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    iput-object p4, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$activeSub:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLiveCheckRunning(Z)V

    if-eqz p1, :cond_7

    const-string v1, "OK:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$expectLen:I

    if-ne v1, v2, :cond_7

    nop

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x31

    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetsLiveMask()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$codesCsv:Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetsLiveMaskKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v0

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v3

    :goto_2
    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$codesCsv:Ljava/lang/String;

    invoke-static {v4}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLiveMaskKey(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLiveMask(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLiveMaskValidCount(I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLastLiveCheckMs(J)V

    iget p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$expectLen:I

    if-ge v2, p1, :cond_4

    move v0, v3

    :cond_4
    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLiveMaskHasUnmounted(Z)V

    if-nez v2, :cond_5

    invoke-static {v4, v5}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfputsLastZeroMaskMs(J)V

    :cond_5
    if-eqz v1, :cond_7

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$activeSub:Ljava/lang/String;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$activeSub:Ljava/lang/String;

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "veh_manage_cars"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smisManageInputActive()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    goto :goto_3

    :cond_6
    iget-object p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$3;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_7
    :goto_3
    return-void
.end method
