.class Lcom/d4trainer/plus/AnimAddOnScanner$4;
.super Ljava/lang/Object;
.source "AnimAddOnScanner.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnScanner;->scanAllAddOnAnims(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;)I
    .locals 2

    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->displayName:Ljava/lang/String;

    iget-object v1, p2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->displayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p1, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    iget-object v1, p2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    iget-object p2, p2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    check-cast p2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/AnimAddOnScanner$4;->compare(Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;)I

    move-result p1

    return p1
.end method
