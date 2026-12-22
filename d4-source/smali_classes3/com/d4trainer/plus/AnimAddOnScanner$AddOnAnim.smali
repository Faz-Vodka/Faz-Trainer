.class public final Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;
.super Ljava/lang/Object;
.source "AnimAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/AnimAddOnScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddOnAnim"
.end annotation


# instance fields
.field public final animDict:Ljava/lang/String;

.field public final animName:Ljava/lang/String;

.field public final displayName:Ljava/lang/String;

.field public final sourcePack:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    iput-object p3, p0, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->sourcePack:Ljava/lang/String;

    return-void
.end method
