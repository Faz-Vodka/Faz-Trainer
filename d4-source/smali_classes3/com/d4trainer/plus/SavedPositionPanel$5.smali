.class Lcom/d4trainer/plus/SavedPositionPanel$5;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"

# interfaces
.implements Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/SavedPositionPanel;->promptSaveCurrentPosition(Lc/v;)V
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

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$5;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Ljava/lang/String;)V
    .locals 7

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$sfputsFetchingSinceMs(J)V

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$5;->val$host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->parseLiveReply(Ljava/lang/String;)Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$5;->val$host:Lc/v;

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$5;->val$host:Lc/v;

    iget v2, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    iget v3, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    iget v4, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    iget v5, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->heading:F

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/SavedPositionPanel;->-$$Nest$smshowNameInputDialog(Lc/v;FFFFLjava/lang/String;)V

    return-void
.end method
