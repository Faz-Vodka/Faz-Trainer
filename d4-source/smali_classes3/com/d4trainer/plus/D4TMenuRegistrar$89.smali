.class Lcom/d4trainer/plus/D4TMenuRegistrar$89;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clip:Ljava/lang/String;

.field final synthetic val$dict:Ljava/lang/String;

.field final synthetic val$host:Lc/v;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$dict:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$clip:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$dict:Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$clip:Ljava/lang/String;

    iget-object v3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$89;->val$title:Ljava/lang/String;

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->playAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
