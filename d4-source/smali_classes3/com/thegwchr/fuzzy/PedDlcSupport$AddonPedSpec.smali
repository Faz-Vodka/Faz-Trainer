.class final Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;
.super Ljava/lang/Object;
.source "PedDlcSupport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/PedDlcSupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AddonPedSpec"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final propsName:Ljava/lang/String;

.field final streamed:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->name:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->streamed:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->propsName:Ljava/lang/String;

    return-void
.end method
