.class public final Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/SavedPositionPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SavedPos"
.end annotation


# instance fields
.field public final heading:F

.field public final name:Ljava/lang/String;

.field final placement:Ljava/lang/String;

.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method public constructor <init>(Ljava/lang/String;FFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    iput p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    iput p3, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    iput p4, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    iput p5, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->heading:F

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->heading:F

    iput p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    iput p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    iput p1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    return-void
.end method
