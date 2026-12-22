.class final Lcom/d4trainer/plus/GameVersionDetector$DetectResult;
.super Ljava/lang/Object;
.source "GameVersionDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/GameVersionDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DetectResult"
.end annotation


# instance fields
.field final summary:Ljava/lang/String;

.field final version:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->version:I

    iput-object p2, p0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->summary:Ljava/lang/String;

    return-void
.end method
