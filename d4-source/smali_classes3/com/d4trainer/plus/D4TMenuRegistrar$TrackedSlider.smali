.class final Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackedSlider"
.end annotation


# instance fields
.field final defaultVal:D

.field final item:Le/d;


# direct methods
.method constructor <init>(Le/d;D)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;->item:Le/d;

    iput-wide p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;->defaultVal:D

    return-void
.end method
