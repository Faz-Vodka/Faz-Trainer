.class final Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
.super Ljava/lang/Object;
.source "PedDlcSupport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/PedDlcSupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RpfNode"
.end annotation


# instance fields
.field final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;",
            ">;"
        }
    .end annotation
.end field

.field compressedSize:I

.field dstOffset:J

.field encryptionFlag:I

.field flatIndex:I

.field final isDir:Z

.field final isResource:Z

.field final name:Ljava/lang/String;

.field nameOffset:I

.field newBytes:[B

.field resW2:I

.field resW3:I

.field srcOffset:J

.field srcPayloadLen:J

.field uncompressedSize:I


# direct methods
.method constructor <init>(ZZLjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isResource:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    return-void
.end method
