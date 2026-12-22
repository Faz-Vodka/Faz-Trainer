.class public final Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddOnWeapon"
.end annotation


# instance fields
.field public final displayName:Ljava/lang/String;

.field public final sourcePack:Ljava/lang/String;

.field public final weaponCode:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;->weaponCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;->sourcePack:Ljava/lang/String;

    return-void
.end method
