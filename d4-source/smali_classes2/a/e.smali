.class public final La/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, La/e;->a:Z

    nop

    nop

    iput-object p3, p0, La/e;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)La/e;
    .locals 2

    new-instance v0, La/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p0}, La/e;-><init>(ZZLjava/lang/String;)V

    return-object v0
.end method
