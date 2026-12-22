.class public final Ld/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld/h;->a:I

    iput p2, p0, Ld/h;->b:I

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ld/h;->c:I

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ld/h;->d:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Ld/h;->d:I

    iget p0, p0, Ld/h;->b:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Ld/h;->c:I

    iget p0, p0, Ld/h;->a:I

    sub-int/2addr v0, p0

    return v0
.end method
