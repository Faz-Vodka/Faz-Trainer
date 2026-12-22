.class public final Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;
.super Ljava/lang/Object;
.source "BodyguardCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Preset"
.end annotation


# instance fields
.field public final category:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final modelName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->label:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->category:Ljava/lang/String;

    .line 22
    return-void
.end method
