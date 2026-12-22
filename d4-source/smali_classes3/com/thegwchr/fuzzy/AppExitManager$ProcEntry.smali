.class final Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;
.super Ljava/lang/Object;
.source "AppExitManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/AppExitManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ProcEntry"
.end annotation


# instance fields
.field final pid:I

.field final processName:Ljava/lang/String;

.field final uid:I


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    iput p2, p0, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->uid:I

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, ""

    :goto_0
    iput-object p3, p0, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    return-void
.end method
