.class public final Lcom/d4trainer/bodyguard/BodyguardProfile;
.super Ljava/lang/Object;
.source "BodyguardProfile.java"


# instance fields
.field public final builtIn:Z

.field public final config:Lcom/d4trainer/bodyguard/BodyguardConfig;

.field public final id:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    .line 16
    iput-boolean p3, p0, Lcom/d4trainer/bodyguard/BodyguardProfile;->builtIn:Z

    .line 17
    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p4, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p4}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    :goto_0
    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardProfile;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 18
    return-void
.end method
