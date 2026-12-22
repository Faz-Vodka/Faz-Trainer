.class final Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;
.super Ljava/lang/Object;
.source "ModsFormatHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/ModsFormatHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedRpfToc"
.end annotation


# instance fields
.field final entryCount:I

.field final nameShift:I

.field final names:[B

.field final namesLen:I

.field final table:[B


# direct methods
.method constructor <init>(III[B[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->entryCount:I

    iput p2, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->namesLen:I

    iput p3, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->nameShift:I

    iput-object p4, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    iput-object p5, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->names:[B

    return-void
.end method
