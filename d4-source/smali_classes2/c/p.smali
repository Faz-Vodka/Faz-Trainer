.class public final synthetic Lc/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/d4trainer/overlay/TrainerOverlayService;


# direct methods
.method public synthetic constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;I)V
    .locals 0

    iput p2, p0, Lc/p;->a:I

    iput-object p1, p0, Lc/p;->b:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lc/p;->a:I

    iget-object p0, p0, Lc/p;->b:Lcom/d4trainer/overlay/TrainerOverlayService;

    packed-switch v0, :pswitch_data_0

    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->b(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    return-void

    :pswitch_0
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->d(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    return-void

    :pswitch_1
    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->c(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    return-void

    :pswitch_2
    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->onGameProcessDied()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
