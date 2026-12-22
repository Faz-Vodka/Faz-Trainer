.class public final enum Le/j;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum a:Le/j;

.field public static final enum b:Le/j;

.field public static final enum c:Le/j;

.field public static final synthetic d:[Le/j;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Le/j;

    const-string v1, "CLASS_A"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Le/j;->a:Le/j;

    new-instance v1, Le/j;

    const-string v2, "CLASS_B"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Le/j;->b:Le/j;

    new-instance v2, Le/j;

    const-string v3, "CLASS_C"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Le/j;

    const-string v4, "CLASS_D"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Le/j;->c:Le/j;

    filled-new-array {v0, v1, v2, v3}, [Le/j;

    move-result-object v0

    sput-object v0, Le/j;->d:[Le/j;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Le/j;
    .locals 1

    const-class v0, Le/j;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Le/j;

    return-object p0
.end method

.method public static values()[Le/j;
    .locals 1

    sget-object v0, Le/j;->d:[Le/j;

    invoke-virtual {v0}, [Le/j;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le/j;

    return-object v0
.end method
