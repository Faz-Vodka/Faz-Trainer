.class Lcom/d4trainer/bodyguard/BodyguardPanel$2;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->show(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$2;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBodyguardStatusUpdated(Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 1

    .line 193
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$2;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    if-ne p1, v0, :cond_0

    .line 194
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$2;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshDynamicViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 196
    :cond_0
    return-void
.end method
