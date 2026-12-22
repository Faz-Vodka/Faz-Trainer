.class public final synthetic Ld/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpChangedListener;


# instance fields
.field public final synthetic a:Lcom/d4trainer/overlay/TrainerOverlayService;


# direct methods
.method public synthetic constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld/k;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    return-void
.end method


# virtual methods
.method public final onOpChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Ld/k;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0, p1, p2}, Lcom/d4trainer/overlay/TrainerOverlayService;->a(Lcom/d4trainer/overlay/TrainerOverlayService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
