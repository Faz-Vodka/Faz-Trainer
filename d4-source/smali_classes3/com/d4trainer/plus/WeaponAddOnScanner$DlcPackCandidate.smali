.class final Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DlcPackCandidate"
.end annotation


# instance fields
.field final dlcRpf:Ljava/io/File;

.field final fromModsDir:Z

.field final packName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->fromModsDir:Z

    return-void
.end method
