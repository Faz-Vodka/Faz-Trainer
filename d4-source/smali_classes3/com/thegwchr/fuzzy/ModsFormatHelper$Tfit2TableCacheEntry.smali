.class final Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;
.super Ljava/lang/Object;
.source "ModsFormatHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/ModsFormatHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tfit2TableCacheEntry"
.end annotation


# instance fields
.field final blobRef:[B

.field final sigHash:I

.field final tables:[[I


# direct methods
.method constructor <init>([BI[[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->blobRef:[B

    iput p2, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->sigHash:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->tables:[[I

    return-void
.end method
