.class public final Lcom/d4trainer/plus/WardrobeNumber;
.super Ljava/lang/Object;
.source "WardrobeNumber.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/lang/String;I)I
    .locals 1

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz p0, :cond_1

    if-ge p0, p1, :cond_1

    move v0, p0

    :cond_1
    return v0

    :catch_0
    move-exception p0

    return v0

    :cond_2
    :goto_0
    return v0
.end method
