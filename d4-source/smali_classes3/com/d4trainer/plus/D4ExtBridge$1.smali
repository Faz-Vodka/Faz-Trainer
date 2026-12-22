.class Lcom/d4trainer/plus/D4ExtBridge$1;
.super Ljava/lang/Object;
.source "D4ExtBridge.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4ExtBridge;->handleExtraTransact(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4ExtBridge$1;->val$cb:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->-$$Nest$sfgetsGamepadCb()Landroid/os/IBinder;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/D4ExtBridge$1;->val$cb:Landroid/os/IBinder;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtBridge;->-$$Nest$sfputsGamepadCb(Landroid/os/IBinder;)V

    :cond_0
    return-void
.end method
