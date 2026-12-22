.class Lcom/d4trainer/plus/SavedPositionPanel$4;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->teleportToSaved(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$4;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$4;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 3

    const-string v0, "OK"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$4;->val$host:Lc/v;

    const-string v0, "Teleported to"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$4;->val$pos:Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v1, v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$4;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
