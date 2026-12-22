.class public final Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;
.super Ljava/lang/Object;
.source "SaveManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SaveManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BackupInfo"
.end annotation


# instance fields
.field public final dir:Ljava/io/File;

.field public final lastModified:J

.field public final latestMission:Ljava/lang/String;

.field public final latestPercent:F

.field public final name:Ljava/lang/String;

.field public final slotCount:I

.field public final totalBytes:J


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/lang/String;JILjava/lang/String;FJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->dir:Ljava/io/File;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    iput-wide p3, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->lastModified:J

    iput p5, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->slotCount:I

    iput-object p6, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    iput p7, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestPercent:F

    iput-wide p8, p0, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->totalBytes:J

    return-void
.end method
