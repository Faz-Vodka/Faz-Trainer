.class public interface abstract Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ScanCallback"
.end annotation


# virtual methods
.method public abstract onScanComplete(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation
.end method
