.class public final Le/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/ArrayList;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Le/l;->d:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Le/l;->e:I

    iput v0, p0, Le/l;->f:I

    iput-object p1, p0, Le/l;->a:Ljava/lang/String;

    iput-object p2, p0, Le/l;->b:Ljava/lang/String;

    iput-object p3, p0, Le/l;->c:Ljava/lang/String;

    return-void
.end method
