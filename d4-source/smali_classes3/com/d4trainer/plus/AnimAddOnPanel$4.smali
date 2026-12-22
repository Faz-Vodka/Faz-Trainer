.class Lcom/d4trainer/plus/AnimAddOnPanel$4;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->requestLiveDictFilter(Lc/v;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dictsCsv:Ljava/lang/String;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Ljava/lang/String;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$dictsCsv:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfputsLiveFilterInFlight(Z)V

    if-eqz p1, :cond_3

    const-string v1, "OK:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    nop

    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_2

    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfputsLiveMountedDicts(Ljava/util/Set;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$4;->val$dictsCsv:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfputsLiveFilteredCsv(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$4$1;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$4;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    :goto_1
    return-void
.end method
