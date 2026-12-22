.class public final Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;
.super Ljava/lang/Object;
.source "BodyguardCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WeaponItem"
.end annotation


# instance fields
.field public final label:Ljava/lang/String;

.field public final weaponId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->label:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->weaponId:Ljava/lang/String;

    .line 32
    return-void
.end method
