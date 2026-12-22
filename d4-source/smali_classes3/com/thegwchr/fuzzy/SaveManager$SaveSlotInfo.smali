.class public final Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;
.super Ljava/lang/Object;
.source "SaveManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SaveManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SaveSlotInfo"
.end annotation


# instance fields
.field public final checksumValid:Z

.field public final displayName:Ljava/lang/String;

.field public final file:Ljava/io/File;

.field public final fileName:Ljava/lang/String;

.field public final fileSize:J

.field public final isAutosave:Z

.field public isNextToLoad:Z

.field public final lastModified:J

.field public final missionName:Ljava/lang/String;

.field public final progressPercent:F

.field public final slotIndex:I


# direct methods
.method public constructor <init>(Ljava/io/File;IZLjava/lang/String;Ljava/lang/String;FZJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->fileName:Ljava/lang/String;

    iput p2, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->slotIndex:I

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isAutosave:Z

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->displayName:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->missionName:Ljava/lang/String;

    iput p6, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->progressPercent:F

    iput-boolean p7, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->checksumValid:Z

    iput-wide p8, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->lastModified:J

    iput-wide p10, p0, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->fileSize:J

    return-void
.end method
