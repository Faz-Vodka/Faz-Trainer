.class final Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnimEntry"
.end annotation


# instance fields
.field final animDict:Ljava/lang/String;

.field final animName:Ljava/lang/String;

.field final displayName:Ljava/lang/String;

.field final mounted:Z

.field final searchKey:Ljava/lang/String;

.field final subtitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->animDict:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->animName:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->subtitle:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->mounted:Z

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, " "

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;->searchKey:Ljava/lang/String;

    return-void
.end method
