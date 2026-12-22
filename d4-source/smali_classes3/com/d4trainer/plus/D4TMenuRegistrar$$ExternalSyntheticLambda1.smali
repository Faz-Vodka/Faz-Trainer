.class public final synthetic Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lc/v;


# direct methods
.method public synthetic constructor <init>(Lc/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda1;->f$0:Lc/v;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda1;->f$0:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->lambda$scheduleWardrobeSync$3(Lc/v;)V

    return-void
.end method
