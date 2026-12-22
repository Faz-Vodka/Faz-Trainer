.class public final Lcom/d4trainer/plus/PedModScanner$PedModPack;
.super Ljava/lang/Object;
.source "PedModScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/PedModScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PedModPack"
.end annotation


# instance fields
.field public final dlcFile:Ljava/io/File;

.field public final modelNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final packName:Ljava/lang/String;

.field public final relPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/PedModScanner$PedModPack;->relPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/PedModScanner$PedModPack;->dlcFile:Ljava/io/File;

    iput-object p4, p0, Lcom/d4trainer/plus/PedModScanner$PedModPack;->modelNames:Ljava/util/List;

    return-void
.end method
