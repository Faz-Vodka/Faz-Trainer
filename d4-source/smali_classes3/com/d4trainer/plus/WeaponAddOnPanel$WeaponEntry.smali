.class final Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WeaponEntry"
.end annotation


# instance fields
.field final displayName:Ljava/lang/String;

.field final searchBlob:Ljava/lang/String;

.field final subtitle:Ljava/lang/String;

.field final weaponCode:Ljava/lang/String;

.field final weaponType:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->weaponCode:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->subtitle:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->searchBlob:Ljava/lang/String;

    iput p5, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;->weaponType:I

    return-void
.end method
