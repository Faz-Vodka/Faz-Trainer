.class public final Ld/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:F

.field public final b:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, La/i;->j(F)F

    move-result p1

    iput p1, p0, Ld/g;->a:F

    invoke-static {p2}, La/i;->j(F)F

    move-result p1

    iput p1, p0, Ld/g;->b:F

    return-void
.end method
