.class public final enum Lcom/d4trainer/bodyguard/BodyguardEntry$State;
.super Ljava/lang/Enum;
.source "BodyguardEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/bodyguard/BodyguardEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/d4trainer/bodyguard/BodyguardEntry$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/d4trainer/bodyguard/BodyguardEntry$State;

.field public static final enum ALIVE:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

.field public static final enum DEAD:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

.field public static final enum MISSING:Lcom/d4trainer/bodyguard/BodyguardEntry$State;


# direct methods
.method private static synthetic $values()[Lcom/d4trainer/bodyguard/BodyguardEntry$State;
    .locals 3

    .line 31
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->ALIVE:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->DEAD:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->MISSING:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    filled-new-array {v0, v1, v2}, [Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 32
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    const-string v1, "ALIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardEntry$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->ALIVE:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    .line 33
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    const-string v1, "DEAD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardEntry$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->DEAD:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    .line 34
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    const-string v1, "MISSING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardEntry$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->MISSING:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    .line 31
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->$values()[Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->$VALUES:[Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardEntry$State;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 31
    const-class v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-object p0
.end method

.method public static values()[Lcom/d4trainer/bodyguard/BodyguardEntry$State;
    .locals 1

    .line 31
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->$VALUES:[Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    invoke-virtual {v0}, [Lcom/d4trainer/bodyguard/BodyguardEntry$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-object v0
.end method
