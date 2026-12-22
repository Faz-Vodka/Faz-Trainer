.class final Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ScanRoot"
.end annotation


# instance fields
.field final dir:Ljava/io/File;

.field final isModsDir:Z


# direct methods
.method constructor <init>(Ljava/io/File;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->dir:Ljava/io/File;

    iput-boolean p2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    return-void
.end method
