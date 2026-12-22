.class Lcom/d4trainer/plus/AnimAddOnPanel$2;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smbuildDictsCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetsLiveFilteredCsv()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    invoke-static {v0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smrequestLiveDictFilter(Lc/v;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "anim_addons"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "anim_manage_list"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$2;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_2
    return-void
.end method
