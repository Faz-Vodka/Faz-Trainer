.class Lcom/d4trainer/plus/D4TMenuRegistrar$84;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$host:Lc/v;

.field final synthetic val$okMsg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$cmd:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$okMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$cmd:Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;->val$okMsg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->-$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
