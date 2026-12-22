.class Lcom/d4trainer/plus/AnimAddOnPanel$10;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->triggerRescan(Lc/v;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanComplete(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smbuildDictsCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    invoke-static {v1, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smrequestLiveDictFilter(Lc/v;Ljava/lang/String;)V

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    const-string v1, "Detected "

    const-string v2, "Terdeteksi "

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "animations"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "anim_addons"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    iget-object p1, p1, Lc/v;->h:Ljava/lang/String;

    const-string v0, "anim_manage_list"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$10;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V

    :cond_3
    return-void
.end method
