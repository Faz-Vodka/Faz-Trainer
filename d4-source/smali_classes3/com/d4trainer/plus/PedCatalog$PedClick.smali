.class final Lcom/d4trainer/plus/PedCatalog$PedClick;
.super Ljava/lang/Object;
.source "PedCatalog.java"

# interfaces
.implements Le/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/PedCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PedClick"
.end annotation


# instance fields
.field private final host:Lc/v;

.field private final modelLower:Ljava/lang/String;


# direct methods
.method constructor <init>(Lc/v;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/PedCatalog$PedClick;->host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/plus/PedCatalog$PedClick;->modelLower:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/PedCatalog$PedClick;->host:Lc/v;

    iget-object v1, p0, Lcom/d4trainer/plus/PedCatalog$PedClick;->modelLower:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->applyPlayerModelChecked(Lc/v;Ljava/lang/String;)V

    return-void
.end method
