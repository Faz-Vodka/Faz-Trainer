.class public final Lcom/d4trainer/spawner/VehicleCatalog;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static getCategories()[Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategories()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCategoryCount()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryCount()I

    move-result v0

    return v0
.end method

.method public static getCategoryItems(I)[Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCategoryName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static parseCategoryIndex(Ljava/lang/String;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "veh_cat_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    :try_start_0
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2

    invoke-static {}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    return v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return v0
.end method
