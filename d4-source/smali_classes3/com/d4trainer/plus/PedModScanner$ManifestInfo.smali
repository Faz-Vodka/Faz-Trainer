.class final Lcom/d4trainer/plus/PedModScanner$ManifestInfo;
.super Ljava/lang/Object;
.source "PedModScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/PedModScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ManifestInfo"
.end annotation


# instance fields
.field final directDlcFiles:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final dlcPackNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field fileLength:J

.field final gameFolders:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field lastModified:J


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->dlcPackNames:Ljava/util/Set;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->gameFolders:Ljava/util/LinkedHashSet;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->lastModified:J

    iput-wide v0, p0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->fileLength:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/d4trainer/plus/PedModScanner-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;-><init>()V

    return-void
.end method
