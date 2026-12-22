.class public final Lcom/d4trainer/plus/D4TLocale;
.super Ljava/lang/Object;
.source "D4TLocale.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/D4TLocale$Indonesian;
    }
.end annotation


# static fields
.field private static final CODES:[Ljava/lang/String;

.field private static final FILE_NAME:Ljava/lang/String; = "d4t_lang.txt"

.field public static final LANG_EN:Ljava/lang/String; = "en"

.field public static final LANG_ES:Ljava/lang/String; = "es"

.field public static final LANG_ID:Ljava/lang/String; = "id"

.field private static final NAMES:[Ljava/lang/String;

.field private static final PREF_KEY:Ljava/lang/String; = "d4t_language"

.field private static volatile sLang:Ljava/lang/String;

.field private static volatile sLastFileCheck:J


# direct methods
.method static bridge synthetic -$$Nest$sminitBodyguardAndPanels()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initBodyguardAndPanels()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminitBuiltInDescriptions()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initBuiltInDescriptions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminitBuiltInItems()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initBuiltInItems()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminitExtraDescriptions()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initExtraDescriptions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminitExtraItemsAndOptions()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initExtraItemsAndOptions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminitGeneralAndMenus()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->initGeneralAndMenus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 8

    const-string v0, "en"

    sput-object v0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/plus/D4TLocale;->sLastFileCheck:J

    const-string v6, "zh"

    const-string v7, "vi"

    const-string v2, "en"

    const-string v3, "id"

    const-string v4, "es"

    const-string v5, "pt"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    const-string v5, "\u7b80\u4f53\u4e2d\u6587"

    const-string v6, "Ti\u1ebfng Vi\u1ec7t"

    const-string v1, "English"

    const-string v2, "Bahasa Indonesia"

    const-string v3, "Espa\u00f1ol"

    const-string v4, "Portugu\u00eas (Brasil)"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TLocale;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dictionary()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    const-string v1, "es"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    return-object v0

    :cond_0
    const-string v1, "id"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/d4trainer/plus/D4TLocale$Indonesian;->MAP:Ljava/util/Map;

    return-object v0

    :cond_1
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerLanguages;->get(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static fingerprintError(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "Unknown libgtav.so fingerprint \u2014 native bridge disabled"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static getDisplayName()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->NAMES:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static getLang()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "d4t_lang.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    :cond_2
    :goto_1
    nop

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    :try_start_5
    const-string v1, "launcher"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "d4t_language"

    const-string v2, "en"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :goto_2
    goto :goto_3

    :catchall_3
    move-exception p0

    goto :goto_2

    :cond_4
    :goto_3
    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->use(Ljava/lang/String;)V

    return-void
.end method

.method private static initBodyguardAndPanels()V
    .locals 2

    const-string v0, "Super"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sports"

    const-string v1, "Sport"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sports Classics"

    const-string v1, "Sport Klasik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Muscle"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Coupes"

    const-string v1, "Coupe"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sedans"

    const-string v1, "Sedan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SUVs"

    const-string v1, "SUV"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Off-Road"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Compacts"

    const-string v1, "Kompak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Motorcycles"

    const-string v1, "Motor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Helicopters"

    const-string v1, "Helikopter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Planes"

    const-string v1, "Pesawat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Military"

    const-string v1, "Militer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Emergency"

    const-string v1, "Darurat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Service"

    const-string v1, "Layanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Boats"

    const-string v1, "Perahu & Kapal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Industrial"

    const-string v1, "Industri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Commercial"

    const-string v1, "Komersial"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vans"

    const-string v1, "Van"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Utility"

    const-string v1, "Utilitas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles"

    const-string v1, "Sepeda"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open Wheel"

    const-string v1, "Balap Formula"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ALL CATEGORIES"

    const-string v1, "SEMUA KATEGORI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "BACK TO MY ADD ON CARS"

    const-string v1, "KEMBALI KE MOBIL ADD-ON"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ADD CUSTOM CAR TO LIST"

    const-string v1, "TAMBAH MOBIL KUSTOM KE DAFTAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Title (e.g. Lada Vesta)"

    const-string v1, "Nama Mobil (mis. Avanza)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model code (e.g. vesta)"

    const-string v1, "Kode Model (mis. vesta)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No saved cars yet."

    const-string v1, "Belum ada mobil tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No saved add-on cars. Open Manage Car List to add."

    const-string v1, "Belum ada mobil add-on. Buka Kelola Daftar Mobil untuk menambah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter Title and Model Code"

    const-string v1, "Masukkan Nama dan Kode Model"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add or remove custom add-on vehicles."

    const-string v1, "Tambah atau hapus kendaraan add-on kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select a vehicle category."

    const-string v1, "Pilih kategori kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a vehicle to spawn using Spawn Settings."

    const-string v1, "Ketuk kendaraan untuk spawn sesuai Pengaturan Spawn."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a saved car to spawn using Spawn Settings."

    const-string v1, "Ketuk mobil tersimpan untuk spawn sesuai Pengaturan Spawn."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle spawner unavailable"

    const-string v1, "Spawner kendaraan tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model unsupported on mobile (crash prevented)"

    const-string v1, "Model tidak didukung di mobile (crash dicegah)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add-on not mounted in game (check dlclist.xml / mods)"

    const-string v1, "Add-on belum ter-mount di game (cek dlclist.xml / mods)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawning vehicle"

    const-string v1, "Memunculkan kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invalid vehicle model name"

    const-string v1, "Nama model kendaraan tidak valid"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ACTIVE SQUAD (0)"

    const-string v1, "PASUKAN AKTIF (0)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ALIVE"

    const-string v1, "HIDUP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DEAD"

    const-string v1, "MATI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MISSING"

    const-string v1, "HILANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "APPEARANCE"

    const-string v1, "TAMPILAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTO-RESPAWN & RECOVERY"

    const-string v1, "RESPAWN & PEMULIHAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "COMBAT"

    const-string v1, "PERTEMPURAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CUSTOM MODEL NAME OR HASH"

    const-string v1, "NAMA MODEL / HASH KUSTOM"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DISMISS"

    const-string v1, "BUBAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DISMISS ALL"

    const-string v1, "BUBARKAN SEMUA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DUP"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FOLLOW"

    const-string v1, "IKUTI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FORMATION & FOLLOW"

    const-string v1, "FORMASI & IKUTI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GLOBAL"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HEAL"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HOLD"

    const-string v1, "TAHAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ATTACK"

    const-string v1, "SERANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CEASE FIRE"

    const-string v1, "TAHAN TEMBAK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOAD"

    const-string v1, "MUAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PED MODEL (GLOBAL)"

    const-string v1, "MODEL NPC (GLOBAL)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PHYSICAL"

    const-string v1, "FISIK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PRESET"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PROFILES"

    const-string v1, "PROFIL"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "QUICK COMMANDS"

    const-string v1, "PERINTAH CEPAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RELATIONSHIPS"

    const-string v1, "HUBUNGAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REN"

    const-string v1, "NAMA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RESET GLOBAL SETTINGS TO DEFAULT"

    const-string v1, "RESET KE BAWAAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REVERT GLOBAL"

    const-string v1, "RESET GLOBAL"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE NEW"

    const-string v1, "SIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SET"

    const-string v1, "ATUR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SPAWN QUANTITY"

    const-string v1, "JUMLAH SPAWN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SWAP"

    const-string v1, "GANTI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SYNC"

    const-string v1, "SINKRON"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "USE"

    const-string v1, "PAKAI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VEHICLES"

    const-string v1, "KENDARAAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WEAPONS"

    const-string v1, "SENJATA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accuracy"

    const-string v1, "Akurasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Allow Drive-By"

    const-string v1, "Tembak dari Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Allow Drive-By Shooting"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Always Friend"

    const-string v1, "Selalu Teman"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ammo"

    const-string v1, "Peluru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ammo Count"

    const-string v1, "Jumlah Peluru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Anti-Ragdoll"

    const-string v1, "Anti Ragdoll"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Armor"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attachments"

    const-string v1, "Aksesoris"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attachments & tints apply automatically only to compatible firearms."

    const-string v1, "Aksesoris & warna otomatis diterapkan hanya pada senjata yang kompatibel."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attack Target"

    const-string v1, "Serang Target"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Replace Missing/Stuck"

    const-string v1, "Auto-Ganti Hilang/Macet"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Respawn Dead"

    const-string v1, "Auto-Respawn Mati"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-TP Distance"

    const-string v1, "Jarak Auto-TP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Teleport If Far"

    const-string v1, "Auto-TP Jika Jauh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blip Color"

    const-string v1, "Warna Ikon Peta"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bodyguard settings reset to defaults"

    const-string v1, "Pengaturan pengawal dikembalikan ke bawaan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cease Fire"

    const-string v1, "Tahan Tembak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Combat Ability"

    const-string v1, "Kemampuan Tempur"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Combat Movement"

    const-string v1, "Gerak Tempur"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Combat Range"

    const-string v1, "Jarak Tempur"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom overhead label..."

    const-string v1, "Label nama di atas kepala..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom ped model / hash..."

    const-string v1, "Kode model NPC / hash kustom..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dismiss All"

    const-string v1, "Bubarkan Semua"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Edit name above, then tap APPLY"

    const-string v1, "Ubah nama di atas, lalu ketuk TERAPKAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter a valid ped model or hash"

    const-string v1, "Masukkan nama model NPC atau hash yang valid"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter ped model name or hex/int hash"

    const-string v1, "Masukkan nama model NPC atau hash hex/angka"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fight Police"

    const-string v1, "Lawan Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Follow"

    const-string v1, "Ikuti"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Follow Distance"

    const-string v1, "Jarak Ikuti"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Follow Speed"

    const-string v1, "Kecepatan Ikuti"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Formation"

    const-string v1, "Formasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Friendly Fire"

    const-string v1, "Tembak Rekan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Global model changes apply on next spawn. Tap a bodyguard in Active Squad to swap model live."

    const-string v1, "Perubahan model global berlaku pada spawn berikutnya. Ketuk pengawal di Pasukan Aktif untuk ganti langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Heal All"

    const-string v1, "Heal Semua"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Health"

    const-string v1, "Kesehatan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hold Pos"

    const-string v1, "Tahan Posisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Ammo"

    const-string v1, "Peluru Unlimited"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invincible"

    const-string v1, "Kebal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launch Story mode to spawn bodyguards."

    const-string v1, "Masuk ke Mode Cerita untuk memanggil pengawal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Map Blip"

    const-string v1, "Ikon Peta"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model Preset"

    const-string v1, "Preset Model"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model swap respawns this slot in-place while preserving overrides."

    const-string v1, "Ganti model akan respawn slot ini di tempat dengan tetap menjaga pengaturan kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No active bodyguards. Tap Spawn above or load a Profile."

    const-string v1, "Belum ada pengawal aktif. Ketuk Spawn di atas atau muat Profil."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Overhead Label"

    const-string v1, "Label Nama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Overhead Name Label"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Own Escort SUV spawns a shared Granger SUV that follows your vehicle."

    const-string v1, "SUV Pengawal memunculkan Granger SUV yang mengikuti kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pauses safely during death screens, fades, and character switches."

    const-string v1, "Otomatis jeda dengan aman saat mati, layar gelap, atau ganti karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pedestrian Attitude"

    const-string v1, "Sikap ke Warga"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player Attitude"

    const-string v1, "Sikap ke Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Police Attitude"

    const-string v1, "Sikap ke Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Profile name..."

    const-string v1, "Nama profil..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Outfit"

    const-string v1, "Pakaian Acak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Outfit Variation"

    const-string v1, "Variasi Pakaian"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Weapon Per Guard"

    const-string v1, "Senjata Acak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Wpn"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random outfit only alters models with multiple asset variations."

    const-string v1, "Pakaian acak hanya berlaku untuk model yang memiliki variasi pakaian."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rearm All"

    const-string v1, "Isi Peluru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Respawn Delay"

    const-string v1, "Jeda Respawn"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Revive Dead"

    const-string v1, "Revive Mati"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Seat Preference"

    const-string v1, "Pilihan Kursi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoot Rate"

    const-string v1, "Laju Tembak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TP To Me"

    const-string v1, "TP ke Saya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap any active bodyguard to inspect or override settings."

    const-string v1, "Ketuk pengawal aktif untuk memeriksa atau mengubah pengaturannya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Behavior"

    const-string v1, "Perilaku Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon"

    const-string v1, "Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "e.g. s_m_y_swat_01 or 0x8D8F1B10"

    const-string v1, "mis. s_m_y_swat_01 atau 0x8D8F1B10"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Security Guard"

    const-string v1, "Penjaga"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Security"

    const-string v1, "Keamanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High Security"

    const-string v1, "Keamanan Tinggi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SWAT Tactical"

    const-string v1, "SWAT Taktis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tactical"

    const-string v1, "Taktis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Armored Guard"

    const-string v1, "Penjaga Baja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Law"

    const-string v1, "Hukum"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FIB Agent"

    const-string v1, "Agen FIB"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Agency"

    const-string v1, "Agensi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "IAA Suit"

    const-string v1, "Setelan IAA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gang"

    const-string v1, "Geng"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ballas Gang"

    const-string v1, "Geng Ballas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vagos Gang"

    const-string v1, "Geng Vagos"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unarmed"

    const-string v1, "Tangan Kosong"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Aggressive"

    const-string v1, "Agresif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Any Free Seat"

    const-string v1, "Kursi Mana Saja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Average"

    const-string v1, "Rata-rata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Defensive"

    const-string v1, "Bertahan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter Player Veh"

    const-string v1, "Masuk Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ext. Clip"

    const-string v1, "Mag Besar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Far"

    const-string v1, "Jauh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flashlight"

    const-string v1, "Senter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Front"

    const-string v1, "Depan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Front Passenger"

    const-string v1, "Kursi Depan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grip"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hostile"

    const-string v1, "Musuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Instant Warp"

    const-string v1, "Warp Instan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Line Behind"

    const-string v1, "Baris Belakang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Medium"

    const-string v1, "Sedang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Near"

    const-string v1, "Dekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Neutral"

    const-string v1, "Netral"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Offensive"

    const-string v1, "Menyerang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Own Escort SUV"

    const-string v1, "SUV Pengawal Sendiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Poor"

    const-string v1, "Rendah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Professional"

    const-string v1, "Profesional"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rear Left"

    const-string v1, "Belakang Kiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rear Right"

    const-string v1, "Belakang Kanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Respect"

    const-string v1, "Hormat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Run"

    const-string v1, "Lari"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scope"

    const-string v1, "Teropong (Scope)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Side-by-Side"

    const-string v1, "Berdampingan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sprint"

    const-string v1, "Lari Cepat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stationary"

    const-string v1, "Diam di Tempat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stay On Foot"

    const-string v1, "Tetap Jalan Kaki"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Suppressor"

    const-string v1, "Peredam Suara"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unknown"

    const-string v1, "Tidak Diketahui"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Walk"

    const-string v1, "Jalan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static initBuiltInDescriptions()V
    .locals 2

    const-string v0, "8 Modern Themes"

    const-string v1, "8 Tema Modern"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "8 Modern Themes: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark & Light."

    const-string v1, "8 Tema Modern: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Gelap & Terang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AI chauffeur driving to active map waypoint."

    const-string v1, "Sopir AI otomatis menyetir menuju waypoint peta."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjust downforce slam intensity."

    const-string v1, "Atur tingkat ceper dan gaya tekan kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjust ped sweat level (0-100)."

    const-string v1, "Atur tingkat keringat karakter (0-100)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts ocean wave height."

    const-string v1, "Mengatur ketinggian ombak laut."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts world physics gravity."

    const-string v1, "Mengatur fisika gravitasi dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Allows ground vehicles to fly through the air."

    const-string v1, "Membuat kendaraan darat bisa terbang di udara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Always keeps a parachute equipped."

    const-string v1, "Selalu melengkapi parasut secara otomatis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Applies forward speed boost when pressing horn."

    const-string v1, "Memberikan dorongan kecepatan saat klakson ditekan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-upgrade, performance mods, paints, wheels, windows & doors."

    const-string v1, "Upgrade otomatis, mod performa, cat, velg, kaca & pintu."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Automatically cleans blood, dirt and wetness."

    const-string v1, "Otomatis membersihkan darah, kotoran, dan basah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Automatically repairs vehicle whenever damaged."

    const-string v1, "Otomatis memperbaiki kendaraan setiap kali rusak."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Automatically rights vehicle when flipped upside down."

    const-string v1, "Otomatis membalikkan kendaraan saat terbalik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bank lobby interior in Vinewood."

    const-string v1, "Interior lobi bank di Vinewood."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Banner text color (forced 100% opaque)."

    const-string v1, "Warna teks judul banner (selalu 100% solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Boost acceleration, braking/reverse and traction."

    const-string v1, "Tingkatkan akselerasi, pengereman, dan cengkeraman ban."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Browse vehicles by category."

    const-string v1, "Jelajahi kendaraan berdasarkan kategori."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bullets explode on impact."

    const-string v1, "Peluru meledak saat mengenai target."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bullets ignite targets on impact."

    const-string v1, "Peluru membakar target saat terkena."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Centers header title text (default) or aligns it to the left."

    const-string v1, "Menempatkan judul header di tengah (bawaan) atau rata kiri."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Change player ped model (Story, Animals, Ambient, Custom)."

    const-string v1, "Ubah model karakter pemain (Cerita, Hewan, NPC, Kustom)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Choose speedometer unit (KM/H or MPH)."

    const-string v1, "Pilih satuan speedometer (KM/H atau MPH)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Classic D-pad mode, Accordion list mode, Tap Outside To Close, Reduce Animations & Sounds."

    const-string v1, "Mode D-pad klasik, daftar Akordeon, Ketuk Luar untuk Tutup, Kurangi Animasi & Suara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Classic overhead GTA camera view."

    const-string v1, "Sudut kamera tampak atas klasik GTA."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Closes the trainer menu when tapping the scrim outside the panel (off by default)."

    const-string v1, "Menutup menu trainer saat mengetuk area luar panel (nonaktif secara bawaan)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Configure minimalist speedometer overlay, unit and screen position."

    const-string v1, "Atur overlay speedometer minimalis, satuan, dan posisi di layar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Configure on-screen Nitrous boost, power level, flame color, control mode & indicator position."

    const-string v1, "Atur dorongan Nitrous di layar, level tenaga, warna api, mode kontrol & posisi indikator."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enable Nitrous system (shows NOS button & indicator automatically while driving)."

    const-string v1, "Aktifkan sistem Nitrous (tombol NOS & indikator muncul otomatis saat mengemudi)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select boost intensity: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), or 5 EXTREME (+150%)."

    const-string v1, "Pilih intensitas dorongan: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), atau 5 EXTREME (+150%)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Controller button to fire Nitrous while driving (supports Hold & Touch Toggle with RT gas and steering)."

    const-string v1, "Tombol gamepad untuk menyalakan Nitrous saat mengemudi (mendukung Hold & Touch Toggle bersamaan gas RT dan setir)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unlimited Nitrous tank & instant rocket boost recharge for Oppressor, Vigilante & Rocket Voltic."

    const-string v1, "Tangki Nitrous tak terbatas & isi ulang roket instan untuk Oppressor, Vigilante & Rocket Voltic."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleports to FreeCam spot or flips vehicle upright in Vehicle Fly."

    const-string v1, "Teleport ke posisi FreeCam atau membalikkan kendaraan di mode Vehicle Fly."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers Nitrous in Hold or Touch Toggle mode simultaneously with RT gas and steering."

    const-string v1, "Mengaktifkan Nitrous mode Hold atau Touch Toggle bersamaan dengan gas RT dan setir."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard & Color Studio panels; LB/RB switches tabs."

    const-string v1, "Navigasi panel Pintu, Mobil/Senjata Add-On, Bodyguard & Studio Warna; LB/RB ganti tab."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad Down places entity on ground; D-Pad Up deletes selected entity."

    const-string v1, "D-Pad Bawah letakkan objek ke tanah; D-Pad Atas hapus objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts Spooner movement and rotation speed."

    const-string v1, "Mengatur kecepatan gerak dan rotasi Spooner."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Changes both exhaust flame particle color and Nitro indicator bar color live."

    const-string v1, "Mengubah warna partikel api knalpot dan bilah indikator Nitro secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hold Toggle: active while held; Touch Toggle: tap once ON, tap again OFF."

    const-string v1, "Hold Toggle: aktif selama ditahan; Touch Toggle: sentuh sekali aktif, sentuh lagi mati."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select screen corner for the Nitro indicator capsule (safe-area aware)."

    const-string v1, "Pilih sudut layar untuk kapsul indikator Nitro (mengikuti safe area)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Show minimalist floating speedometer overlay while inside a vehicle."

    const-string v1, "Tampilkan overlay speedometer minimalis saat berada di dalam kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select screen corner for the Speedometer overlay (stacks cleanly with Nitro indicator)."

    const-string v1, "Pilih sudut layar untuk overlay Speedometer (tersusun rapi bersama indikator Nitro)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Customize the color of the Speedometer digits live."

    const-string v1, "Sesuaikan warna angka Speedometer secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Customize the color of the Speedometer unit label (KM/H or MPH) live."

    const-string v1, "Sesuaikan warna teks satuan Speedometer (KM/H atau MPH) secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Configure persistent default Object Spooner behavior (Class A)."

    const-string v1, "Atur perilaku bawaan Object Spooner (Kelas A)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Configure persistent default options for spawned vehicles (Class A)."

    const-string v1, "Atur opsi bawaan untuk kendaraan yang di-spawn (Kelas A)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously cycles primary and secondary paint hues."

    const-string v1, "Mengubah warna cat utama & sekunder terus-menerus seperti pelangi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Corner radius (14dp minimalist default; 0..16dp), row highlight style & flat/gradient mode."

    const-string v1, "Radius sudut (bawaan 14dp), gaya sorotan baris & mode datar/gradasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Covers roads and landscape in snow."

    const-string v1, "Menyelimuti jalan dan daratan dengan salju."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Customize every surface & text color with RGB(A) sliders, Hex input & WCAG AA contrast guard."

    const-string v1, "Sesuaikan semua warna permukaan & teks dengan slider RGB(A), kode Hex & penjaga kontras WCAG AA."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Customize floating D4T opener size, shape, colors, opacity, border, edge snap & idle fade."

    const-string v1, "Atur ukuran, bentuk, warna, transparansi, bingkai, tempel tepi & redup tombol mengambang D4T."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Customize ped clothing, accessories, decals and outfits."

    const-string v1, "Sesuaikan pakaian, aksesoris, dan setelan karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deletes the current vehicle from the world."

    const-string v1, "Menghapus kendaraan saat ini dari dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deletes the entity hit by your weapon."

    const-string v1, "Menghapus objek yang terkena tembakan senjata Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deliver your remembered personal vehicle right in front of you."

    const-string v1, "Antarkan kendaraan pribadi tersimpan tepat di depan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Desert airstrip in Blaine County."

    const-string v1, "Landasan gurun di Blaine County."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dims D4T button after 4s idle (single delayed callback, cancelled on detach)."

    const-string v1, "Meredupkan tombol D4T setelah 4 detik diam."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables all active vehicle weapons."

    const-string v1, "Menonaktifkan semua senjata kendaraan yang aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables all city streetlights and building lighting."

    const-string v1, "Mematikan seluruh lampu jalan dan bangunan kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables gravity for the current vehicle."

    const-string v1, "Menonaktifkan gravitasi untuk kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables open/close fade/scale transitions for instant response."

    const-string v1, "Menonaktifkan animasi transisi buka/tutup agar respons instan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Displays player world coordinates and heading."

    const-string v1, "Menampilkan koordinat dunia dan arah hadap pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Downtown FIB tower helipad."

    const-string v1, "Helipad puncak gedung FIB pusat kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drive across oceans and lakes on water surface."

    const-string v1, "Berkendara melintasi laut dan danau di permukaan air."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "El Burro Heights safehouse."

    const-string v1, "Rumah aman di El Burro Heights."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enable all 4 underglow neon bars."

    const-string v1, "Aktifkan keempat lampu neon kolong kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables bouncy lowrider suspension."

    const-string v1, "Mengaktifkan suspensi hidrolik memantul ala lowrider."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables super-height jumping every frame."

    const-string v1, "Mengaktifkan lompatan super tinggi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Engine power multiplier (0-200)."

    const-string v1, "Pengali tenaga mesin kendaraan (0-200)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter Fort Zancudo & Bolingbroke without instant stars."

    const-string v1, "Masuki Fort Zancudo & Penjara Bolingbroke tanpa langsung dikejar polisi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter exact X, Y, Z coordinates to teleport."

    const-string v1, "Masukkan koordinat X, Y, Z persis untuk teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter ped model name (e.g. player_zero, a_c_chop)."

    const-string v1, "Masukkan nama model karakter (mis. player_zero, a_c_chop)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Export or import theme JSON files via Android system file picker (no extra permissions)."

    const-string v1, "Ekspor atau impor file tema JSON lewat pemilih file Android."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Extra traction, boost and braking responsiveness."

    const-string v1, "Tambahan cengkeraman ban, akselerasi, dan pengereman responsif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fill color of the D4T toggle."

    const-string v1, "Warna isi tombol mengambang D4T."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fire RPG rockets from vehicle using Horn/Aim."

    const-string v1, "Tembakkan roket RPG dari kendaraan dengan Klakson/Bidik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fire rockets, bullets or flares from your current vehicle."

    const-string v1, "Tembakkan roket, peluru, atau suar dari kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fires projectiles rapidly without cooldown."

    const-string v1, "Menembak cepat terus-menerus tanpa jeda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fly camera and character freely through terrain and walls."

    const-string v1, "Terbangkan kamera dan karakter bebas menembus dinding."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Footer gradient base color."

    const-string v1, "Warna dasar bilah footer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Free-camera raycast entity placer and manipulator."

    const-string v1, "Penempat dan pengatur objek dengan kamera bebas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freezes current vehicle in place."

    const-string v1, "Membekukan kendaraan saat ini di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freezes in-game time of day."

    const-string v1, "Membekukan waktu di dalam game."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Game time scale (0.0 slow-mo to 1.0 normal)."

    const-string v1, "Skala kecepatan waktu game (0.0 slow-mo hingga 1.0 normal)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Give/remove weapons, infinite ammo, explosive rounds & special guns."

    const-string v1, "Berikan/hapus senjata, peluru tak terbatas, peluru peledak & senjata khusus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Glossy OFF badge fill color."

    const-string v1, "Warna lencana status NONAKTIF."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Glossy ON badge fill color."

    const-string v1, "Warna lencana status AKTIF."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gradually regenerates health while taking cover."

    const-string v1, "Memulihkan darah perlahan saat berlindung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grants every single-player weapon with full ammo."

    const-string v1, "Memberikan semua senjata Mode Cerita dengan peluru penuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HUD FPS/RAM overlay (Class A), FreeCam, blackout, traffic density & camera tools."

    const-string v1, "Overlay FPS/RAM (Kelas A), FreeCam, pemadaman, kepadatan lalu lintas & alat kamera."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Health, invincibility, wanted level, movement, wardrobe, models & animations."

    const-string v1, "Darah, kebal, level bintang, gerakan, pakaian, model karakter & animasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Helipad atop Maze Bank Tower."

    const-string v1, "Helipad di puncak Menara Maze Bank."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hides GTA V native HUD and radar."

    const-string v1, "Menyembunyikan HUD dan radar bawaan GTA V."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hilltop overlooking Los Santos."

    const-string v1, "Puncak bukit dengan pemandangan Los Santos."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Holds current forward speed automatically."

    const-string v1, "Mempertahankan kecepatan kendaraan saat ini secara otomatis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Iconic beachfront pier."

    const-string v1, "Dermaga pantai ikonik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ignites the current vehicle."

    const-string v1, "Membakar kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immediately clears current animation tasks."

    const-string v1, "Langsung menghentikan animasi yang sedang berjalan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immediately shuts off the current vehicle engine."

    const-string v1, "Langsung mematikan mesin kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Increase downforce and lower suspension stance."

    const-string v1, "Meningkatkan gaya tekan dan menceperkan suspensi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Installs highest performance upgrades on current vehicle."

    const-string v1, "Memasang upgrade performa tertinggi pada kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Interior club in Strawberry."

    const-string v1, "Interior klub di Strawberry."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Keep spawned vehicle locked as mission entity (OFF allows saving in garages)."

    const-string v1, "Kunci kendaraan spawn sebagai objek misi (NONAKTIF agar bisa disimpan di garasi)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Keeps Michael/Franklin/Trevor special bar full."

    const-string v1, "Menjaga bar kemampuan khusus Michael/Franklin/Trevor selalu penuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Keeps current vehicle indestructible with bulletproof tyres."

    const-string v1, "Menjaga kendaraan tak bisa hancur dengan ban anti peluru."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Keeps tyres planted firmly to terrain."

    const-string v1, "Menjaga ban menempel kuat pada permukaan jalan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Landscape side (Left/Right, <=40% width), portrait mode (Bottom Sheet/Full Panel) & margins."

    const-string v1, "Sisi lanskap (Kiri/Kanan), mode potret (Panel Bawah/Penuh) & margin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launch fireworks from vehicle using Horn/Aim."

    const-string v1, "Luncurkan kembang api dari kendaraan dengan Klakson/Bidik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launch vehicle upward on trigger."

    const-string v1, "Melompatkan kendaraan ke udara saat dipicu."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Leaves engine and headlights running when exiting."

    const-string v1, "Membiarkan mesin dan lampu tetap menyala saat keluar kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Live Android FPS/RAM overlay meter (Class A) & GTA HUD controls."

    const-string v1, "Meteran FPS/RAM Android langsung (Kelas A) & kontrol HUD GTA."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Locks vehicle doors from outside entry."

    const-string v1, "Mengunci pintu kendaraan agar tidak bisa dibuka dari luar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Locks wanted stars at their current level."

    const-string v1, "Mengunci jumlah bintang polisi pada level saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Look through binoculars."

    const-string v1, "Melihat melalui teropong."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Main Burton vehicle mod shop."

    const-string v1, "Bengkel modifikasi utama di Burton."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Main option list background color."

    const-string v1, "Warna latar belakang daftar menu utama."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Makes current vehicle locally invisible."

    const-string v1, "Membuat kendaraan saat ini tak terlihat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Makes the player character locally invisible."

    const-string v1, "Membuat karakter pemain tak terlihat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Makes vehicle heavy to plow through traffic."

    const-string v1, "Membuat bobot kendaraan sangat berat untuk menerobos lalu lintas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Matches GTA V clock to real Android local time."

    const-string v1, "Menyelaraskan jam GTA V dengan waktu perangkat Android."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Melee hits trigger explosions."

    const-string v1, "Pukulan jarak dekat memicu ledakan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mountain compound on Mt. Chiliad."

    const-string v1, "Markas pegunungan di Gunung Chiliad."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Move, rotate, freeze, attach, or delete spawned entities."

    const-string v1, "Geser, putar, bekukan, tempelkan, atau hapus objek yang dibuat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Multiplayer session player list (disabled: single-player offline only)."

    const-string v1, "Daftar pemain multiplayer (nonaktif: khusus Mode Cerita offline)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Northern coastal town."

    const-string v1, "Kota pesisir utara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Observatory courtyard above city."

    const-string v1, "Halaman observatorium di atas kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Off by default for clean flat surfaces; enable for classic gradient bars."

    const-string v1, "Nonaktif secara bawaan untuk tampilan datar bersih; aktifkan untuk gradasi klasik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Off by default so the D4T button floats freely anywhere; enable to snap to any screen edge."

    const-string v1, "Nonaktif secara bawaan agar tombol D4T bebas digeser; aktifkan untuk menempel di tepi layar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Override world weather immediately."

    const-string v1, "Mengubah cuaca dunia secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PC Win32 mouse coordinate helper not applicable to Android touchscreen."

    const-string v1, "Alat koordinat mouse PC tidak berlaku untuk layar sentuh Android."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Perform push-ups in place."

    const-string v1, "Melakukan push-up di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Perform sit-ups in place."

    const-string v1, "Melakukan sit-up di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Perform yoga pose in place."

    const-string v1, "Melakukan pose yoga di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: apply max LSC performance upgrades on spawn."

    const-string v1, "Pengaturan tersimpan: pasang upgrade LSC maksimal saat spawn."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: delete previous vehicle before spawning."

    const-string v1, "Pengaturan tersimpan: hapus kendaraan sebelumnya saat spawn baru."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: enable physics on newly spawned objects."

    const-string v1, "Pengaturan tersimpan: aktifkan fisika pada objek yang baru dibuat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: lock entity position during placement."

    const-string v1, "Pengaturan tersimpan: kunci posisi objek saat penempatan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: make newly spawned entities indestructible."

    const-string v1, "Pengaturan tersimpan: buat objek yang baru dibuat kebal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: place player directly into driver seat."

    const-string v1, "Pengaturan tersimpan: tempatkan pemain langsung di kursi pengemudi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: prevent spawned NPCs from fleeing."

    const-string v1, "Pengaturan tersimpan: cegah NPC yang di-spawn kabur."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Persisted preference: spawn vehicles with invincibility enabled."

    const-string v1, "Pengaturan tersimpan: spawn kendaraan dalam kondisi kebal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play acoustic guitar scenario."

    const-string v1, "Memainkan skenario gitar akustik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play dancing / party scenario."

    const-string v1, "Memainkan skenario joget / pesta."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play or stop ped animations and scenarios."

    const-string v1, "Jalankan atau hentikan animasi dan skenario karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player stealth noise multiplier."

    const-string v1, "Pengali suara langkah pemain (mode senyap)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player weapon damage multiplier."

    const-string v1, "Pengali kerusakan senjata pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays subtle tactile audio click feedback on navigation and selection."

    const-string v1, "Memutar suara klik halus saat navigasi dan memilih menu."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Police, hostile NPCs and pedestrians ignore the player."

    const-string v1, "Polisi, musuh NPC, dan warga mengabaikan pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents all health damage and death (God Mode)."

    const-string v1, "Mencegah segala kerusakan darah dan kematian (God Mode)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents ejection through windshields or off motorcycles."

    const-string v1, "Mencegah terpental dari kaca depan mobil atau terjatuh dari motor."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents gaining any wanted stars."

    const-string v1, "Mencegah mendapatkan bintang polisi sama sekali."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents occupants from exiting the vehicle."

    const-string v1, "Mencegah penumpang keluar dari kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents player ped from falling into ragdoll physics."

    const-string v1, "Mencegah karakter terjatuh ke mode ragdoll."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Primary header gradient color."

    const-string v1, "Warna utama gradasi header."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pushes or destroys nearby entities around the player."

    const-string v1, "Mendorong atau menghancurkan objek di sekitar pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Randomizes all wearable clothing components."

    const-string v1, "Mengacak semua komponen pakaian yang dipakai."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Randomizes current ped appearance."

    const-string v1, "Mengacak penampilan karakter saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rapid-fire minigun bullets from vehicle using Horn/Aim."

    const-string v1, "Tembakan minigun cepat dari kendaraan dengan Klakson/Bidik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Real-time Android system clock overlay (Digital / Analogue) \u2014 Class A."

    const-string v1, "Overlay jam sistem Android langsung (Digital / Analog) \u2014 Kelas A."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reduces ambient pedestrian density to minimum."

    const-string v1, "Mengurangi jumlah pejalan kaki ke tingkat minimal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reduces ambient road traffic density."

    const-string v1, "Mengurangi kepadatan lalu lintas di jalan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reduces tyre traction for easy drifting."

    const-string v1, "Mengurangi cengkeraman ban agar mudah drift."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refills ammunition for all owned weapons."

    const-string v1, "Mengisi penuh peluru semua senjata yang dimiliki."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Remember a personal vehicle and teleport to/from it."

    const-string v1, "Simpan kendaraan pribadi dan teleport ke atau panggil kendaraan tersebut."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Removes nearby ambient vehicles, peds and objects."

    const-string v1, "Menghapus kendaraan, NPC, dan objek di sekitar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repair vehicle body/engine and wash off dirt."

    const-string v1, "Memperbaiki bodi/mesin kendaraan dan mencuci kotoran."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Research facility courtyard."

    const-string v1, "Halaman fasilitas penelitian."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Resets ped clothing to default."

    const-string v1, "Mengembalikan pakaian karakter ke bawaan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restore health, armour, stamina and clean ped decals."

    const-string v1, "Pulihkan darah, armor, stamina, dan bersihkan tubuh karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores dynamic natural weather progression."

    const-string v1, "Mengembalikan perubahan cuaca alami."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reveals real native Class B game features that could not be verified in live 3D emulator gameplay. Marked UNVERIFIED; fail-closed."

    const-string v1, "Menampilkan fitur native Kelas B yang belum terverifikasi. Ditandai BELUM TERUJI."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reveals unsupported or locked options greyed out with a lock icon and 1-line reason."

    const-string v1, "Menampilkan opsi yang terkunci dengan ikon gembok dan alasannya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Run and swim speed multiplier."

    const-string v1, "Pengali kecepatan lari dan berenang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouse in Rockford Hills."

    const-string v1, "Rumah aman di Rockford Hills."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouse in Sandy Shores."

    const-string v1, "Rumah aman di Sandy Shores."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouse in Vinewood Hills."

    const-string v1, "Rumah aman di Vinewood Hills."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouse on Forum Drive."

    const-string v1, "Rumah aman di Forum Drive."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouses, Mt. Chiliad, Airport, Military Base & Interiors."

    const-string v1, "Rumah aman, Gn. Chiliad, Bandara, Pangkalan Militer & Interior."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save current vehicle handle as personal vehicle."

    const-string v1, "Simpan kendaraan saat ini sebagai kendaraan pribadi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save or load Spooner XML/JSON map placements."

    const-string v1, "Simpan atau muat penempatan peta Spooner XML/JSON."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Saved add-on vehicles."

    const-string v1, "Kendaraan add-on yang tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Search across all menu options by title or keyword and jump straight to the feature."

    const-string v1, "Cari seluruh fitur berdasarkan judul atau kata kunci dan langsung buka fiturnya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Secondary header gradient color."

    const-string v1, "Warna kedua gradasi header."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select engine tune level."

    const-string v1, "Pilih tingkat tuning mesin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select screen corner for the FPS & RAM bar (Top Right, Top Left, Bottom Left, Bottom Right)."

    const-string v1, "Pilih sudut layar untuk bar FPS & RAM (Kanan Atas, Kiri Atas, Kiri Bawah, Kanan Bawah)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select speedometer overlay style."

    const-string v1, "Pilih gaya tampilan overlay speedometer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select vehicle armour level."

    const-string v1, "Pilih tingkat armor kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected row left gradient color."

    const-string v1, "Warna gradasi kiri baris terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected row right gradient color."

    const-string v1, "Warna gradasi kanan baris terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set active police wanted star level (0-5)."

    const-string v1, "Atur level bintang polisi aktif (0-5)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set in-game hour (0-23)."

    const-string v1, "Atur jam di dalam game (0-23)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set in-game minute (0-59)."

    const-string v1, "Atur menit di dalam game (0-59)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set in-game time preset (Morning 06:00, Noon 12:00, Afternoon 15:00, Night 20:00)."

    const-string v1, "Atur preset waktu game (Pagi 06:00, Siang 12:00, Sore 15:00, Malam 20:00)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set local vehicle alpha transparency (0-255)."

    const-string v1, "Atur tingkat transparansi kendaraan (0-255)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets player ped visually on fire."

    const-string v1, "Menyalakan efek api pada karakter pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoot continuously without ever reloading."

    const-string v1, "Menembak terus-menerus tanpa perlu isi ulang magazin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoot flares from vehicle using Horn/Aim."

    const-string v1, "Menembakkan suar dari kendaraan dengan Klakson/Bidik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shows a compact draggable D-pad (Up/Down/Left/Right/OK/Back) for classic cursor navigation."

    const-string v1, "Menampilkan D-pad ringkas yang bisa digeser untuk navigasi kursor klasik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shows real-time own-process FPS & memory PSS overlay pill (stopped with 0 overhead when OFF)."

    const-string v1, "Menampilkan overlay FPS & memori RAM langsung (0 beban saat nonaktif)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shows a lightweight live system clock pill (1 Hz update only while enabled; 0 work when Off)."

    const-string v1, "Menampilkan overlay jam sistem ringan (0 beban saat nonaktif)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Significantly increases running sprint speed."

    const-string v1, "Meningkatkan kecepatan lari sprint secara drastis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slows time while free-aiming a weapon."

    const-string v1, "Memperlambat waktu saat membidik senjata."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn and manage loyal bodyguards that follow and protect you."

    const-string v1, "Panggil dan kelola pengawal setia yang mengikuti serta melindungi Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn props, peds, or vehicles into the Spooner database."

    const-string v1, "Munculkan objek, NPC, atau kendaraan ke database Spooner."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn vehicles by class or configure Spawn Settings (Class A)."

    const-string v1, "Spawn kendaraan berdasarkan kelas atau atur Pengaturan Spawn (Kelas A)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn, move, attach and manage props/peds/vehicles plus Spooner settings."

    const-string v1, "Munculkan, geser, tempelkan, dan kelola objek/NPC/kendaraan plus pengaturan Spooner."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns a random single-player vehicle."

    const-string v1, "Memunculkan kendaraan Mode Cerita secara acak."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stand and smoke in place."

    const-string v1, "Berdiri dan merokok di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stand in security guard posture."

    const-string v1, "Berdiri dengan sikap penjaga keamanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Start AI chauffeur to map waypoint."

    const-string v1, "Mulai sopir AI menuju waypoint peta."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "State prison yard."

    const-string v1, "Halaman penjara negara bagian."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stroke border color of the D4T toggle."

    const-string v1, "Warna garis tepi tombol D4T."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Submenu \'>\' arrow and active accent color."

    const-string v1, "Warna panah submenu \'>\' dan aksen aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Subtle tactile vibration feedback on taps, switches, and steppers."

    const-string v1, "Getaran halus saat mengetuk menu, tombol, dan pengatur nilai."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Alien costume."

    const-string v1, "Ubah model pemain ke kostum Alien."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Chimpanzee."

    const-string v1, "Ubah model pemain ke Simpanse."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Chop."

    const-string v1, "Ubah model pemain ke anjing Chop."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Fort Zancudo Marine."

    const-string v1, "Ubah model pemain ke Marinir Fort Zancudo."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Franklin Clinton."

    const-string v1, "Ubah model pemain ke Franklin Clinton."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to LSPD officer."

    const-string v1, "Ubah model pemain ke petugas LSPD."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Michael De Santa."

    const-string v1, "Ubah model pemain ke Michael De Santa."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Mountain Lion."

    const-string v1, "Ubah model pemain ke Singa Gunung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to NOOSE SWAT."

    const-string v1, "Ubah model pemain ke pasukan NOOSE SWAT."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch player model to Trevor Philips."

    const-string v1, "Ubah model pemain ke Trevor Philips."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "System clock overlay (Class A) plus in-game time, pause & world speed."

    const-string v1, "Overlay jam sistem (Kelas A) plus waktu game, jeda & kecepatan dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Target X world coordinate."

    const-string v1, "Target koordinat X dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Target Y world coordinate."

    const-string v1, "Target koordinat Y dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Target Z world elevation."

    const-string v1, "Target ketinggian Z dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport 5 meters straight ahead."

    const-string v1, "Teleport 5 meter lurus ke depan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport player (and current vehicle) to map waypoint."

    const-string v1, "Teleport pemain (beserta kendaraan) ke waypoint peta."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport to active mission objective marker."

    const-string v1, "Teleport ke penanda tujuan misi aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Text color of \'D4T\' (forced opaque)."

    const-string v1, "Warna teks \'D4T\' (selalu solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Text color on the selected row (forced 100% opaque)."

    const-string v1, "Warna teks baris terpilih (selalu 100% solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Themes, colors, transparency, UI scale, D4T toggle, navigation, search & About."

    const-string v1, "Tema, warna, transparansi, skala UI, tombol D4T, navigasi, pencarian & Tentang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Throw snowballs from vehicle using Horn/Aim."

    const-string v1, "Lempar bola salju dari kendaraan dengan Klakson/Bidik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles player ped physical world collision."

    const-string v1, "Mengaktifkan atau menonaktifkan tabrakan fisik karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tows nearby vehicles behind current vehicle."

    const-string v1, "Menderek kendaraan terdekat di belakang kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Underglow neon lighting, intensity and RGB colors."

    const-string v1, "Lampu neon kolong, intensitas, dan warna RGB."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unlimited rocket boost for Rocket Voltic / Oppressor."

    const-string v1, "Boost roket tak terbatas untuk Rocket Voltic / Oppressor."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unselected row text color (forced 100% opaque)."

    const-string v1, "Warna teks baris tidak terpilih (selalu 100% solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle damage resistance multiplier."

    const-string v1, "Pengali ketahanan kerusakan kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle opacity (0 invisible - 255 solid)."

    const-string v1, "Transparansi kendaraan (0 tak terlihat - 255 solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle spawner, customs, repair, invincibility, handling & spawn settings."

    const-string v1, "Spawner kendaraan, modifikasi, perbaikan, kebal, handling & pengaturan spawn."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Version, target game fingerprint & online-guard status."

    const-string v1, "Versi, sidik jari game target & status pelindung online."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Walk normally on the seabed with infinite oxygen."

    const-string v1, "Berjalan normal di dasar laut dengan oksigen tak terbatas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warp directly into your remembered personal vehicle."

    const-string v1, "Langsung masuk ke kendaraan pribadi tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warp to entered X/Y/Z coordinates."

    const-string v1, "Teleport ke koordinat X/Y/Z yang dimasukkan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warp to waypoint, mission objective, landmarks, or custom XYZ coordinates."

    const-string v1, "Teleport ke waypoint, tujuan misi, lokasi populer, atau koordinat XYZ kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warps player into the driver seat of the nearest vehicle."

    const-string v1, "Masuk langsung ke kursi pengemudi kendaraan terdekat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warps player to where bullets impact."

    const-string v1, "Teleport pemain ke titik jatuhnya peluru."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weather presets, snow, wind speed, waves, rain puddles & world gravity."

    const-string v1, "Preset cuaca, salju, angin, ombak, genangan hujan & gravitasi dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wet ground puddle intensity."

    const-string v1, "Intensitas genangan air di permukaan tanah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World wind speed intensity."

    const-string v1, "Intensitas kecepatan angin dunia."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "14dp minimalist rounded default (0dp for sharp classic corners; up to 16dp)."

    const-string v1, "Radius sudut bawaan 14dp (0dp untuk sudut tajam; hingga 16dp)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjust menu panel transparency (safe minimum 55%; text always stays 100% opaque)."

    const-string v1, "Atur transparansi panel menu (minimal aman 55%; teks selalu 100% solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Anchor menu column to the Left (default) or Right edge in landscape."

    const-string v1, "Tempelkan panel menu di sisi Kiri (bawaan) atau Kanan saat lanskap."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Automatically adjusts any low-contrast text or accent colors to meet WCAG AA (4.5:1 / 3:1)."

    const-string v1, "Otomatis menyesuaikan warna teks/aksen kontras rendah agar memenuhi standar WCAG AA."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Background opacity of the floating D4T button (label remains opaque)."

    const-string v1, "Transparansi latar tombol mengambang D4T (teks tetap solid)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Choose Flat (minimalist default), Outlined, or Filled (classic)."

    const-string v1, "Pilih Datar (bawaan minimalis), Garis Tepi, atau Penuh (klasik)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Diameter/height of the floating D4T button (default 48dp)."

    const-string v1, "Diameter/tinggi tombol mengambang D4T (bawaan 48dp)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Display menu as a thumb-friendly Bottom Sheet or Full-Width Panel in portrait."

    const-string v1, "Tampilkan menu sebagai Panel Bawah atau Panel Penuh pada mode potret."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drill-Down (classic submenus) or expandable Accordion list."

    const-string v1, "Submenu (klasik) atau daftar Akordeon yang dapat dibuka-tutup."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Horizontal inset offset from safe edge (dp). Tap value to type exact number."

    const-string v1, "Jarak geser horizontal dari tepi aman (dp). Ketuk nilai untuk mengetik angka."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loads and validates a JSON theme file via the Android system file picker."

    const-string v1, "Memuat dan memvalidasi file tema JSON melalui pemilih file Android."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Outline stroke width around the D4T button (0-4dp)."

    const-string v1, "Ketebalan garis tepi tombol D4T (0-4dp)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset all colors, button styles, and D4 badge appearance to Midnight Cyan default?"

    const-string v1, "Reset semua warna, gaya tombol, dan tampilan lencana D4 ke bawaan Midnight Cyan?"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset all trainer settings, HUD toggles, and theme to factory defaults?"

    const-string v1, "Reset semua pengaturan trainer, toggle HUD, dan tema ke pengaturan awal?"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Resets all trainer toggles, layout preferences, and theme settings to defaults."

    const-string v1, "Mengembalikan semua toggle trainer, tata letak, dan tema ke bawaan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores Midnight Cyan default theme, 18dp corners, 100% scale and default D4 badge."

    const-string v1, "Mengembalikan tema bawaan Midnight Cyan, sudut 18dp, skala 100%, dan lencana D4 bawaan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Saves the current theme as a portable JSON file via the Android system file picker."

    const-string v1, "Menyimpan tema saat ini sebagai file JSON melalui pemilih file Android."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shape of the floating D4T button."

    const-string v1, "Bentuk tombol mengambang D4T."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Uniformly scales menu width, row height (~56dp at 100%) and text size (16sp at 100%)."

    const-string v1, "Mengubah skala lebar menu, tinggi baris, dan ukuran teks secara seragam."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vertical inset offset from safe edge (dp). Tap value to type exact number."

    const-string v1, "Jarak geser vertikal dari tepi aman (dp). Ketuk nilai untuk mengetik angka."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 TRAINER V2.6 (Android Touchscreen & Gamepad Trainer)"

    const-string v1, "D4 TRAINER V2.6 (Trainer Layar Sentuh & Gamepad Android)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Class A active; Class B requires verified arm64 native bridge on offline Story mode."

    const-string v1, "Kelas A aktif; Kelas B memerlukan bridge native arm64 terverifikasi pada Mode Cerita offline."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 TRAINER performs zero network calls, zero analytics, and zero data collection."

    const-string v1, "D4 TRAINER tidak melakukan koneksi jaringan, analitik, atau pengumpulan data apa pun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Live offline/online detection status from :game process."

    const-string v1, "Status deteksi offline/online langsung dari proses game."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Verified package, versionCode, build-stamp, and libgtav.so fingerprint."

    const-string v1, "Paket, versionCode, build-stamp, dan sidik jari libgtav.so terverifikasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static initBuiltInItems()V
    .locals 4

    const-string v0, "AUTO UPGRADE"

    const-string v1, "UPGRADE OTOMATIS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Acceleration"

    const-string v1, "Akselerasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accent & Submenu Arrow"

    const-string v1, "Aksen & Panah Submenu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Active Capabilities"

    const-string v1, "Kapabilitas Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Alien"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Alpha Level"

    const-string v1, "Tingkat Transparansi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Altruist Camp"

    const-string v1, "Kamp Altruist"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Apply Teleport"

    const-string v1, "Terapkan Teleport"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Armour"

    const-string v1, "Armor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Army Marine"

    const-string v1, "Marinir Militer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Clean"

    const-string v1, "Bersihkan Otomatis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Flip"

    const-string v1, "Balik Otomatis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Fix WCAG AA Contrast"

    const-string v1, "Perbaiki Kontras WCAG AA Otomatis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Repair"

    const-string v1, "Perbaiki Otomatis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Sit In Vehicle"

    const-string v1, "Otomatis Duduk di Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Background Opacity"

    const-string v1, "Transparansi Latar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Binoculars"

    const-string v1, "Teropong"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bolingbroke Penitentiary"

    const-string v1, "Penjara Bolingbroke"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Border Color"

    const-string v1, "Warna Bingkai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Border Thickness"

    const-string v1, "Ketebalan Bingkai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bring Personal Vehicle Here"

    const-string v1, "Panggil Kendaraan Pribadi ke Sini"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bullet Time"

    const-string v1, "Gerak Lambat (Bullet Time)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burn Mode"

    const-string v1, "Mode Terbakar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Button Fill Color"

    const-string v1, "Warna Isi Tombol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Button Opacity"

    const-string v1, "Transparansi Tombol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Button Shape"

    const-string v1, "Bentuk Tombol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Button Size"

    const-string v1, "Ukuran Tombol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Centre Header Title"

    const-string v1, "Judul Header di Tengah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Child Locks"

    const-string v1, "Kunci Pintu Dalam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Chimp"

    const-string v1, "Simpanse"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Chop (Dog)"

    const-string v1, "Chop (Anjing)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Classic Navigation Pad"

    const-string v1, "Tombol Navigasi Klasik (D-Pad)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear Area"

    const-string v1, "Bersihkan Area"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clock Display"

    const-string v1, "Tampilan Jam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Collision"

    const-string v1, "Tabrakan Fisik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Corner Radius"

    const-string v1, "Kelengkungan Sudut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cruise Control"

    const-string v1, "Cruise Control (Kecepatan Tetap)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Damage & Defense"

    const-string v1, "Ketahanan & Pertahanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dance / Party"

    const-string v1, "Joget / Pesta"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Decreased Ped Population"

    const-string v1, "Kurangi Populasi Pejalan Kaki"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Decreased Vehicle Population"

    const-string v1, "Kurangi Kepadatan Lalu Lintas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Default Components"

    const-string v1, "Pakaian Bawaan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Del Perro Pier"

    const-string v1, "Dermaga Del Perro"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete Old Vehicle"

    const-string v1, "Hapus Kendaraan Lama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete Vehicle"

    const-string v1, "Hapus Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Display FPS & RAM (Android)"

    const-string v1, "Tampilkan FPS & RAM (Android)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Display XYZH Coords"

    const-string v1, "Tampilkan Koordinat XYZH"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Door Locks"

    const-string v1, "Kunci Pintu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Downforce Multiplier"

    const-string v1, "Pengali Gaya Tekan (Downforce)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drive On Water"

    const-string v1, "Berkendara di Atas Air"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Engine"

    const-string v1, "Mesin"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Entity Removal Gun"

    const-string v1, "Senjata Penghapus Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Experimental features (not verified on a device)"

    const-string v1, "Fitur eksperimental (belum terverifikasi)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Explosive Ammo"

    const-string v1, "Peluru Peledak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Explosive Melee"

    const-string v1, "Pukulan Peledak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Export Theme JSON"

    const-string v1, "Ekspor Tema JSON"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FIB Building Roof"

    const-string v1, "Atap Gedung FIB"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FPS/RAM Position"

    const-string v1, "Posisi FPS/RAM"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fix & Wash"

    const-string v1, "Perbaiki & Cuci"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flaming Bullets"

    const-string v1, "Peluru Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fly Mode"

    const-string v1, "Mode Terbang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Footer Bar"

    const-string v1, "Bilah Bawah (Footer)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Forcefield"

    const-string v1, "Medan Gaya (Forcefield)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fort Zancudo"

    const-string v1, "Pangkalan Militer Fort Zancudo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Forward"

    const-string v1, "Maju ke Depan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin (Story)"

    const-string v1, "Franklin (Cerita)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin\'s House (Hills)"

    const-string v1, "Rumah Franklin (Vinewood Hills)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin\'s House (Strawberry)"

    const-string v1, "Rumah Bibi Franklin (Strawberry)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FreeCam (No-Clip)"

    const-string v1, "FreeCam (Tembus Dinding)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze Entity When Moving"

    const-string v1, "Bekukan Objek Saat Dipindah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze Vehicle"

    const-string v1, "Bekukan Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze Wanted Level"

    const-string v1, "Bekukan Level Bintang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Galileo Observatory"

    const-string v1, "Observatorium Galileo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Give All Weapons"

    const-string v1, "Berikan Semua Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Give Max Ammo"

    const-string v1, "Isi Peluru Maksimal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Global Search [Android]"

    const-string v1, "Pencarian Global [Android]"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Glue to Ground"

    const-string v1, "Tempel ke Tanah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Go To Waypoint"

    const-string v1, "Teleport ke Waypoint"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gradients"

    const-string v1, "Efek Gradasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gravity Level"

    const-string v1, "Tingkat Gravitasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Guard Stand"

    const-string v1, "Sikap Penjaga"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Haptic Feedback"

    const-string v1, "Getaran Sentuh (Haptik)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Header Banner (End)"

    const-string v1, "Banner Header (Akhir)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Header Banner (Start)"

    const-string v1, "Banner Header (Awal)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Header Title Text"

    const-string v1, "Teks Judul Header"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hide Game HUD"

    const-string v1, "Sembunyikan HUD Game"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Horizontal Margin"

    const-string v1, "Margin Horizontal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hour"

    const-string v1, "Jam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Humane Labs"

    const-string v1, "Laboratorium Humane"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hydraulics"

    const-string v1, "Hidrolik (Suspensi Lompat)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Idle Fade (Single Shot)"

    const-string v1, "Redup Otomatis Saat Diam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ignored By Everyone"

    const-string v1, "Diabaikan Semua Orang & Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Import Theme JSON"

    const-string v1, "Impor Tema JSON"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Increased Mass"

    const-string v1, "Tambah Bobot Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Ammo In Clip"

    const-string v1, "Peluru Magazin Tak Terbatas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Native Boost"

    const-string v1, "Boost Roket Bawaan Tak Terbatas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Parachutes"

    const-string v1, "Parasut Tak Terbatas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Input Model"

    const-string v1, "Masukkan Kode Model"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invincibility"

    const-string v1, "Kebal (God Mode)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invincibility (Looped)"

    const-string v1, "Kebal Permanen (Loop)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invisibility"

    const-string v1, "Tak Terlihat (Transparan)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Keep Engine & Lights On"

    const-string v1, "Biarkan Mesin & Lampu Menyala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Kill Engine"

    const-string v1, "Matikan Mesin"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Label Color (D4T)"

    const-string v1, "Warna Teks (D4T)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Landscape Side"

    const-string v1, "Sisi Layar Lanskap"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lester\'s House"

    const-string v1, "Rumah Lester"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos International Airport"

    const-string v1, "Bandara Internasional Los Santos"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage Entity Database"

    const-string v1, "Kelola Database Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage Saved Files"

    const-string v1, "Kelola File Tersimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Maze Bank Tower Roof"

    const-string v1, "Atap Menara Maze Bank"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Sounds"

    const-string v1, "Suara Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Structure"

    const-string v1, "Struktur Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael (Story)"

    const-string v1, "Michael (Cerita)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael\'s House"

    const-string v1, "Rumah Michael"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Minute"

    const-string v1, "Menit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mission Objective"

    const-string v1, "Tujuan Misi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mount Chiliad Summit"

    const-string v1, "Puncak Gunung Chiliad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mountain Lion"

    const-string v1, "Singa Gunung"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Movement Speed (Alt)"

    const-string v1, "Kecepatan Gerak (Alt)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Network & Telemetry"

    const-string v1, "Jaringan & Telemetri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Never Wanted"

    const-string v1, "Bebas Polisi (Anti Bintang)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No Gravity"

    const-string v1, "Tanpa Gravitasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No Ragdoll"

    const-string v1, "Anti Terjatuh (No Ragdoll)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Noise Level"

    const-string v1, "Tingkat Kebisingan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ocean Wave Strength"

    const-string v1, "Kekuatan Ombak Laut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Option Text"

    const-string v1, "Teks Opsi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pacific Standard Bank"

    const-string v1, "Bank Pacific Standard"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Paleto Bay"

    const-string v1, "Teluk Paleto (Paleto Bay)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Panel Background"

    const-string v1, "Latar Belakang Panel"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pause Clock Time"

    const-string v1, "Jeda Waktu Jam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play Guitar"

    const-string v1, "Main Gitar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Police Officer"

    const-string v1, "Petugas Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Portrait Layout"

    const-string v1, "Tata Letak Potret"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Product"

    const-string v1, "Produk"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Push-Ups"

    const-string v1, "Push-Up"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Race Boost On Horn"

    const-string v1, "Boost Kecepatan Saat Klakson"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rain Puddles Multiplier"

    const-string v1, "Pengali Genangan Hujan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rainbow Mode"

    const-string v1, "Mode Warna Pelangi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Components"

    const-string v1, "Acak Pakaian"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Random Vehicle"

    const-string v1, "Kendaraan Acak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Randomize Ped Variation"

    const-string v1, "Acak Penampilan Karakter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rapid Fire"

    const-string v1, "Tembakan Super Cepat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ready To Go (Landmarks)"

    const-string v1, "Lokasi Cepat (Landmark)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rectangle Draw Tool (Mouse) [DEV]"

    const-string v1, "Alat Gambar Kotak (Mouse) [DEV]"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reduce Animations"

    const-string v1, "Kurangi Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refill Health When In Cover"

    const-string v1, "Pulihkan Darah Saat Berlindung"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Remember Vehicle"

    const-string v1, "Ingat Kendaraan Ini"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Replenish Player"

    const-string v1, "Pulihkan Penuh Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset All Settings & Toggles"

    const-string v1, "Reset Semua Pengaturan & Toggle"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset Theme To Defaults"

    const-string v1, "Reset Tema ke Bawaan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset Weather"

    const-string v1, "Reset Cuaca"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restricted Area Access"

    const-string v1, "Akses Area Terlarang Bebas Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Row Highlight Style"

    const-string v1, "Gaya Sorotan Baris"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SWAT Operative"

    const-string v1, "Pasukan SWAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sandy Shores Airfield"

    const-string v1, "Lapangan Terbang Sandy Shores"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Seatbelt"

    const-string v1, "Sabuk Pengaman (Anti Terpental)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected Highlight (End)"

    const-string v1, "Sorotan Baris (Akhir)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected Highlight (Start)"

    const-string v1, "Sorotan Baris (Awal)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected Row Text"

    const-string v1, "Teks Baris Terpilih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Session & Online Guard"

    const-string v1, "Sesi & Pelindung Online"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set on Fire"

    const-string v1, "Bakar Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Show Unavailable Features"

    const-string v1, "Tampilkan Fitur Tidak Tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Simple Blackout Mode"

    const-string v1, "Mode Pemadaman Listrik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sit-Ups"

    const-string v1, "Sit-Up"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slam It (Increase downforce.)"

    const-string v1, "Ceperkan Mobil (Tambah Downforce)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slidy Tyres"

    const-string v1, "Ban Licin (Drift)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smoking"

    const-string v1, "Merokok"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snap To Screen Edge"

    const-string v1, "Tempel ke Tepi Layar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snow On Terrain"

    const-string v1, "Salju di Daratan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snow On Terrain: ON"

    const-string v1, "Salju di Daratan: AKTIF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snow On Terrain: OFF"

    const-string v1, "Salju di Daratan: NONAKTIF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Dynamic Objects"

    const-string v1, "Spawn Objek Dinamis (Fisika)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Entity Into World"

    const-string v1, "Spawn Objek ke Dunia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Invincible"

    const-string v1, "Spawn dalam Kondisi Kebal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Invincible Entities"

    const-string v1, "Spawn Objek Kebal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Persistent"

    const-string v1, "Spawn Permanen (Misi)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Pre-Upgraded"

    const-string v1, "Spawn Sudah Full Upgrade"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Random Vehicle"

    const-string v1, "Spawn Kendaraan Acak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Still Peds (Block Fleeing)"

    const-string v1, "Spawn NPC Diam (Cegah Kabur)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speed Unit"

    const-string v1, "Satuan Kecepatan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Speedo"

    const-string v3, "Speedometer"

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speedometer Position"

    const-string v1, "Posisi Speedometer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speed Number Color"

    const-string v1, "Warna Angka Kecepatan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speed Unit Color"

    const-string v1, "Warna Satuan Kecepatan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Nitro / NOS"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Boost Level"

    const-string v1, "Level Boost"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NOS Color"

    const-string v1, "Warna NOS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Nitro Controls"

    const-string v1, "Kontrol Nitro"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad Nitro Button"

    const-string v1, "Tombol Nitro Gamepad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Indicator Position"

    const-string v1, "Posisi Indikator"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hold Toggle"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Touch Toggle"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "1 STREET"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "2 RACE"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "3 OVERDRIVE"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "4 HYPER"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "5 EXTREME"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad Up"

    const-string v1, "D-Pad Atas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad Down"

    const-string v1, "D-Pad Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NITROUS & PANELS"

    const-string v1, "NITROUS & PANEL"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TP Here (FreeCam) / Flip (Fly)"

    const-string v1, "TP Sini (FreeCam) / Balik (Fly)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fire Nitrous (While Driving)"

    const-string v1, "Nyalakan Nitrous (Saat Mengemudi)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Doors, Add-On & Color Panels"

    const-string v1, "Panel Pintu, Add-On & Warna"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard, Color Studio & Input dialogs; LB/RB switches tabs."

    const-string v1, "Navigasi panel Pintu, Mobil/Senjata Add-On, Bodyguard, Studio Warna & dialog Input; LB/RB pindah tab."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Level Rotation / Carry Distance"

    const-string v1, "Ratakan Rotasi / Jarak Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "R3 / R3 + D-Pad"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap R3 to level pitch & roll upright; hold R3 + D-Pad Up/Down to push further or pull closer."

    const-string v1, "Tekan R3 untuk meratakan rotasi objek; tahan R3 + D-Pad Atas/Bawah untuk menjauhkan atau mendekatkan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drop / Delete Entity"

    const-string v1, "Jatuhkan / Hapus Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "L3 (Configurable)"

    const-string v1, "L3 (Dapat Diubah)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spooner Mode"

    const-string v1, "Mode Spooner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stop Animation"

    const-string v1, "Hentikan Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Super Jump"

    const-string v1, "Lompatan Super"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Super Run"

    const-string v1, "Lari Super"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SuprKar Mode"

    const-string v1, "Mode Supercar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sweat Level"

    const-string v1, "Tingkat Keringat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap Outside To Close"

    const-string v1, "Ketuk Luar Panel untuk Tutup"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Target Build Fingerprint"

    const-string v1, "Sidik Jari Build Target"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Gun"

    const-string v1, "Senjata Teleport"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Into Closest Vehicle"

    const-string v1, "Teleport ke Kendaraan Terdekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Into Personal Vehicle"

    const-string v1, "Teleport ke Kendaraan Pribadi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Theme Import / Export [Android]"

    const-string v1, "Impor / Ekspor Tema [Android]"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time Settings"

    const-string v1, "Pengaturan Waktu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Neons"

    const-string v1, "Aktifkan Neon"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle OFF Color"

    const-string v1, "Warna Toggle Nonaktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle ON Color"

    const-string v1, "Warna Toggle Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top-Down View"

    const-string v1, "Kamera Tampak Atas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tow Mode (ALPHA)"

    const-string v1, "Mode Derek (ALPHA)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trevor (Story)"

    const-string v1, "Trevor (Cerita)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trevor\'s Trailer"

    const-string v1, "Trailer Trevor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turn All Off"

    const-string v1, "Matikan Semua"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "UI Scale"

    const-string v1, "Skala Tampilan (UI)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unlimited Special Ability (SP)"

    const-string v1, "Kemampuan Khusus Tak Terbatas (SP)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vanilla Unicorn (Interior)"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Fireworks"

    const-string v1, "Kembang Api Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Flares"

    const-string v1, "Suar Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Jump"

    const-string v1, "Lompatan Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Minigun"

    const-string v1, "Minigun Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Rockets (RPG)"

    const-string v1, "Roket RPG Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Snowballs"

    const-string v1, "Bola Salju Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vertical Margin"

    const-string v1, "Margin Vertikal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vinewood Sign"

    const-string v1, "Tanda Vinewood"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Walk underwater"

    const-string v1, "Berjalan di Bawah Air"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wanted Level"

    const-string v1, "Level Bintang Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Waypoint"

    const-string v1, "Titik Waypoint"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon Damage"

    const-string v1, "Kerusakan Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weather Type"

    const-string v1, "Jenis Cuaca"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wind Speed"

    const-string v1, "Kecepatan Angin"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World Speed"

    const-string v1, "Kecepatan Dunia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "X Coordinate"

    const-string v1, "Koordinat X"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Y Coordinate"

    const-string v1, "Koordinat Y"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yoga"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Z Coordinate"

    const-string v1, "Koordinat Z"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Checking..."

    const-string v1, "Memeriksa..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Class A Active"

    const-string v1, "Kelas A Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Offline / Launcher"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Zero Network / Local Only"

    const-string v1, "Tanpa Jaringan / Lokal Saja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 TRAINER V2.6"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static initExtraDescriptions()V
    .locals 2

    const-string v0, "100x player weapon damage."

    const-string v1, "Kerusakan senjata pemain 100x lipat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adds $1,000,000 to current Story protagonist."

    const-string v1, "Menambahkan uang $1.000.000 ke karakter Mode Cerita aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adds $100,000 to current Story protagonist."

    const-string v1, "Menambahkan uang $100.000 ke karakter Mode Cerita aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts hold distance smoothly."

    const-string v1, "Mengatur jarak pegangan objek secara halus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts in-game aspect ratio override live."

    const-string v1, "Mengubah rasio aspek layar di dalam game secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts movement speed multiplier on the fly."

    const-string v1, "Mengatur pengali kecepatan gerak secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts ped clothing wetness height (0 = dry, 2 = soaked)."

    const-string v1, "Mengatur tingkat kebasahan pakaian (0 = kering, 2 = basah kuyup)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts transparency of selected entity."

    const-string v1, "Mengatur transparansi objek yang dipilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjusts world simulation speed (0.1x slow-motion to 1.0x normal)."

    const-string v1, "Mengatur kecepatan simulasi dunia (0.1x slow-mo hingga 1.0x normal)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Applies custom RGB paint preset or resets to standard."

    const-string v1, "Menerapkan preset cat RGB kustom atau kembalikan ke standar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Applies random clothing."

    const-string v1, "Menerapkan pakaian acak."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Applies visual screen timecycle filters."

    const-string v1, "Menerapkan filter visual layar (timecycle)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attaches selected entity onto player or vehicle."

    const-string v1, "Menempelkan objek terpilih ke pemain atau kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attaches suppressor, scope, flashlight & extended mag."

    const-string v1, "Memasang peredam, teropong, senter & magazin besar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Automatically fires a lethal headshot whenever you free-aim at an NPC."

    const-string v1, "Otomatis menembak headshot saat Anda membidik NPC."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Beach Clothing Store."

    const-string v1, "Toko Pakaian Pantai."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blaine County Runway."

    const-string v1, "Landasan Pacu Blaine County."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blasts any vehicle, ped, or object you shoot sky-high."

    const-string v1, "Melontarkan kendaraan, NPC, atau objek yang ditembak ke angkasa."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the Front Left door."

    const-string v1, "Melepas pintu Depan Kiri."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the Front Right door."

    const-string v1, "Melepas pintu Depan Kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the Rear Left door."

    const-string v1, "Melepas pintu Belakang Kiri."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the Rear Right door."

    const-string v1, "Melepas pintu Belakang Kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the vehicle hood."

    const-string v1, "Melepas kap mesin kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Breaks off the vehicle trunk."

    const-string v1, "Melepas bagasi kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Brings current vehicle to an immediate dead stop."

    const-string v1, "Menghentikan kendaraan saat ini seketika."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bursts all tyres on current vehicle."

    const-string v1, "Memecahkan semua ban kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Calls down an immediate meteor strike nearby."

    const-string v1, "Menjatuhkan serangan meteor seketika di sekitar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cancels active scenario immediately."

    const-string v1, "Membatalkan skenario aktif seketika."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Central LSC Garage."

    const-string v1, "Bengkel LSC Pusat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Changes GTA V sky cloud formation."

    const-string v1, "Mengubah formasi awan langit GTA V."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Changes facial expression mood."

    const-string v1, "Mengubah ekspresi wajah karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Changes ped movement/walking clipset."

    const-string v1, "Mengubah gaya berjalan karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Changes tint of current weapon."

    const-string v1, "Mengubah warna senjata yang sedang dipegang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clean cinematic screenshot mode hiding all HUD elements."

    const-string v1, "Mode tangkapan layar bersih dengan menyembunyikan seluruh HUD."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cleanly exits the active flight or camera mode."

    const-string v1, "Keluar dari mode terbang atau kamera aktif dengan rapi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clears all weapons from player."

    const-string v1, "Menghapus semua senjata milik pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clears blood, dirt & wetness."

    const-string v1, "Membersihkan darah, kotoran & basah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clears nearby vehicles, pedestrians, cops & projectiles."

    const-string v1, "Membersihkan kendaraan, warga, polisi & proyektil di sekitar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Closes all open doors, hood & trunk."

    const-string v1, "Menutup semua pintu, kap mesin & bagasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously bounces nearby vehicles."

    const-string v1, "Membuat kendaraan sekitar terus melompat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously cycles RGB colors across all 4 underglow neons."

    const-string v1, "Mengubah warna RGB pelangi terus-menerus pada 4 lampu neon kolong."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously emits selected effect on player or vehicle."

    const-string v1, "Memancarkan efek partikel terpilih terus-menerus pada pemain/kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously launches fireworks in the sky."

    const-string v1, "Meluncurkan kembang api di langit terus-menerus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously syncs GTA V time with your device clock."

    const-string v1, "Terus menyinkronkan waktu GTA V dengan jam perangkat Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuously triggers meteor impacts nearby."

    const-string v1, "Terus menjatuhkan meteor di sekitar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Control FreeCam, No-Clip, Vehicle Fly, Spooner, Gravity & Forge Gun directly with gamepad."

    const-string v1, "Kontrol FreeCam, No-Clip, Terbang Kendaraan, Spooner, Gravitasi & Forge langsung dengan gamepad."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Control doors, hood, trunk, front/rear bumpers, windows, roof & vehicle parts."

    const-string v1, "Kontrol pintu, kap mesin, bagasi, bumper depan/belakang, kaca, atap & bagian kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Controls left/right/hazard turn signals."

    const-string v1, "Mengatur lampu sein kiri, kanan, atau hazard."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Creates a duplicate of selected entity."

    const-string v1, "Membuat duplikat objek yang dipilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Creates massive fiery blasts on bullet impact."

    const-string v1, "Menciptakan ledakan api besar di titik jatuh peluru."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles between driver & passenger seats in your current vehicle."

    const-string v1, "Berpindah antara kursi pengemudi & penumpang di kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles brake upgrade levels."

    const-string v1, "Mengganti level upgrade rem."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles chassis & roll cage mods."

    const-string v1, "Mengganti mod rangka & roll cage."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles custom vehicle horns."

    const-string v1, "Mengganti klakson kustom kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles exhaust mods."

    const-string v1, "Mengganti mod knalpot."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles front bumper mods."

    const-string v1, "Mengganti mod bumper depan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles glasses prop."

    const-string v1, "Mengganti kacamata karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles grille mods."

    const-string v1, "Mengganti mod grille."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles hair/head drawable."

    const-string v1, "Mengganti gaya rambut/kepala."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles hat prop."

    const-string v1, "Mengganti topi karakter."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles hood mods."

    const-string v1, "Mengganti mod kap mesin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles jacket/top drawable."

    const-string v1, "Mengganti baju/jaket."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles left/right fender mods."

    const-string v1, "Mengganti mod fender kiri/kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles legs drawable."

    const-string v1, "Mengganti celana."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles rear bumper mods."

    const-string v1, "Mengganti mod bumper belakang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles rim styles in selected wheel category."

    const-string v1, "Mengganti model velg dalam kategori roda terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles roof mods."

    const-string v1, "Mengganti mod atap."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles shoes drawable."

    const-string v1, "Mengganti sepatu."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles side skirt mods."

    const-string v1, "Mengganti mod side skirt."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles suspension height & stiffness."

    const-string v1, "Mengganti ketinggian & kekakuan suspensi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles torso drawable."

    const-string v1, "Mengganti lengan/tubuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles transmission upgrades."

    const-string v1, "Mengganti upgrade transmisi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles vehicle liveries."

    const-string v1, "Mengganti livery (stiker bodi) kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycles vehicle spoiler mods."

    const-string v1, "Mengganti mod spoiler kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dedicated precision builder HUD: Pick, Rotate, Near/Far, Freeze in mid-air, Snap to ground & Delete."

    const-string v1, "HUD builder presisi: Pilih, Putar, Dekat/Jauh, Bekukan di udara, Tempel tanah & Hapus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deletes all Spooner-spawned entities."

    const-string v1, "Menghapus semua objek yang dibuat oleh Spooner."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deletes currently selected entity."

    const-string v1, "Menghapus objek yang sedang dipilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach camera and explore freely using simplified Move/Look/Altitude/TP Touch Controls."

    const-string v1, "Lepaskan kamera dan jelajahi bebas menggunakan kontrol sentuh Gerak/Lihat/Tinggi/TP."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detaches the front bumper from your vehicle."

    const-string v1, "Melepas bumper depan kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detaches the rear bumper from your vehicle."

    const-string v1, "Melepas bumper belakang kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detonates nearby traffic vehicles around you."

    const-string v1, "Meledakkan kendaraan lalu lintas di sekitar Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables critical headshot damage."

    const-string v1, "Menonaktifkan kerusakan kritis headshot."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Displays cosmetic wanted stars."

    const-string v1, "Menampilkan bintang polisi palsu (kosmetik)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "East LS LSC Garage."

    const-string v1, "Bengkel LSC LS Timur."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "East Vinewood Casino."

    const-string v1, "Kasino Vinewood Timur."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Eastern seabed glowing hatch."

    const-string v1, "Palka bercahaya di dasar laut timur."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Eliminates hostile enemies automatically."

    const-string v1, "Melumpuhkan musuh sekitar secara otomatis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enable controller menu navigation and custom gamepad triggers."

    const-string v1, "Aktifkan navigasi menu gamepad dan pemicu fungsi kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables Xenon headlights."

    const-string v1, "Mengaktifkan lampu depan Xenon."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables green Night Vision."

    const-string v1, "Mengaktifkan Penglihatan Malam (hijau)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables heat-signature Thermal Vision."

    const-string v1, "Mengaktifkan Penglihatan Termal (deteksi panas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables or disables gravity on selected entity."

    const-string v1, "Mengaktifkan atau menonaktifkan gravitasi pada objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables or disables physical collision."

    const-string v1, "Mengaktifkan atau menonaktifkan tabrakan fisik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enables turbocharger tuning."

    const-string v1, "Mengaktifkan tuning turbocharger."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enlarges the radar minimap continuously."

    const-string v1, "Memperbesar radar minimap terus-menerus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Equips main and reserve parachutes immediately."

    const-string v1, "Langsung melengkapi parasut utama dan cadangan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Equips scuba breathing & prevents drowning underwater."

    const-string v1, "Mengaktifkan scuba & mencegah tenggelam di bawah air."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Extreme skydiving altitude above Downtown."

    const-string v1, "Ketinggian terjun payung ekstrem di atas pusat kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fairground & Ferris Wheel."

    const-string v1, "Taman Hiburan & Bianglala."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fireproof flames on player & vehicle."

    const-string v1, "Efek api kebal pada pemain & kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fires RPGs, Grenades, Flares, Fireworks, Snowballs, Railguns or Molotovs from any gun."

    const-string v1, "Menembakkan RPG, Granat, Suar, Kembang Api, Bola Salju, Railgun atau Molotov dari senjata apa pun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fires an instant colorful burst of fireworks overhead."

    const-string v1, "Meluncurkan semburan kembang api warna-warni di atas kepala."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fires selected vehicle out of your weapon."

    const-string v1, "Menembakkan kendaraan terpilih keluar dari senjata Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fly any vehicle with custom on-screen Touch Controls."

    const-string v1, "Terbangkan kendaraan apa pun dengan Kontrol Sentuh di layar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fly straight toward where you look on foot."

    const-string v1, "Terbang lurus ke arah pandangan saat berjalan kaki."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Forum Drive, Strawberry."

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freezes nearby NPCs in place (unfreezes when turned off)."

    const-string v1, "Membekukan NPC sekitar di tempat (cair kembali saat dimatikan)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freezes the in-game sun & time of day."

    const-string v1, "Membekukan posisi matahari & jam game."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad button combo used to open or close the Trainer menu."

    const-string v1, "Kombinasi tombol gamepad untuk membuka/menutup menu Trainer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hides minimap cleanly."

    const-string v1, "Menyembunyikan minimap dengan rapi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hides or shows selected entity."

    const-string v1, "Menyembunyikan atau menampilkan objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hides your equipped weapon model."

    const-string v1, "Menyembunyikan model senjata yang sedang dipegang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Highest helipad in Los Santos."

    const-string v1, "Helipad tertinggi di Los Santos."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Holds and sips coffee."

    const-string v1, "Memegang dan meminum kopi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Iconic Vinewood Hills sign."

    const-string v1, "Papan nama ikonik Vinewood Hills."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immediately stops explosion or vehicle camera shake."

    const-string v1, "Langsung menghentikan guncangan kamera akibat ledakan atau tabrakan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disables all explosion, vehicle, weapon & script camera shake."

    const-string v1, "Menonaktifkan semua guncangan kamera akibat ledakan, kendaraan, senjata & skrip."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to drowning underwater."

    const-string v1, "Kebal terhadap tenggelam di bawah air."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to explosions & RPGs."

    const-string v1, "Kebal terhadap ledakan & roket RPG."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to fire & flames."

    const-string v1, "Kebal terhadap api & kobaran api."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to gunfire damage."

    const-string v1, "Kebal terhadap tembakan peluru."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to punches & melee attacks."

    const-string v1, "Kebal terhadap pukulan & serangan jarak dekat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Immune to vehicle crashes & falls."

    const-string v1, "Kebal terhadap tabrakan kendaraan & jatuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Increases swimming speed."

    const-string v1, "Meningkatkan kecepatan berenang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Increases vehicle top speed multiplier."

    const-string v1, "Meningkatkan batas kecepatan maksimum kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Installs max Engine, Brakes, Transmission, Suspension, Armor, Turbo & Xenon."

    const-string v1, "Memasang Mesin, Rem, Transmisi, Suspensi, Armor, Turbo & Xenon maksimal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Instant unlimited recharge for Oppressor, Vigilante & Rocket Voltic."

    const-string v1, "Isi ulang roket instan tak terbatas untuk Oppressor, Vigilante & Rocket Voltic."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Instantly eliminates hostile enemies around you."

    const-string v1, "Langsung melumpuhkan semua musuh di sekitar Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jumps directly between quick category tabs."

    const-string v1, "Berpindah langsung antar tab kategori cepat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Kills player ped immediately."

    const-string v1, "Mengakhiri nyawa karakter pemain seketika."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LSIA LSC Garage."

    const-string v1, "Bengkel LSC Bandara LSIA."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launches entity in Gravity Gun or snaps to ground in Forge Gun."

    const-string v1, "Melontarkan objek di Senjata Gravitasi atau menempelkan ke tanah di Forge Gun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launches nearby traffic vehicles into the air."

    const-string v1, "Melompatkan kendaraan sekitar ke udara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launches selected ped or animal out of your weapon."

    const-string v1, "Menembakkan NPC atau hewan terpilih dari senjata Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lies down sunbathing."

    const-string v1, "Berbaring berjemur."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Listen to GTA V radio on foot."

    const-string v1, "Mendengarkan radio GTA V saat berjalan kaki."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Load North Yankton, Aircraft Carrier, Super Yacht & Interiors."

    const-string v1, "Muat peta North Yankton, Kapal Induk, Kapal Pesiar & Interior."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loads Aircraft Carrier IPL and teleports."

    const-string v1, "Memuat IPL Kapal Induk dan langsung teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loads Cargo Ship IPL and teleports."

    const-string v1, "Memuat IPL Kapal Kargo dan langsung teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loads North Yankton IPL and teleports."

    const-string v1, "Memuat IPL North Yankton dan langsung teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loads Super Yacht IPL and teleports."

    const-string v1, "Memuat IPL Kapal Pesiar Super dan langsung teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Locks held Forge entity frozen in space."

    const-string v1, "Membekukan objek Forge yang dipegang di udara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Locks player position in place."

    const-string v1, "Mengunci posisi pemain di tempat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Looks through binoculars."

    const-string v1, "Melihat melalui teropong."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs, Ammu-Nation & Clothing Stores."

    const-string v1, "Los Santos Customs, Ammu-Nation & Toko Pakaian."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Luxury Clothing Store."

    const-string v1, "Toko Pakaian Mewah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Makes citizens riot across Los Santos."

    const-string v1, "Membuat warga melakukan kerusuhan di seluruh Los Santos."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Makes selected entity indestructible."

    const-string v1, "Membuat objek terpilih tidak bisa dihancurkan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Marks current vehicle as player-owned & releases mission lock so it saves cleanly in safehouse garages."

    const-string v1, "Menandai kendaraan sebagai milik pemain & melepas kunci misi agar tersimpan aman di garasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Maze Bank Roof, Vinewood Sign, Pier, High Altitude & Underwater."

    const-string v1, "Atap Maze Bank, Tanda Vinewood, Dermaga, Ketinggian & Bawah Laut."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael, Franklin, Trevor & Floyd safehouses."

    const-string v1, "Rumah aman Michael, Franklin, Trevor & Floyd."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Moves selected entity in front of player."

    const-string v1, "Memindahkan objek terpilih ke depan pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Multiplies vehicle engine torque."

    const-string v1, "Melipatgandakan torsi mesin kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Navigate Trainer rows and adjust values with the Left Analog Stick as well as D-Pad."

    const-string v1, "Navigasi baris Trainer dan atur nilai dengan Analog Kiri maupun D-Pad."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Navigate rows up and down or adjust option/slider values left and right."

    const-string v1, "Navigasi baris atas/bawah atau atur nilai opsi/slider kiri/kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Never run out of reserve ammunition."

    const-string v1, "Peluru cadangan tidak pernah habis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Normal, Always On, High Beams, or Off."

    const-string v1, "Normal, Selalu Nyala, Lampu Jauh, atau Nonaktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Normal, Metallic, Pearl, Matte, Metal, or Chrome."

    const-string v1, "Normal, Metalik, Mutiara, Doff, Logam, atau Krom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Northern ocean seabed UFO wreck."

    const-string v1, "Bangkai UFO di dasar laut utara."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open interactive Move/Rotate/Grab/Clone/Lock/Drop/Delete Touch Pad for Spooner."

    const-string v1, "Buka panel sentuh interaktif Geser/Putar/Ambil/Duplikat/Kunci/Lepas/Hapus untuk Spooner."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open the floating touch pill-grid to toggle doors, hood, trunk & bumpers live."

    const-string v1, "Buka panel sentuh mengambang untuk mengatur pintu, kap mesin, bagasi & bumper secara langsung."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens Cluckin\' Bell interior and teleports."

    const-string v1, "Membuka interior Cluckin\' Bell dan teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens Hospital interior and teleports."

    const-string v1, "Membuka interior Rumah Sakit dan teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens Jewelry Store interior and teleports."

    const-string v1, "Membuka interior Toko Perhiasan dan teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens Lifeinvader interior and teleports."

    const-string v1, "Membuka interior Lifeinvader dan teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens Morgue interior and teleports."

    const-string v1, "Membuka interior Kamar Mayat dan teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens all vehicle doors, hood & trunk."

    const-string v1, "Membuka semua pintu, kap mesin & bagasi kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens highlighted submenu, toggles switch, or executes action."

    const-string v1, "Membuka submenu, mengubah sakelar, atau menjalankan aksi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes Front Left door."

    const-string v1, "Membuka atau menutup pintu Depan Kiri."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes Front Right door."

    const-string v1, "Membuka atau menutup pintu Depan Kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes Rear Left door."

    const-string v1, "Membuka atau menutup pintu Belakang Kiri."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes Rear Right door."

    const-string v1, "Membuka atau menutup pintu Belakang Kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes vehicle hood."

    const-string v1, "Membuka atau menutup kap mesin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opens or closes vehicle trunk."

    const-string v1, "Membuka atau menutup bagasi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pages up or down five rows at a time."

    const-string v1, "Gulir cepat naik atau turun lima baris sekaligus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Paleto Bay Custom Shop."

    const-string v1, "Bengkel Modifikasi Paleto Bay."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Panoramic city overlook."

    const-string v1, "Pemandangan panorama kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pass through walls and fly using custom Touch Controls."

    const-string v1, "Tembus dinding dan terbang dengan Kontrol Sentuh kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Performs push-ups exercise."

    const-string v1, "Melakukan olahraga push-up."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Performs sit-ups exercise."

    const-string v1, "Melakukan olahraga sit-up."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Performs yoga pose."

    const-string v1, "Melakukan pose yoga."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Physics telekinesis HUD: Grab, Pull, Push & Throw vehicles, peds & objects."

    const-string v1, "HUD telekinesis fisika: Ambil, Tarik, Dorong & Lempar kendaraan, NPC & objek."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Picks up aimed entity or releases held entity."

    const-string v1, "Mengambil objek yang dibidik atau melepaskan objek yang dipegang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pillbox Hill Weapons Store."

    const-string v1, "Toko Senjata Pillbox Hill."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pins or removes the selected feature from Favourites."

    const-string v1, "Menyematkan atau menghapus fitur terpilih dari Favorit."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Places map waypoint at your current location."

    const-string v1, "Memasang waypoint peta di lokasi Anda saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Places your vehicle upright on the ground."

    const-string v1, "Membalikkan posisi kendaraan kembali tegak di tanah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play interactive world scenarios (Guitar, Pushups, Yoga, Smoke, Welding & more)."

    const-string v1, "Jalankan skenario dunia interaktif (Gitar, Push-up, Yoga, Merokok, Las & lainnya)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play or stop classic Story Mode cutscenes."

    const-string v1, "Putar atau hentikan cutscene klasik Mode Cerita."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play protagonist ambient voice lines on command."

    const-string v1, "Putar dialog suara karakter utama sesuai pilihan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays Armenian 1 intro cutscene."

    const-string v1, "Memutar cutscene intro Armenian 1."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays Michael intro cutscene."

    const-string v1, "Memutar cutscene intro Michael."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays Prologue heist cutscene."

    const-string v1, "Memutar cutscene perampokan Prolog."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays Trevor desert intro."

    const-string v1, "Memutar cutscene intro Trevor di gurun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays aggressive insult."

    const-string v1, "Memutar dialog hinaan agresif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays angry curse line."

    const-string v1, "Memutar dialog umpatan marah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays celebration cheer."

    const-string v1, "Memutar sorakan perayaan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays combat war cry."

    const-string v1, "Memutar teriakan perang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays friendly greeting."

    const-string v1, "Memutar sapaan ramah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays goodbye line."

    const-string v1, "Memutar ucapan selamat tinggal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays shocked reaction."

    const-string v1, "Memutar reaksi terkejut."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays street musician guitar."

    const-string v1, "Memainkan gitar musisi jalanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plays thank you line."

    const-string v1, "Memutar ucapan terima kasih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pops out the front windscreen."

    const-string v1, "Melepas kaca depan kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents GTA V from reacting to controller buttons & sticks while the menu is open."

    const-string v1, "Mencegah GTA V merespons tombol & analog gamepad saat menu terbuka."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents tyres from bursting."

    const-string v1, "Mencegah ban pecah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prevents wheel bend and adds heavy crash resistance."

    const-string v1, "Mencegah roda bengkok dan menambah ketahanan tabrakan berat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pulls nearby vehicles toward your aim point when shooting."

    const-string v1, "Menarik kendaraan sekitar ke arah bidikan saat menembak."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Raises or lowers convertible roof."

    const-string v1, "Menaikkan atau menurunkan atap lipat kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rapidly regenerates player health."

    const-string v1, "Memulihkan darah pemain dengan cepat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reduces tyre grip for smooth drifting."

    const-string v1, "Mengurangi daya cengkeram ban agar drift lebih halus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repairs all broken vehicle windows."

    const-string v1, "Memperbaiki semua kaca kendaraan yang pecah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repairs all detached doors, bumpers, windows & body damage."

    const-string v1, "Memperbaiki semua pintu, bumper, kaca & bodi yang rusak/lepas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repairs all tyres on current vehicle."

    const-string v1, "Memperbaiki semua ban kendaraan saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Resets all active trainer extra toggles & visual modes."

    const-string v1, "Mereset semua fitur tambahan & mode visual trainer yang aktif."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores 100% health and full body armor."

    const-string v1, "Memulihkan 100% darah dan armor penuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores default menu combo and all 8 function trigger slots."

    const-string v1, "Mengembalikan kombinasi menu bawaan dan semua 8 slot pemicu fungsi."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores default outfit."

    const-string v1, "Mengembalikan pakaian bawaan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Returns to the previous menu or closes the overlay from root."

    const-string v1, "Kembali ke menu sebelumnya atau menutup overlay dari menu utama."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rockford Hills Mansion."

    const-string v1, "Rumah Mewah Rockford Hills."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rolls down all vehicle windows."

    const-string v1, "Menurunkan semua kaca kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rolls up all vehicle windows."

    const-string v1, "Menaikkan semua kaca kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rotate camera, heading, or vehicle orientation."

    const-string v1, "Putar kamera, arah hadap, atau orientasi kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rotates pitch and yaw while positioning with Forge Gun."

    const-string v1, "Memutar sudut atas/bawah & kiri/kanan saat menata objek dengan Forge Gun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Route 68 LSC Garage."

    const-string v1, "Bengkel LSC Route 68."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sandy Shores Trailer."

    const-string v1, "Trailer Sandy Shores."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scales ambient pedestrian density (0.0x empty to 2.0x crowded)."

    const-string v1, "Mengatur kepadatan pejalan kaki (0.0x sepi hingga 2.0x ramai)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scales ambient vehicle traffic (0.0x empty roads to 2.0x heavy)."

    const-string v1, "Mengatur kepadatan lalu lintas (0.0x kosong hingga 2.0x padat)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selects entity in front of camera."

    const-string v1, "Memilih objek di depan kamera."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selects the entity directly in front of the camera."

    const-string v1, "Memilih objek tepat di depan kamera."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets 4-side underglow neons."

    const-string v1, "Mengatur 4 sisi lampu neon kolong."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets Xenon headlight color."

    const-string v1, "Mengatur warna lampu depan Xenon."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets alloy rim color."

    const-string v1, "Mengatur warna velg."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets custom burnout tyre smoke color."

    const-string v1, "Mengatur warna asap ban kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets custom license plate text."

    const-string v1, "Mengatur teks plat nomor kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets license plate style."

    const-string v1, "Mengatur gaya plat nomor."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets metallic pearlescent sheen color."

    const-string v1, "Mengatur warna kilau pearlescent metalik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets primary paint color."

    const-string v1, "Mengatur warna cat utama."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets secondary paint color."

    const-string v1, "Mengatur warna cat sekunder."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets vehicle mud & dirt level (0 = spotless, 15 = muddy)."

    const-string v1, "Mengatur tingkat kotor & lumpur kendaraan (0 = bersih, 15 = berlumpur)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets vehicle window tint."

    const-string v1, "Mengatur tingkat kegelapan kaca film."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets wheel category."

    const-string v1, "Mengatur kategori velg."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoot any NPC to instantly take over their body & position."

    const-string v1, "Tembak NPC mana pun untuk langsung mengambil alih tubuh & posisinya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoot any dead ped to resurrect them."

    const-string v1, "Tembak NPC yang mati untuk menghidupkannya kembali."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shrinks player ped into mini scale."

    const-string v1, "Mengecilkan ukuran karakter pemain menjadi mini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Skips current radio track."

    const-string v1, "Melewati lagu radio yang sedang diputar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Skips current running cutscene immediately."

    const-string v1, "Melewati cutscene yang sedang berjalan seketika."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smashes all vehicle windows."

    const-string v1, "Memecahkan semua kaca kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smokes a cigarette."

    const-string v1, "Menghisap rokok."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smooth analog elevation control."

    const-string v1, "Kontrol ketinggian naik/turun secara halus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snaps cleanly down to ground elevation."

    const-string v1, "Menempelkan posisi dengan rapi ke permukaan tanah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snaps selected entity onto ground."

    const-string v1, "Menempelkan objek terpilih ke permukaan tanah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects Chop the Rottweiler."

    const-string v1, "Memunculkan & memilih anjing Chop."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a SWAT ped."

    const-string v1, "Memunculkan & memilih petugas SWAT."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a UFO prop."

    const-string v1, "Memunculkan & memilih objek UFO."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a container."

    const-string v1, "Memunculkan & memilih kontainer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a festive tree."

    const-string v1, "Memunculkan & memilih pohon Natal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a gold vault safe."

    const-string v1, "Memunculkan & memilih brankas emas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a stunt ramp."

    const-string v1, "Memunculkan & memilih ramp stunt."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects a stunt track tube."

    const-string v1, "Memunculkan & memilih tabung trek stunt."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects an alien ped."

    const-string v1, "Memunculkan & memilih karakter Alien."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns & selects an explosive barrel."

    const-string v1, "Memunculkan & memilih barel peledak."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns an exact clone of your vehicle nearby."

    const-string v1, "Memunculkan duplikat persis kendaraan Anda di dekat sini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns particle effects wherever your bullets land."

    const-string v1, "Memunculkan efek partikel di tempat peluru jatuh."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns vehicles directly at the player\'s current position instead of 5m ahead (OFF by default)."

    const-string v1, "Memunculkan kendaraan tepat di posisi pemain, bukan 5m di depan (NONAKTIF secara bawaan)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stands like armed security."

    const-string v1, "Berdiri seperti penjaga keamanan bersenjata."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Strafe and move forward or backward smoothly."

    const-string v1, "Bergerak maju, mundur, dan ke samping dengan halus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Strawberry Strip Club."

    const-string v1, "Klub Malam Strawberry."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Streetwear Clothing Store."

    const-string v1, "Toko Pakaian Streetwear."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Surges current vehicle forward with instant nitrous speed."

    const-string v1, "Mendorong kendaraan melaju kencang seketika dengan nitro."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch Trainer UI language (English / Bahasa Indonesia)."

    const-string v1, "Ganti bahasa tampilan Trainer (English / Bahasa Indonesia)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch between Near, Mid, Far & First-Person camera."

    const-string v1, "Ganti kamera antara Dekat, Sedang, Jauh & Orang Pertama."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Takes photos with camera."

    const-string v1, "Mengambil foto dengan kamera."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleports player or vehicle to current FreeCam spot."

    const-string v1, "Teleport pemain atau kendaraan ke posisi FreeCam saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Temporarily hides the panel to inspect the game world."

    const-string v1, "Menyembunyikan panel sementara untuk melihat layar game."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tilts selected entity roll axis."

    const-string v1, "Memiringkan sumbu putar objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle individual Bullet, Fire, Explosion, Collision, Melee & Drown immunities."

    const-string v1, "Atur kekebalan terpisah: Peluru, Api, Ledakan, Tabrakan, Pukulan & Tenggelam."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles GTA V cinematic camera angle."

    const-string v1, "Mengaktifkan sudut kamera sinematik GTA V."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles emergency siren."

    const-string v1, "Menyalakan atau mematikan sirene darurat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles freeze on selected entity."

    const-string v1, "Membekukan atau mencairkan objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles interior cabin light."

    const-string v1, "Menyalakan atau mematikan lampu kabin dalam."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggles vehicle door lock state."

    const-string v1, "Mengunci atau membuka kunci pintu kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Translates entity with Left Stick and rotates with Right Stick."

    const-string v1, "Geser objek dengan Analog Kiri dan putar dengan Analog Kanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trigger instant or looped visual effects on your character & vehicle."

    const-string v1, "Picu efek visual instan atau berulang pada karakter & kendaraan Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers alien plasma glow."

    const-string v1, "Memicu cahaya plasma alien."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers electrical arcs."

    const-string v1, "Memicu percikan arus listrik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers firework starburst."

    const-string v1, "Memicu ledakan bintang kembang api."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers purple clown burst."

    const-string v1, "Memicu semburan asap badut ungu."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers ragdoll fall immediately."

    const-string v1, "Membuat karakter langsung terjatuh ragdoll."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers shower of cash bills."

    const-string v1, "Memicu hujan uang kertas."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggers the car alarm siren & lights."

    const-string v1, "Menyalakan sirene & lampu alarm mobil."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turns off all city artificial lights."

    const-string v1, "Mematikan seluruh lampu buatan di kota."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turns the vehicle engine on or off."

    const-string v1, "Menyalakan atau mematikan mesin kendaraan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vespucci Beach Apartment."

    const-string v1, "Apartemen Pantai Vespucci."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vinewood Hills Villa."

    const-string v1, "Vila Vinewood Hills."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warps player to selected entity."

    const-string v1, "Teleport pemain ke lokasi objek terpilih."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Warps straight up 50 meters (rooftops / skydive)."

    const-string v1, "Teleport lurus ke atas 50 meter (atap gedung / terjun payung)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Welds with sparks."

    const-string v1, "Mengelas dengan percikan api."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World actions, traffic/ped density, EMP blackout, riot, fireworks & meteors."

    const-string v1, "Aksi dunia, kepadatan lalu lintas/warga, pemadaman EMP, kerusuhan, kembang api & meteor."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "X clones the selected entity; Y toggles freeze lock."

    const-string v1, "X menduplikasi objek terpilih; Y mengunci/membekukan objek."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael, Franklin, Trevor & Story variants."

    const-string v1, "Michael, Franklin, Trevor & varian karakter Cerita."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTA Online Freemode (Male & Female) and Multiplayer peds."

    const-string v1, "Karakter GTA Online Freemode (Pria & Wanita) dan Multiplayer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Playable dogs, wild animals, birds & sea creatures."

    const-string v1, "Anjing, hewan liar, burung & satwa laut yang bisa dimainkan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LSPD, Sheriff, NOOSE SWAT, FIB, Army, Fire & EMS."

    const-string v1, "LSPD, Sheriff, NOOSE SWAT, FIB, Militer, Pemadam & Medis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "In-game story & GTA Online DLC characters (ig_*)."

    const-string v1, "Karakter cerita & DLC GTA Online dalam game (ig_*)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Families, Ballas, Vagos, Lost MC, Cartel & street gangs."

    const-string v1, "Families, Ballas, Vagos, Lost MC, Kartel & geng jalanan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Playable Story Mode heist crew specialists."

    const-string v1, "Spesialis kru perampokan Mode Cerita."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Alien, Astronaut, Clown, Zombie, Juggernaut & unique peds."

    const-string v1, "Alien, Astronot, Badut, Zombie, Juggernaut & karakter unik."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High-detail cutscene character models (cs_* / csb_*)."

    const-string v1, "Model karakter cutscene berdetail tinggi (cs_* / csb_*)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Street, beach, business & suburban male pedestrians."

    const-string v1, "Pejalan kaki pria kota, pantai, bisnis & pinggiran."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Street, beach, business & suburban female pedestrians."

    const-string v1, "Pejalan kaki wanita kota, pantai, bisnis & pinggiran."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Workers, pilots, guards, mechanics & service males."

    const-string v1, "Pekerja, pilot, penjaga, mekanik & petugas pria."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select hair / head variation (all Story & Online styles)."

    const-string v1, "Pilih variasi rambut / kepala (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select torso / arms variation (all Story & Online styles)."

    const-string v1, "Pilih variasi lengan / tubuh (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select legs / pants variation (all Story & Online styles)."

    const-string v1, "Pilih variasi celana (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select shoes variation (all Story & Online styles)."

    const-string v1, "Pilih variasi sepatu (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select tops / jacket variation (all Story & Online styles)."

    const-string v1, "Pilih variasi baju / jaket (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select hat / helmet variation (0 = none)."

    const-string v1, "Pilih variasi topi / helm (0 = lepas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select glasses variation (0 = none)."

    const-string v1, "Pilih variasi kacamata (0 = lepas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Workers, bartenders, strippers, staff & service females."

    const-string v1, "Pekerja, bartender, staf & petugas wanita."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select Weapon"

    const-string v1, "Pilih Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "My Add-On Weapons"

    const-string v1, "Senjata Add-On Saya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage Weapon List"

    const-string v1, "Kelola Daftar Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Give by Weapon Code"

    const-string v1, "Berikan dengan Kode Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Melee Weapons"

    const-string v1, "Senjata Jarak Dekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Handguns"

    const-string v1, "Pistol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Submachine Guns"

    const-string v1, "Senapan Mesin Ringan (SMG)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shotguns"

    const-string v1, "Shotgun"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Assault Rifles"

    const-string v1, "Senapan Serbu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Light Machine Guns"

    const-string v1, "Senapan Mesin (LMG)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sniper Rifles"

    const-string v1, "Senapan Sniper"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Heavy Weapons"

    const-string v1, "Senjata Berat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Throwables"

    const-string v1, "Senjata Lempar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Miscellaneous"

    const-string v1, "Lainnya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Choose individual built-in GTA V weapons organized by category."

    const-string v1, "Pilih senjata bawaan GTA V secara individual berdasarkan kategori."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-detected and saved custom add-on weapons."

    const-string v1, "Senjata Add-On yang terdeteksi otomatis & tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Browse auto-detected and saved custom add-on weapons."

    const-string v1, "Lihat senjata Add-On yang terdeteksi otomatis & tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter any built-in or add-on weapon code (e.g. WEAPON_CARBINERIFLE or m4a1)."

    const-string v1, "Masukkan kode senjata bawaan atau add-on (mis. WEAPON_CARBINERIFLE atau m4a1)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Knives, bats, axes, knuckles & close-combat weapons."

    const-string v1, "Pisau, tongkat, kapak, buku jari & senjata jarak dekat."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pistols, revolvers, stun gun & sidearms."

    const-string v1, "Pistol, revolver, stun gun & senjata sampingan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Micro SMG, SMG Mk II, Combat PDW & machine pistols."

    const-string v1, "Micro SMG, SMG Mk II, Combat PDW & pistol mesin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pump, sawed-off, assault, bullpup & combat shotguns."

    const-string v1, "Pump, sawed-off, assault, bullpup & combat shotgun."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AK, Carbine, Special Carbine, Bullpup & Service rifles."

    const-string v1, "AK, Carbine, Special Carbine, Bullpup & Service rifle."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper."

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sniper, Heavy Sniper Mk II, Marksman & Precision rifles."

    const-string v1, "Sniper, Heavy Sniper Mk II, Marksman & Precision rifle."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RPG, Minigun, Railgun, Grenade & Homing launchers."

    const-string v1, "RPG, Minigun, Railgun, peluncur granat & peluncur rudal."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grenades, C4 Sticky Bombs, Molotovs, Mines & Flares."

    const-string v1, "Granat, Bom Tempel C4, Molotov, Ranjau & Suar."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jerry Cans, Fire Extinguisher, Parachute & gadgets."

    const-string v1, "Jeriken bensin, pemadam api, parasut & peralatan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MANAGE WEAPON LIST"

    const-string v1, "KELOLA DAFTAR SENJATA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RESCAN"

    const-string v1, "PINDAI ULANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTO SCAN"

    const-string v1, "PINDAI OTOMATIS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "+ SAVE ALL"

    const-string v1, "+ SIMPAN SEMUA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scanning add-on cars..."

    const-string v1, "Memindai mobil add-on..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add-on cars found"

    const-string v1, "Mobil add-on ditemukan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTO-DETECTED ADD-ON CARS"

    const-string v1, "MOBIL ADD-ON TERDETEKSI OTOMATIS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NOT MOUNTED IN GAME (CHECK DLCLIST)"

    const-string v1, "BELUM TER-MOUNT DI GAME (CEK DLCLIST)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVED CUSTOM CARS"

    const-string v1, "MOBIL KUSTOM TERSIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No add-on cars detected automatically. Install vehicle mods or use Manage Car List."

    const-string v1, "Tidak ada mobil add-on terdeteksi otomatis. Pasang mod kendaraan atau gunakan Kelola Daftar Mobil."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No add-on cars detected automatically. Install vehicle mods or add manually below."

    const-string v1, "Tidak ada mobil add-on terdeteksi otomatis. Pasang mod kendaraan atau tambahkan manual di bawah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a car to spawn using Spawn Settings."

    const-string v1, "Ketuk mobil untuk memunculkan sesuai Pengaturan Spawn."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All detected cars already saved"

    const-string v1, "Semua mobil terdeteksi sudah tersimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Saved detected cars"

    const-string v1, "Mobil terdeteksi disimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Already in saved list"

    const-string v1, "Sudah ada di daftar tersimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cars"

    const-string v1, "mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "BACK TO MY ADD-ON WEAPONS"

    const-string v1, "KEMBALI KE SENJATA ADD-ON"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ADD CUSTOM WEAPON TO LIST"

    const-string v1, "TAMBAH SENJATA KUSTOM KE DAFTAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Title (e.g. M4A1 Tactical)"

    const-string v1, "Nama (mis. M4A1 Tactical)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon code (e.g. WEAPON_M4A1)"

    const-string v1, "Kode senjata (mis. WEAPON_M4A1)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTO-DETECTED ADD-ON WEAPONS"

    const-string v1, "SENJATA ADD-ON TERDETEKSI OTOMATIS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVED CUSTOM WEAPONS"

    const-string v1, "SENJATA KUSTOM TERSIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVED WEAPONS"

    const-string v1, "SENJATA TERSIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No saved weapons yet."

    const-string v1, "Belum ada senjata tersimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scanning add-on weapons..."

    const-string v1, "Memindai senjata add-on..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No add-on weapons detected automatically. Install weapon mods or use Manage Weapon List."

    const-string v1, "Tidak ada senjata add-on terdeteksi otomatis. Pasang mod senjata atau gunakan Kelola Daftar Senjata."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add-on weapons found"

    const-string v1, "Senjata add-on ditemukan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add or remove custom add-on weapons."

    const-string v1, "Tambah atau hapus senjata add-on kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a weapon to equip it individually."

    const-string v1, "Ketuk senjata untuk langsung digunakan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter Title and Weapon Code"

    const-string v1, "Masukkan Nama dan Kode Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon given"

    const-string v1, "Senjata diberikan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon unavailable"

    const-string v1, "Senjata tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch to a human character first"

    const-string v1, "Gunakan karakter manusia terlebih dahulu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jerry Cans, Fire Extinguisher & Parachute."

    const-string v1, "Jeriken Bensin, Alat Pemadam Api & Parasut."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Added"

    const-string v1, "Ditambahkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Removed"

    const-string v1, "Dihapus"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "weapons"

    const-string v1, "senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save Position"

    const-string v1, "Simpan Posisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save and teleport back to your custom locations."

    const-string v1, "Simpan dan teleport kembali ke lokasi kustom Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE CURRENT POSITION"

    const-string v1, "SIMPAN POSISI SAAT INI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save Current Position"

    const-string v1, "Simpan Posisi Saat Ini"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVED POSITIONS"

    const-string v1, "POSISI TERSIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "positions"

    const-string v1, "posisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a saved position to teleport."

    const-string v1, "Ketuk posisi tersimpan untuk teleport."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No saved positions yet. Tap Save Current Position above to save one."

    const-string v1, "Belum ada posisi tersimpan. Ketuk Simpan Posisi Saat Ini di atas untuk menyimpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Position name (e.g. Secret Base)"

    const-string v1, "Nama posisi (mis. Markas Rahasia)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter a position name"

    const-string v1, "Masukkan nama posisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Saved"

    const-string v1, "Tersimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleported to"

    const-string v1, "Teleport ke"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete Position"

    const-string v1, "Hapus Posisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Remove saved position"

    const-string v1, "Hapus posisi tersimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ignore By Pedestrian Only"

    const-string v1, "Diabaikan Pejalan Kaki Saja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Only civilians and ambient pedestrians ignore the player."

    const-string v1, "Hanya warga sipil dan pejalan kaki yang mengabaikan pemain."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refresh Wardrobe Data"

    const-string v1, "Segarkan Data Wardrobe"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reloads all available clothing components, props & textures for the current character model."

    const-string v1, "Memuat ulang semua komponen pakaian, aksesori & tekstur yang tersedia untuk model karakter saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wardrobe data refreshed"

    const-string v1, "Data Wardrobe diperbarui"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLOTHING COMPONENTS"

    const-string v1, "KOMPONEN PAKAIAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PROPS & ACCESSORIES"

    const-string v1, "PROPS & AKSESORI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OUTFIT ACTIONS"

    const-string v1, "AKSI PAKAIAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Head / Face"

    const-string v1, "Kepala / Wajah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mask / Beard"

    const-string v1, "Topeng / Jenggot"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hair"

    const-string v1, "Rambut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bag / Parachute"

    const-string v1, "Tas / Parasut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accessories / Neck"

    const-string v1, "Aksesori / Leher"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Undershirt / Shirt"

    const-string v1, "Kaus Dalam / Kemeja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Body Armor / Vest"

    const-string v1, "Rompi Antipeluru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Decals / Badges"

    const-string v1, "Stiker / Lencana"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Component Texture"

    const-string v1, "Tekstur Komponen"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hat / Helmet"

    const-string v1, "Topi / Helm"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ears / Earrings"

    const-string v1, "Telinga / Anting"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Watch (Left Wrist)"

    const-string v1, "Jam Tangan (Kiri)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bracelet (Right Wrist)"

    const-string v1, "Gelang (Kanan)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prop Texture"

    const-string v1, "Tekstur Prop"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear All Props"

    const-string v1, "Lepas Semua Prop"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All props cleared"

    const-string v1, "Semua prop dilepas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Outfit Randomized"

    const-string v1, "Pakaian Diacak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Default Outfit Restored"

    const-string v1, "Pakaian Bawaan Dipulihkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select head / face variation (all Story & Online styles)."

    const-string v1, "Pilih variasi kepala / wajah (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select mask / beard variation (all Story & Online styles)."

    const-string v1, "Pilih variasi topeng / jenggot (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select hair variation (all Story & Online styles)."

    const-string v1, "Pilih variasi rambut (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select bag / parachute variation (all Story & Online styles)."

    const-string v1, "Pilih variasi tas / parasut (semua gaya Story & Online)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select scarf, tie, chain or neck accessory variation."

    const-string v1, "Pilih variasi syal, dasi, kalung, atau aksesori leher."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select undershirt / inner shirt variation."

    const-string v1, "Pilih variasi kaus dalam / kemeja dalam."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select body armor / tactical vest variation."

    const-string v1, "Pilih variasi rompi antipeluru / rompi taktis."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select clothing decals, crew emblems & badges."

    const-string v1, "Pilih variasi stiker pakaian, emblem kru & lencana."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select color / texture variation for the last adjusted clothing component."

    const-string v1, "Pilih variasi warna / tekstur untuk komponen pakaian yang terakhir diubah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select earrings / earpiece variation (0 = none)."

    const-string v1, "Pilih variasi anting / earpiece (0 = lepas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select left-wrist watch variation (0 = none)."

    const-string v1, "Pilih variasi jam tangan pergelangan kiri (0 = lepas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select right-wrist bracelet variation (0 = none)."

    const-string v1, "Pilih variasi gelang pergelangan kanan (0 = lepas)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select color / texture variation for the last adjusted prop."

    const-string v1, "Pilih variasi warna / tekstur untuk prop yang terakhir diubah."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Applies safe random clothing variations."

    const-string v1, "Menerapkan variasi pakaian acak secara aman."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restores default outfit for current model."

    const-string v1, "Mengembalikan pakaian bawaan untuk model saat ini."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Removes all hats, glasses, earrings, watches & bracelets."

    const-string v1, "Melepas semua topi, kacamata, anting, jam tangan & gelang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Randomized Ped Variation"

    const-string v1, "Variasi Ped Diacak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drop Held Entity (Grav)"

    const-string v1, "Lepas Objek Dipegang (Grav)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete Held Entity (Forge)"

    const-string v1, "Hapus Objek Dipegang (Forge)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LB (Hold Obj)"

    const-string v1, "LB (Tahan Objek)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Releases held Gravity Gun entity gently without throwing."

    const-string v1, "Melepaskan objek Gravity Gun perlahan tanpa melontarkannya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Deletes held Forge Gun entity (free LB opens Weapon Wheel)."

    const-string v1, "Menghapus objek Forge Gun yang dipegang (LB bebas tetap membuka Roda Senjata)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Confirm"

    const-string v1, "Konfirmasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static initExtraItemsAndOptions()V
    .locals 4

    const-string v0, "Ammu-Nation (Downtown)"

    const-string v1, "Ammu-Nation (Pusat Kota)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attach / Detach to Player"

    const-string v1, "Tempel / Lepas ke Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Battle Cry"

    const-string v1, "Teriakan Perang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Beeker\'s Garage (Paleto)"

    const-string v1, "Bengkel Beeker\'s (Paleto)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Binco (Vespucci)"

    const-string v1, "Toko Pakaian Binco (Vespucci)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bring Entity to Player"

    const-string v1, "Tarik Objek ke Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst: Alien Disintegrate"

    const-string v1, "Efek: Ledakan Alien"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst: Clown Smoke"

    const-string v1, "Efek: Asap Badut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst: Electric Sparks"

    const-string v1, "Efek: Percikan Listrik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst: Firework Star"

    const-string v1, "Efek: Bintang Kembang Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst: Money Rain"

    const-string v1, "Efek: Hujan Uang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cheer"

    const-string v1, "Sorak Kegirangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clone Selected Entity"

    const-string v1, "Duplikat Objek Terpilih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Curse / Swear"

    const-string v1, "Mengumpat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Brakes"

    const-string v1, "Ganti Rem"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Fender"

    const-string v1, "Ganti Fender"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Horn"

    const-string v1, "Ganti Klakson"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Roll Cage / Frame"

    const-string v1, "Ganti Roll Cage / Rangka"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Suspension"

    const-string v1, "Ganti Suspensi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Transmission"

    const-string v1, "Ganti Transmisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Wheels / Rims"

    const-string v1, "Ganti Velg / Roda"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Diamond Casino Exterior"

    const-string v1, "Luar Kasino Diamond"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Do Push-Ups"

    const-string v1, "Lakukan Push-Up"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Do Sit-Ups"

    const-string v1, "Lakukan Sit-Up"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Do Yoga"

    const-string v1, "Lakukan Yoga"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drink Coffee"

    const-string v1, "Minum Kopi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Entity Opacity / Alpha"

    const-string v1, "Transparansi Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Floyd\'s Apartment"

    const-string v1, "Apartemen Floyd"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin & Lamar Intro"

    const-string v1, "Intro Franklin & Lamar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin\'s Aunt\'s House"

    const-string v1, "Rumah Bibi Franklin"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Franklin\'s House (Vinewood)"

    const-string v1, "Rumah Franklin (Vinewood)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High Altitude Skydive (2500m)"

    const-string v1, "Terjun Payung Tinggi (2500m)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Insult"

    const-string v1, "Menghina"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Looped Particle FX"

    const-string v1, "Efek Partikel Berulang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs (Airport)"

    const-string v1, "Los Santos Customs (Bandara)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs (Burton)"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs (Harmony)"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Los Santos Customs (La Mesa)"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael & Therapist"

    const-string v1, "Michael & Terapis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Michael\'s Mansion"

    const-string v1, "Rumah Mewah Michael"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Paparazzi Camera"

    const-string v1, "Kamera Paparazzi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ponsonbys (Rockford Hills)"

    const-string v1, "Toko Ponsonbys (Rockford Hills)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Prologue: Bank Vault"

    const-string v1, "Prolog: Brankas Bank"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Say Goodbye"

    const-string v1, "Ucapkan Selamat Tinggal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Say Hello"

    const-string v1, "Ucapkan Halo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Say Thanks"

    const-string v1, "Ucapkan Terima Kasih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set Waypoint to Player"

    const-string v1, "Pasang Waypoint di Posisi Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shocked"

    const-string v1, "Terkejut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smoke Cigarette"

    const-string v1, "Hisap Rokok"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Chop (Dog)"

    const-string v1, "Munculkan Chop (Anjing)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Christmas Tree"

    const-string v1, "Munculkan Pohon Natal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Gold Safe"

    const-string v1, "Munculkan Brankas Emas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn SWAT Officer"

    const-string v1, "Munculkan Petugas SWAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Space Alien"

    const-string v1, "Munculkan Alien"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Stunt Tube"

    const-string v1, "Munculkan Tabung Stunt"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stop Active Cutscene"

    const-string v1, "Hentikan Cutscene Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stop Current Scenario"

    const-string v1, "Hentikan Skenario Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Suburban (Hawick)"

    const-string v1, "Toko Suburban (Hawick)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunbathe"

    const-string v1, "Berjemur"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Player to Entity"

    const-string v1, "Teleport Pemain ke Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Up 50m"

    const-string v1, "Teleport Naik 50m"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport to Ground"

    const-string v1, "Teleport ke Tanah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Entity Collision"

    const-string v1, "Tabrakan Fisik Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Entity Gravity"

    const-string v1, "Gravitasi Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Entity Invincible"

    const-string v1, "Objek Kebal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Entity Invisible"

    const-string v1, "Objek Tak Terlihat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trevor Intro (Mr. Philips)"

    const-string v1, "Intro Trevor (Mr. Philips)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Underwater Mystery Hatch"

    const-string v1, "Palka Misterius Bawah Laut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Underwater Sunken UFO"

    const-string v1, "UFO Tenggelam Bawah Laut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Use Binoculars"

    const-string v1, "Gunakan Teropong"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vanilla Unicorn Office"

    const-string v1, "Kantor Vanilla Unicorn"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Welding Torch"

    const-string v1, "Las Listrik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OPEN ALL DOORS"

    const-string v1, "BUKA SEMUA PINTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLOSE ALL DOORS"

    const-string v1, "TUTUP SEMUA PINTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FRONT LEFT"

    const-string v1, "DEPAN KIRI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FRONT RIGHT"

    const-string v1, "DEPAN KANAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REAR LEFT"

    const-string v1, "BELAKANG KIRI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REAR RIGHT"

    const-string v1, "BELAKANG KANAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HOOD"

    const-string v1, "KAP MESIN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TRUNK"

    const-string v1, "BAGASI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DOORS"

    const-string v1, "PINTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PARTS"

    const-string v1, "BAGIAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DETACH MODE: OFF"

    const-string v1, "MODE LEPAS: NONAKTIF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DETACH MODE: ON"

    const-string v1, "MODE LEPAS: AKTIF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FRONT BUMPER"

    const-string v1, "BUMPER DEPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REAR BUMPER"

    const-string v1, "BUMPER BELAKANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WINDOWS DOWN"

    const-string v1, "TURUNKAN KACA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WINDOWS UP"

    const-string v1, "NAIKKAN KACA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SMASH WINDOWS"

    const-string v1, "PECAHKAN KACA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FIX WINDOWS"

    const-string v1, "PERBAIKI KACA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POP WINDSCREEN"

    const-string v1, "LEPAS KACA DEPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CONVERTIBLE ROOF"

    const-string v1, "ATAP LIPAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOCK DOORS"

    const-string v1, "KUNCI PINTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "UNLOCK DOORS"

    const-string v1, "BUKA KUNCI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REPAIR ALL"

    const-string v1, "PERBAIKI SEMUA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ENGINE TOGGLE"

    const-string v1, "MESIN ON/OFF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ENGINE: ON"

    const-string v1, "MESIN: AKTIF"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ENGINE: OFF"

    const-string v1, "MESIN: MATI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EKSTRA KENDARAAN"

    const-string v1, "VEHICLE EXTRAS"

    invoke-static {v1, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HAZARD LIGHTS"

    const-string v2, "LAMPU HAZARD"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter a vehicle first"

    const-string v2, "Masuk ke kendaraan terlebih dahulu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No nearby vehicle found"

    const-string v2, "Tidak ada kendaraan terdekat ditemukan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turn on radio first"

    const-string v2, "Nyalakan radio terlebih dahulu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleported into closest vehicle"

    const-string v2, "Berhasil teleport ke kendaraan terdekat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No active waypoint set"

    const-string v2, "Belum ada waypoint yang dipasang"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No active mission objective"

    const-string v2, "Tidak ada target misi yang aktif"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleported to map waypoint"

    const-string v2, "Berhasil teleport ke waypoint"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleported to mission objective"

    const-string v2, "Berhasil teleport ke target misi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleported 5m forward"

    const-string v2, "Berhasil teleport 5m ke depan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawns vehicles directly at the player\'s current position instead of 5m ahead (ON by default)."

    const-string v2, "Spawn kendaraan tepat di posisi pemain saat ini, bukan 5m di depan (aktif secara default)."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Waiting for Story Mode"

    const-string v2, "Menunggu Mode Cerita siap"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Not supported on this vehicle"

    const-string v2, "Tidak didukung di kendaraan ini"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Aim at an entity first"

    const-string v2, "Bidik objek terlebih dahulu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model unavailable"

    const-string v2, "Model tidak tersedia"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model not available on 1.61.1"

    const-string v2, "Model tidak tersedia di 1.61.1"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model not available on 1.73.0"

    const-string v3, "Model tidak tersedia di 1.73.0"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model not available on Safe 1.61.1"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Visual Doors & Parts Panel"

    const-string v2, "Panel Visual Pintu & Bagian"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "BUMPERS & BODY PARTS"

    const-string v2, "BUMPER & BAGIAN BODI"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WINDOWS & EXTRAS"

    const-string v2, "KACA & EKSTRA"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open All Doors"

    const-string v2, "Buka Semua Pintu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Close All Doors"

    const-string v2, "Tutup Semua Pintu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Front Left Door"

    const-string v2, "Pintu Depan Kiri"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Front Right Door"

    const-string v2, "Pintu Depan Kanan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rear Left Door"

    const-string v2, "Pintu Belakang Kiri"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rear Right Door"

    const-string v2, "Pintu Belakang Kanan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hood"

    const-string v2, "Kap Mesin"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trunk"

    const-string v2, "Bagasi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lock / Unlock Doors"

    const-string v2, "Kunci / Buka Pintu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Break Front Bumper"

    const-string v2, "Lepas Bumper Depan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Break Rear Bumper"

    const-string v2, "Lepas Bumper Belakang"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Front Left Door"

    const-string v2, "Lepas Pintu Depan Kiri"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Front Right Door"

    const-string v2, "Lepas Pintu Depan Kanan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Rear Left Door"

    const-string v2, "Lepas Pintu Belakang Kiri"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Rear Right Door"

    const-string v2, "Lepas Pintu Belakang Kanan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Hood"

    const-string v2, "Lepas Kap Mesin"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach Trunk"

    const-string v2, "Lepas Bagasi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Convertible Roof"

    const-string v2, "Atap Lipat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Vehicle Engine"

    const-string v2, "Nyalakan / Matikan Mesin"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repair & Restore All Parts"

    const-string v2, "Perbaiki & Pulihkan Semua Bagian"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Roll Down All Windows"

    const-string v2, "Turunkan Semua Kaca"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Roll Up All Windows"

    const-string v2, "Naikkan Semua Kaca"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smash All Windows"

    const-string v2, "Pecahkan Semua Kaca"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fix All Windows"

    const-string v2, "Perbaiki Semua Kaca"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pop Out Windscreen"

    const-string v2, "Lepas Kaca Depan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 1"

    const-string v2, "Ekstra 1"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 2"

    const-string v2, "Ekstra 2"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 3"

    const-string v2, "Ekstra 3"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 4"

    const-string v2, "Ekstra 4"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 5"

    const-string v2, "Ekstra 5"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Extra 6"

    const-string v2, "Ekstra 6"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opened All Doors"

    const-string v2, "Semua pintu dibuka"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Closed All Doors"

    const-string v2, "Semua pintu ditutup"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Front Bumper Detached"

    const-string v2, "Bumper depan dilepas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rear Bumper Detached"

    const-string v2, "Bumper belakang dilepas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Repaired"

    const-string v2, "Kendaraan diperbaiki"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Windows Rolled Down"

    const-string v2, "Kaca diturunkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Windows Rolled Up"

    const-string v2, "Kaca dinaikkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Windows Smashed"

    const-string v2, "Kaca dipecahkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Windows Fixed"

    const-string v2, "Kaca diperbaiki"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Windscreen Popped"

    const-string v2, "Kaca depan dilepas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WORLD ACTIONS"

    const-string v2, "AKSI DUNIA"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CONTINUOUS MODES"

    const-string v2, "MODE BERKELANJUTAN"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear Traffic & Peds"

    const-string v2, "Bersihkan Kendaraan & NPC"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Launch Fireworks Burst"

    const-string v2, "Luncurkan Kembang Api"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drop Meteor Strike"

    const-string v2, "Jatuhkan Meteor"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bounce Nearby Vehicles"

    const-string v2, "Lompatkan Kendaraan Terdekat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuous Fireworks"

    const-string v2, "Kembang Api Terus-Menerus"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Continuous Meteors"

    const-string v2, "Hujan Meteor Terus-Menerus"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jump-Around Mode"

    const-string v2, "Mode Kendaraan Melompat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Eliminated Nearby Enemies"

    const-string v2, "Musuh terdekat dilumpuhkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Exploded Nearby Vehicles"

    const-string v2, "Kendaraan terdekat diledakkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Area Cleared"

    const-string v2, "Area dibersihkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fireworks Launched"

    const-string v2, "Kembang api diluncurkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Meteor Strike Triggered"

    const-string v2, "Serangan meteor dipicu"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bounced Nearby Vehicles"

    const-string v2, "Kendaraan terdekat melompat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FITUR TAMBAHAN KENDARAAN"

    invoke-static {v1, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PLAYER EXTRAS"

    const-string v1, "FITUR TAMBAHAN PEMAIN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "QUICK WARDROBE"

    const-string v1, "PAKAIAN CEPAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WEAPON EXTRAS"

    const-string v1, "FITUR TAMBAHAN SENJATA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SPOONER TOUCH CONTROLS"

    const-string v1, "KONTROL SENTUH SPOONER"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MISC & CAMERA EXTRAS"

    const-string v1, "FITUR LAINNYA & KAMERA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PAINT & WHEELS"

    const-string v1, "CAT & VELG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TIME CONTROLS"

    const-string v1, "KONTROL WAKTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "QUICK TELEPORTS & LOCATIONS"

    const-string v1, "TELEPORT CEPAT & LOKASI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "QUICK SPAWN PROPS & ACTORS"

    const-string v1, "SPAWN CEPAT OBJEK & AKTOR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turbo Tuning"

    const-string v1, "Tuning Turbo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Xenon Headlights"

    const-string v1, "Lampu Xenon"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Max Upgrades Applied"

    const-string v2, "Upgrade maksimal diterapkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Cloned"

    const-string v2, "Kendaraan diduplikasi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Flipped Upright"

    const-string v2, "Kendaraan dibalikkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All Tyres Burst"

    const-string v2, "Semua ban dipecahkan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All Tyres Fixed"

    const-string v2, "Semua ban diperbaiki"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All Extra Toggles Reset"

    const-string v2, "Semua fitur tambahan direset"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset All Extra Toggles"

    const-string v2, "Reset Semua Fitur Tambahan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn at Player Position"

    const-string v2, "Spawn di Posisi Pemain"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Make Vehicle Saveable (Garage)"

    const-string v2, "Siapkan Kendaraan Simpan Garasi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle ready to save in garage"

    const-string v2, "Kendaraan siap disimpan di garasi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Doors & Parts Panel"

    const-string v2, "Panel Pintu & Bagian Kendaraan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open visual Vehicle Doors & Parts controller."

    const-string v2, "Buka kontrol visual Pintu & Bagian Kendaraan."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Full LSC upgrades, spoilers, bumpers, neons, paint, tint & plates."

    const-string v2, "Upgrade LSC lengkap, spoiler, bumper, neon, cat, kaca film & plat."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bulletproof"

    const-string v2, "Kebal Peluru"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fireproof"

    const-string v2, "Kebal Api"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Explosion-Proof"

    const-string v2, "Kebal Ledakan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Collision-Proof"

    const-string v2, "Kebal Tabrakan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Melee-Proof"

    const-string v2, "Kebal Pukulan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drown-Proof"

    const-string v2, "Kebal Tenggelam"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Headshot Proof"

    const-string v2, "Kebal Headshot"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tiny Player"

    const-string v2, "Pemain Mini"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze Player Position"

    const-string v2, "Bekukan Posisi Pemain"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scuba & Infinite Breath"

    const-string v2, "Scuba & Napas Tak Terbatas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fast Health Recharge"

    const-string v2, "Pemulihan Darah Cepat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Superman Flight Mode"

    const-string v2, "Mode Terbang Superman"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wetness Level"

    const-string v2, "Tingkat Kebasahan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Give Parachute & Reserve"

    const-string v2, "Berikan Parasut & Cadangan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refill Health & Armor"

    const-string v2, "Isi Penuh Darah & Armor"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Secondary Paint"

    const-string v2, "Cat Sekunder"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pearlescent Tint"

    const-string v2, "Kilau Pearlescent"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wheel Rim Color"

    const-string v2, "Warna Velg"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Paint Finish"

    const-string v2, "Jenis Cat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom RGB Paint"

    const-string v2, "Cat RGB Kustom"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tyre Smoke Color"

    const-string v2, "Warna Asap Ban"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Headlights Mode"

    const-string v2, "Mode Lampu Depan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plate Text Preset"

    const-string v2, "Teks Plat Kustom"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Dirt Level"

    const-string v2, "Tingkat Kotor Kendaraan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Instant Nitro Boost"

    const-string v2, "Dorongan Nitro Instan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Instant Full Brake"

    const-string v2, "Rem Berhenti Seketika"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Rocket Boost"

    const-string v2, "Boost Roket Tak Terbatas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rainbow Neon Underglow"

    const-string v2, "Neon Bawah Pelangi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drift / Low Grip Mode"

    const-string v2, "Mode Drift / Ban Licin"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Heavy Armor & Strong Axles"

    const-string v2, "Armor Berat & As Roda Kuat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch Vehicle Seat"

    const-string v2, "Pindah Kursi Kendaraan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Trigger Vehicle Alarm"

    const-string v2, "Nyalakan Alarm Mobil"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Triggerbot (Auto-Aim Fire)"

    const-string v2, "Triggerbot (Tembak Otomatis)"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bullet Swap (Projectile Gun)"

    const-string v2, "Ganti Proyektil Peluru"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ped & Animal Shooter Gun"

    const-string v2, "Senjata Penembak NPC & Hewan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TriggerFX Impact Gun"

    const-string v2, "Senjata Efek Partikel"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Force Launch Gun"

    const-string v2, "Senjata Pelontar"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Soul-Switch Gun (SP)"

    const-string v2, "Senjata Tukar Tubuh (SP)"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Reserve Ammo"

    const-string v2, "Peluru Cadangan Tak Terbatas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invisible Weapon"

    const-string v2, "Senjata Tak Terlihat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pause In-Game Clock"

    const-string v2, "Jeda Waktu Game"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sync With System Time"

    const-string v2, "Sinkron Waktu Perangkat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World Speed (Slow-Motion)"

    const-string v2, "Kecepatan Dunia (Slow-Mo)"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Traffic Density"

    const-string v2, "Kepadatan Lalu Lintas"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pedestrian Density"

    const-string v2, "Kepadatan Pejalan Kaki"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hide Full HUD & Radar"

    const-string v2, "Sembunyikan Seluruh HUD & Radar"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Expanded Big Minimap"

    const-string v2, "Perbesar Minimap"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Camera View Mode"

    const-string v2, "Mode Sudut Kamera"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cinematic Camera"

    const-string v2, "Kamera Sinematik"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stop Camera Shake"

    const-string v2, "Hentikan Guncangan Kamera"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Max Upgrade Vehicle"

    const-string v2, "Upgrade Maksimal Kendaraan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Spoiler"

    const-string v2, "Ganti Spoiler"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Front Bumper"

    const-string v2, "Ganti Bumper Depan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Rear Bumper"

    const-string v2, "Ganti Bumper Belakang"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Side Skirts"

    const-string v2, "Ganti Side Skirt"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Exhaust"

    const-string v2, "Ganti Knalpot"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Grille"

    const-string v2, "Ganti Grille"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Hood"

    const-string v2, "Ganti Kap Mesin"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Roof"

    const-string v2, "Ganti Atap"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Livery"

    const-string v2, "Ganti Livery"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Turbo"

    const-string v2, "Aktifkan Turbo"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toggle Xenon Headlights"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Xenon Color"

    const-string v1, "Warna Xenon"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Window Tint"

    const-string v1, "Kaca Film"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Primary Paint"

    const-string v1, "Cat Utama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Neon Underglow"

    const-string v1, "Lampu Neon Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wheel Type"

    const-string v1, "Tipe Velg"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bulletproof Tyres"

    const-string v1, "Ban Anti Peluru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Plate Style"

    const-string v1, "Gaya Plat Nomor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clone Vehicle"

    const-string v1, "Duplikat Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flip Upright"

    const-string v1, "Balikkan Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Interior Light"

    const-string v1, "Lampu Kabin"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Siren"

    const-string v1, "Sirene Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turn Signals"

    const-string v1, "Lampu Sein"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Burst All Tyres"

    const-string v1, "Pecahkan Semua Ban"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fix All Tyres"

    const-string v1, "Perbaiki Semua Ban"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Torque Multiplier"

    const-string v1, "Pengali Torsi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top Speed Boost"

    const-string v1, "Tambahan Kecepatan Maks"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Fly (Touch Controls)"

    const-string v1, "Terbang Kendaraan (Kontrol Sentuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FreeCam (Touch Controls)"

    const-string v1, "FreeCam (Kontrol Sentuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No-Clip Air Walk (Touch Controls)"

    const-string v1, "No-Clip Terbang (Kontrol Sentuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player Mood"

    const-string v1, "Ekspresi Wajah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Walking Style"

    const-string v1, "Gaya Berjalan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Night Vision"

    const-string v1, "Penglihatan Malam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Thermal Vision"

    const-string v1, "Penglihatan Termal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Screen Filter (Timecycle)"

    const-string v1, "Filter Layar (Timecycle)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hair / Head"

    const-string v1, "Rambut / Kepala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Torso / Arms"

    const-string v1, "Lengan / Tubuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Legs / Pants"

    const-string v1, "Celana"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shoes"

    const-string v1, "Sepatu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tops / Jacket"

    const-string v1, "Baju / Jaket"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hat"

    const-string v1, "Topi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Glasses"

    const-string v1, "Kacamata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Hair / Head"

    const-string v1, "Ganti Rambut / Kepala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Torso / Arms"

    const-string v1, "Ganti Lengan / Tubuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Legs / Pants"

    const-string v1, "Ganti Celana"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Shoes"

    const-string v1, "Ganti Sepatu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Tops / Jacket"

    const-string v1, "Ganti Baju / Jaket"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Hat"

    const-string v1, "Ganti Topi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cycle Glasses"

    const-string v1, "Ganti Kacamata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Randomize Outfit"

    const-string v1, "Acak Pakaian"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset Default Outfit"

    const-string v1, "Reset Pakaian Bawaan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clean & Dry Player"

    const-string v1, "Bersihkan Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ghost Rider Mode"

    const-string v1, "Mode Ghost Rider"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Super Swim"

    const-string v1, "Renang Super"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ragdoll Now"

    const-string v1, "Jatuh Ragdoll"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Suicide"

    const-string v1, "Bunuh Diri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add $100,000 Cash (SP)"

    const-string v1, "Tambah Uang $100.000 (SP)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add $1,000,000 Cash (SP)"

    const-string v1, "Tambah Uang $1.000.000 (SP)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gravity Gun (Touch HUD)"

    const-string v1, "Senjata Gravitasi (HUD Sentuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Forge Gun (Touch HUD)"

    const-string v1, "Senjata Forge (HUD Sentuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Magnet Gun"

    const-string v1, "Senjata Magnet"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Shooter Gun"

    const-string v1, "Senjata Penembak Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ped Revival Gun"

    const-string v1, "Senjata Penghidup NPC"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Kaboom Impact Gun"

    const-string v1, "Senjata Peluru Ledakan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "One-Hit Kill"

    const-string v1, "Sekali Tembak Mati"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Kill Nearby Enemies"

    const-string v1, "Otomatis Bunuh Musuh Dekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Remove All Weapons"

    const-string v1, "Hapus Semua Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon Tint"

    const-string v1, "Warna Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Attach All Weapon Mods"

    const-string v1, "Pasang Semua Aksesoris Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spooner Touch Controller"

    const-string v1, "Kontrol Sentuh Spooner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spooner Mode (FreeCam)"

    const-string v1, "Mode Spooner (FreeCam)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Stunt Ramp"

    const-string v1, "Munculkan Ramp Stunt"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Shipping Container"

    const-string v1, "Munculkan Kontainer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Explosive Barrel"

    const-string v1, "Munculkan Barel Peledak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Alien UFO"

    const-string v1, "Munculkan UFO Alien"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select Entity In Front"

    const-string v1, "Pilih Objek Di Depan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze / Unfreeze Entity"

    const-string v1, "Bekukan / Cairkan Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drop Entity to Ground"

    const-string v1, "Jatuhkan Objek ke Tanah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete Selected Entity"

    const-string v1, "Hapus Objek Terpilih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete All Spawned"

    const-string v1, "Hapus Semua Objek Dibuat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "North Yankton"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "USS Luxington Carrier"

    const-string v1, "Kapal Induk USS Luxington"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Super Yacht"

    const-string v1, "Kapal Pesiar Super"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cluckin\' Bell Factory"

    const-string v1, "Pabrik Cluckin\' Bell"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vangelico Jewelry Store"

    const-string v1, "Toko Perhiasan Vangelico"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pillbox Hill Hospital"

    const-string v1, "Rumah Sakit Pillbox Hill"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Coroner Morgue"

    const-string v1, "Kamar Mayat Coroner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lifeinvader Office"

    const-string v1, "Kantor Lifeinvader"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cargo Ship"

    const-string v1, "Kapal Kargo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cloud Hat Style"

    const-string v1, "Gaya Awan Langit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EMP Blackout Mode"

    const-string v1, "Mode Pemadaman EMP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pedestrian Riot Mode"

    const-string v1, "Mode Kerusuhan Warga"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze Nearby Peds"

    const-string v1, "Bekukan NPC Terdekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Kill Nearby Enemies"

    const-string v1, "Bunuh Musuh Terdekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Explode Nearby Vehicles"

    const-string v1, "Ledakkan Kendaraan Terdekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fireworks Show"

    const-string v1, "Pertunjukan Kembang Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Meteor Shower"

    const-string v1, "Hujan Meteor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jump-Around Vehicles"

    const-string v1, "Kendaraan Melompat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mobile Radio"

    const-string v1, "Radio Portabel"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Skip Radio Track"

    const-string v1, "Lewati Lagu Radio"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hide Radar / Minimap"

    const-string v1, "Sembunyikan Radar / Minimap"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stop Cutscene"

    const-string v1, "Hentikan Cutscene"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fake Wanted Level"

    const-string v1, "Level Bintang Palsu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Live Aspect Ratio"

    const-string v1, "Rasio Aspek Langsung"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FREECAM"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NO-CLIP"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VEH FLY"

    const-string v1, "TERBANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SPOONER"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAVITY GUN"

    const-string v2, "GRAVITASI"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FORGE GUN"

    const-string v2, "FORGE"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FLY"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "STEER"

    const-string v1, "ARAH"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MOVE"

    const-string v1, "GERAK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOOK"

    const-string v1, "LIHAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ROTATE"

    const-string v1, "PUTAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "UP"

    const-string v1, "NAIK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DOWN"

    const-string v1, "TURUN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NEAR"

    const-string v1, "DEKAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FAR"

    const-string v1, "JAUH"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TP HERE"

    const-string v1, "TP SINI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAB"

    const-string v1, "AMBIL"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAB / CARRY"

    const-string v1, "AMBIL / BAWA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SELECT"

    const-string v1, "PILIH"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CAM"

    const-string v1, "KAMERA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OBJ"

    const-string v1, "OBJEK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MENU"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Swipe screen to look"

    const-string v1, "Geser layar untuk arahkan kamera"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAB / DROP"

    const-string v1, "AMBIL / LEPAS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PICK / DROP"

    const-string v1, "PILIH / LEPAS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "THROW"

    const-string v1, "LEMPAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SNAP"

    const-string v2, "TANAH"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOCK"

    const-string v2, "KUNCI"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DEL"

    const-string v2, "HAPUS"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LAUNCH"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PULL"

    const-string v1, "TARIK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PUSH"

    const-string v1, "DORONG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FREEZE"

    const-string v1, "BEKU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DROP"

    const-string v1, "LEPAS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLONE"

    const-string v1, "DUPLIKAT"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FLIP"

    const-string v1, "BALIK"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EXIT"

    const-string v1, "KELUAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MENU NAVIGATION"

    const-string v1, "NAVIGASI MENU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FREECAM / NO-CLIP / VEH FLY"

    const-string v1, "FREECAM / NO-CLIP / TERBANG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OBJECT SPOONER"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAVITY GUN & FORGE GUN"

    const-string v1, "SENJATA GRAVITASI & FORGE"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open / Close Menu"

    const-string v1, "Buka / Tutup Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Move Selection"

    const-string v1, "Pindah Pilihan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select / Toggle"

    const-string v1, "Pilih / Aktifkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Back / Close"

    const-string v1, "Kembali / Tutup"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch Category Tabs"

    const-string v1, "Ganti Tab Kategori"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fast Scroll (5 Rows)"

    const-string v1, "Gulir Cepat (5 Baris)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pin / Unpin Favourite"

    const-string v1, "Sematkan / Hapus Favorit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Peek Through Overlay"

    const-string v1, "Intip Layar Game"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Move / Fly Direction"

    const-string v1, "Arah Gerak / Terbang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Look / Pitch & Yaw"

    const-string v1, "Lihat / Sudut Arah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ascend / Descend"

    const-string v1, "Naik / Turun"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slower / Faster Speed"

    const-string v1, "Pelan / Cepat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Here (FreeCam)"

    const-string v1, "Teleport ke Sini (FreeCam)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Exit Active Mode"

    const-string v1, "Keluar Mode Aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switch Cam / Object Mode"

    const-string v1, "Ganti Mode Kamera / Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Switches between flying Spooner FreeCam (CAM) and precision entity movement (OBJ)."

    const-string v1, "Berpindah antara terbang FreeCam Spooner (KAMERA) dan geser/putar objek presisi (OBJEK)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grabs/carries aimed entity in CAM mode or selects entity in OBJ mode."

    const-string v1, "Ambil/bawa objek bidikan di mode KAMERA atau pilih objek di mode OBJEK."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Detach camera and explore freely: swipe screen to look + touch Move/Altitude/TP controls."

    const-string v1, "Lepas kamera untuk menjelajah bebas: geser layar untuk melihat + kontrol sentuh Gerak/Tinggi/TP."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menyoo-style Spooner FreeCam with crosshair: swipe screen to look, grab/carry, switch CAM/OBJ, clone, lock & delete."

    const-string v1, "FreeCam Spooner ala Menyoo dengan bidikan: geser layar untuk melihat, ambil/bawa objek, ganti KAMERA/OBJEK, duplikat, kunci & hapus."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grab / Select Entity"

    const-string v1, "Ambil / Pilih Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Move / Rotate Entity"

    const-string v1, "Geser / Putar Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Roll Left / Right"

    const-string v1, "Miring Kiri / Kanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clone / Lock Freeze"

    const-string v1, "Duplikat / Bekukan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grab / Pick / Drop"

    const-string v1, "Ambil / Lepas Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Throw (Grav) / Snap (Forge)"

    const-string v1, "Lempar (Grav) / Tanah (Forge)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freeze in Mid-Air (Forge)"

    const-string v1, "Bekukan di Udara (Forge)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Push Further / Pull Closer"

    const-string v1, "Dorong Jauh / Tarik Dekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rotate Held Entity (Forge)"

    const-string v1, "Putar Objek (Forge)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad Trigger Set"

    const-string v1, "Pengaturan Pemicu Gamepad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad Support"

    const-string v1, "Dukungan Gamepad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Open / Close Menu Trigger"

    const-string v1, "Pemicu Buka / Tutup Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Function Trigger Slots (1-8)"

    const-string v1, "Slot Pemicu Fungsi (1-8)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Block Game Input in Menu"

    const-string v1, "Blokir Input Game di Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Left Stick Menu Navigation"

    const-string v1, "Navigasi Menu Analog Kiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad FreeCam / Fly / Spooner"

    const-string v1, "Gamepad FreeCam / Terbang / Spooner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset Gamepad Trigger Defaults"

    const-string v1, "Reset Bawaan Pemicu Gamepad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad triggers reset to defaults"

    const-string v1, "Pemicu gamepad dikembalikan ke bawaan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Same input as Open/Close Menu trigger"

    const-string v1, "Input sama dengan pemicu Buka/Tutup Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Note: LB + D-Pad conflicts with GTA V Weapon Wheel"

    const-string v1, "Catatan: LB + D-Pad bentrok dengan Roda Senjata GTA V"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pinned to Favourites"

    const-string v1, "Disematkan ke Favorit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Removed from Favourites"

    const-string v1, "Dihapus dari Favorit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Controller mode exited"

    const-string v1, "Mode kontroler ditutup"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Feature unavailable"

    const-string v1, "Fitur tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad/Stick: Move | A: OK | B: Back | LB/RB: Tabs | LT/RT: Page | X: Fav | Y: Peek"

    const-string v1, "D-Pad/Stick: Gerak | A: Pilih | B: Kembali | LB/RB: Tab | LT/RT: Halaman | X: Fav | Y: Intip"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Left Stick"

    const-string v1, "Analog Kiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Right Stick"

    const-string v1, "Analog Kanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad / L-Stick"

    const-string v1, "D-Pad / Analog Kiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D-Pad Up / Down"

    const-string v1, "D-Pad Atas / Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "L-Stick / R-Stick"

    const-string v1, "Analog Kiri / Kanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disabled"

    const-string v1, "Nonaktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "None"

    const-string v1, "Tidak Ada"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stock"

    const-string v1, "Standar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "0% Ghost"

    const-string v1, "0% Transparan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "100% Solid"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Morning"

    const-string v1, "Pagi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Noon"

    const-string v1, "Siang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Afternoon"

    const-string v1, "Sore"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Night"

    const-string v1, "Malam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PRESETS"

    const-string v1, "PRESET WAKTU"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunrise (06:00)"

    const-string v1, "Matahari Terbit (06:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Noon (12:00)"

    const-string v1, "Siang (12:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunset (19:00)"

    const-string v1, "Matahari Terbenam (19:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Night (23:00)"

    const-string v1, "Malam (23:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set in-game hour (0-23)."

    const-string v1, "Atur jam di dalam game (0-23)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set in-game minute (0-59)."

    const-string v1, "Atur menit di dalam game (0-59)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets in-game time to 06:00 (Sunrise / Morning)."

    const-string v1, "Mengatur waktu game ke 06:00 (Matahari Terbit / Pagi)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets in-game time to 12:00 (Noon / Midday)."

    const-string v1, "Mengatur waktu game ke 12:00 (Siang)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets in-game time to 19:00 (Sunset / Evening)."

    const-string v1, "Mengatur waktu game ke 19:00 (Matahari Terbenam / Sore)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sets in-game time to 23:00 (Night / Midnight)."

    const-string v1, "Mengatur waktu game ke 23:00 (Malam)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time set to Sunrise (06:00)"

    const-string v1, "Waktu diatur ke Matahari Terbit (06:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time set to Noon (12:00)"

    const-string v1, "Waktu diatur ke Siang (12:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time set to Sunset (19:00)"

    const-string v1, "Waktu diatur ke Matahari Terbenam (19:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time set to Night (23:00)"

    const-string v1, "Waktu diatur ke Malam (23:00)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Browse installed character & skin dlc.rpf mods."

    const-string v1, "Telusuri folder dlc.rpf mod skin & model karakter tambahan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scanning dlc.rpf mods..."

    const-string v1, "Memindai mod dlc.rpf..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Looking for installed character & skin dlc.rpf folders."

    const-string v1, "Mencari folder dlc.rpf mod skin & model karakter terpasang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No character/skin dlc.rpf mods found"

    const-string v1, "Tidak ada mod dlc.rpf karakter/skin ditemukan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Install character or skin dlc.rpf mods via Launcher Mods Manager or mods/ folder."

    const-string v1, "Instal mod karakter atau skin dlc.rpf lewat Mods Manager Launcher atau folder mods/."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "character models"

    const-string v1, "model karakter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Apply character model from"

    const-string v1, "Terapkan model karakter dari"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refresh Mod List"

    const-string v1, "Muat Ulang Daftar Mods"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refresh Mods List"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rescan dlc.rpf folders for newly installed character & skin mods."

    const-string v1, "Pindai ulang folder dlc.rpf untuk mod karakter & skin yang baru dipasang."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Always On"

    const-string v1, "Selalu Nyala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High Beams"

    const-string v1, "Lampu Jauh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Aiming"

    const-string v1, "Membidik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Angry"

    const-string v1, "Marah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Happy"

    const-string v1, "Senang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Injured"

    const-string v1, "Terluka"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stressed"

    const-string v1, "Stres"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sulking"

    const-string v1, "Cemberut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drunk"

    const-string v1, "Mabuk"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fat"

    const-string v1, "Gemuk"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Female"

    const-string v1, "Wanita"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gangster"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hobo"

    const-string v1, "Gelandangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Swagger"

    const-string v1, "Santai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tough Guy"

    const-string v1, "Gagah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Analogue"

    const-string v1, "Analog"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Digital"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ExtraSunny"

    const-string v1, "Sangat Cerah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear"

    const-string v1, "Cerah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clouds"

    const-string v1, "Berawan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smog"

    const-string v1, "Kabut Asap"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Foggy"

    const-string v1, "Berkabut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Overcast"

    const-string v1, "Mendung"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rain"

    const-string v1, "Hujan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Thunder"

    const-string v1, "Badai Petir"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clearing"

    const-string v1, "Reda"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snow"

    const-string v1, "Salju"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blizzard"

    const-string v1, "Badai Salju"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Xmas"

    const-string v1, "Salju Natal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Halloween"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lower (Moon)"

    const-string v1, "Rendah (Bulan)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Zero"

    const-string v1, "Nol (Melayang)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Push Out"

    const-string v1, "Dorong Keluar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Destroy"

    const-string v1, "Hancurkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fix Only"

    const-string v1, "Perbaiki Saja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wash Only"

    const-string v1, "Cuci Saja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap"

    const-string v1, "Ketuk"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hold"

    const-string v1, "Tahan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Left"

    const-string v1, "Kiri"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Right"

    const-string v1, "Kanan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hazards"

    const-string v1, "Hazard"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top Right"

    const-string v1, "Kanan Atas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top Left"

    const-string v1, "Kiri Atas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bottom Left"

    const-string v1, "Kiri Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bottom Right"

    const-string v1, "Kanan Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bottom Sheet"

    const-string v1, "Panel Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Full Panel"

    const-string v1, "Panel Penuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Circle"

    const-string v1, "Lingkaran"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rounded"

    const-string v1, "Membulat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pill"

    const-string v1, "Kapsul"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Square"

    const-string v1, "Kotak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flat"

    const-string v1, "Datar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Outlined"

    const-string v1, "Garis Tepi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Filled"

    const-string v1, "Penuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drill-Down"

    const-string v1, "Submenu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accordion"

    const-string v1, "Akordeon"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Third Person Near"

    const-string v1, "Orang Ketiga Dekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Third Person Mid"

    const-string v1, "Orang Ketiga Sedang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Third Person Far"

    const-string v1, "Orang Ketiga Jauh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "First Person"

    const-string v1, "Orang Pertama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear Custom RGB"

    const-string v1, "Hapus RGB Kustom"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Black"

    const-string v1, "Hitam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "White"

    const-string v1, "Putih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Red"

    const-string v1, "Merah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blue"

    const-string v1, "Biru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Green"

    const-string v1, "Hijau"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yellow"

    const-string v1, "Kuning"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Orange"

    const-string v1, "Oranye"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Purple"

    const-string v1, "Ungu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pink"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cyan"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gold"

    const-string v1, "Emas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Platinum"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Chrome"

    const-string v1, "Krom"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Matte"

    const-string v1, "Doff (Matte)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Metal"

    const-string v1, "Logam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Metallic"

    const-string v1, "Metalik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pearl"

    const-string v1, "Mutiara"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Graphite"

    const-string v1, "Grafit"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pure Black"

    const-string v1, "Hitam Pekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pure White"

    const-string v1, "Putih Murni"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Matte Black"

    const-string v1, "Hitam Doff"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Metallic Black"

    const-string v1, "Hitam Metalik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stealth Black"

    const-string v1, "Hitam Siluman"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ice White"

    const-string v1, "Putih Es"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ice Cyan"

    const-string v1, "Sian Es"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Electric Blue"

    const-string v1, "Biru Elektrik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Midnight Blue"

    const-string v1, "Biru Tengah Malam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ultra Blue"

    const-string v1, "Biru Ultra"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Midnight Violet"

    const-string v1, "Ungu Tengah Malam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Schafter Purple"

    const-string v1, "Ungu Schafter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Crimson Red"

    const-string v1, "Merah Krimson"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Formula Red"

    const-string v1, "Merah Formula"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Torino Red"

    const-string v1, "Merah Torino"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bright Green"

    const-string v1, "Hijau Terang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lime Green"

    const-string v1, "Hijau Limau"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mint Green"

    const-string v1, "Hijau Mint"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Neon Green"

    const-string v1, "Hijau Neon"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Toxic Green"

    const-string v1, "Hijau Toksik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Candy Pink"

    const-string v1, "Merah Muda Permen"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hot Pink"

    const-string v1, "Merah Muda Cerah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Pony Pink"

    const-string v1, "Merah Muda Poni"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Race Yellow"

    const-string v1, "Kuning Balap"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunrise Orange"

    const-string v1, "Oranye Senja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunset Gold"

    const-string v1, "Emas Senja"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Brushed Gold"

    const-string v1, "Emas Sikat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blacklight"

    const-string v1, "Sinar UV"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Light Smoke"

    const-string v1, "Gelap Tipis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dark Smoke"

    const-string v1, "Gelap Pekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Limo"

    const-string v1, "Gelap Limo"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blue/White 1"

    const-string v1, "Biru/Putih 1"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blue/White 2"

    const-string v1, "Biru/Putih 2"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blue/White 3"

    const-string v1, "Biru/Putih 3"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yellow/Black"

    const-string v1, "Kuning/Hitam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Yellow/Blue"

    const-string v1, "Kuning/Biru"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Army"

    const-string v1, "Militer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Business"

    const-string v1, "Bisnis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High End"

    const-string v1, "Mewah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lowrider"

    const-string v1, "Lowrider"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Offroad"

    const-string v1, "Offroad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sport"

    const-string v1, "Sport"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tuner"

    const-string v1, "Tuner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bike"

    const-string v1, "Motor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Alien Energy"

    const-string v1, "Energi Alien"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Alien Plasma"

    const-string v1, "Plasma Alien"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clown Burst"

    const-string v1, "Asap Badut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Electric Sparks"

    const-string v1, "Percikan Listrik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fire"

    const-string v1, "Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Firework"

    const-string v1, "Kembang Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Firework Stars"

    const-string v1, "Bintang Kembang Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fireworks"

    const-string v1, "Kembang Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flare"

    const-string v1, "Suar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Golden Shower"

    const-string v1, "Hujan Emas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Grenade"

    const-string v1, "Granat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Molotov"

    const-string v1, "Molotov"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Money Rain"

    const-string v1, "Hujan Uang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RPG Rocket"

    const-string v1, "Roket RPG"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Railgun"

    const-string v1, "Railgun"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snowball"

    const-string v1, "Bola Salju"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Water Splash"

    const-string v1, "Percikan Air"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clear 01"

    const-string v1, "Cerah 01"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cloudy 01"

    const-string v1, "Berawan 01"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Snowy 01"

    const-string v1, "Bersalju 01"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stormy 01"

    const-string v1, "Badai 01"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Altostratus"

    const-string v1, "Awan Altostratus"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cirrus"

    const-string v1, "Awan Cirrus"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Contrails"

    const-string v1, "Jejak Pesawat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Horizon"

    const-string v1, "Cakrawala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Nimbus"

    const-string v1, "Awan Nimbus"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Puffs"

    const-string v1, "Awan Gumpal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wispy"

    const-string v1, "Awan Tipis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "God Mode"

    const-string v1, "Mode Kebal (God Mode)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Heal & Full Armor"

    const-string v1, "Pulihkan Darah & Armor Penuh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Horn Boost"

    const-string v1, "Boost Klakson"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Infinite Clip"

    const-string v1, "Magazin Tak Terbatas"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Max Ammo"

    const-string v1, "Peluru Maksimal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player Invisibility"

    const-string v1, "Pemain Tak Terlihat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Rainbow Vehicle"

    const-string v1, "Kendaraan Pelangi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Repair & Wash Vehicle"

    const-string v1, "Perbaiki & Cuci Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Forward"

    const-string v1, "Teleport Maju"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport to Closest Vehicle"

    const-string v1, "Teleport ke Kendaraan Terdekat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport to Waypoint"

    const-string v1, "Teleport ke Waypoint"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle God Mode"

    const-string v1, "Kendaraan Kebal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Super Jump"

    const-string v1, "Lompatan Super Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Dark"

    const-string v1, "Gelap"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Light"

    const-string v1, "Terang"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ocean"

    const-string v1, "Samudra"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Forest"

    const-string v1, "Hutan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ember"

    const-string v1, "Bara Api"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High Contrast"

    const-string v1, "Kontras Tinggi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Midnight Cyan"

    const-string v1, "Midnight Cyan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Obsidian"

    const-string v1, "Obsidian"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Arctic"

    const-string v1, "Arctic"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Emerald"

    const-string v1, "Emerald"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Violet Pulse"

    const-string v1, "Violet Pulse"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Monochrome"

    const-string v1, "Monochrome"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Search features..."

    const-string v1, "Cari fitur..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No active cheats right now"

    const-string v1, "Tidak ada cheat aktif saat ini"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All active cheats disabled"

    const-string v1, "Semua cheat aktif dimatikan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Theme reset to Midnight Cyan default"

    const-string v1, "Tema direset ke bawaan Midnight Cyan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Imported"

    const-string v1, "Diimpor"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static initGeneralAndMenus()V
    .locals 5

    const-string v0, "Settings"

    const-string v1, "Pengaturan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SETTINGS"

    const-string v1, "PENGATURAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Benchmark Runs"

    const-string v1, "Hasil Benchmark"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Mods"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MODS"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Story Mode"

    const-string v1, "Mode Cerita"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "STORY MODE"

    const-string v1, "MODE CERITA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play"

    const-string v1, "Main"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PLAY"

    const-string v2, "MAIN"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play Story"

    const-string v2, "Mainkan Cerita"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tools"

    const-string v2, "Alat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TOOLS"

    const-string v2, "ALAT"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Language"

    const-string v2, "Bahasa"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LANGUAGE"

    const-string v2, "BAHASA"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "English"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Indonesian"

    const-string v2, "Bahasa Indonesia"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GAME LOCATION"

    const-string v2, "LOKASI GAME"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Game Location"

    const-string v2, "Lokasi Game"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DISPLAY"

    const-string v2, "TAMPILAN"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Display"

    const-string v2, "Tampilan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RESOLUTION"

    const-string v2, "RESOLUSI"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Resolution"

    const-string v2, "Resolusi"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CUSTOM RESOLUTION"

    const-string v2, "RESOLUSI KUSTOM"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom Resolution"

    const-string v2, "Resolusi Kustom"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CUSTOM RATIO"

    const-string v2, "RASIO KUSTOM"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom Ratio"

    const-string v2, "Rasio Kustom"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VSYNC"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TARGET FPS"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRAPHICS"

    const-string v2, "GRAFIS"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "QUALITY"

    const-string v2, "KUALITAS"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DEFAULT"

    const-string v2, "BAWAAN"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Default"

    const-string v2, "Bawaan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NATIVE"

    const-string v2, "ASLI"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTO"

    const-string v2, "OTOMATIS"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto"

    const-string v2, "Otomatis"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ON"

    const-string v2, "AKTIF"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OFF"

    const-string v2, "NONAKTIF"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "On"

    const-string v2, "Aktif"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Off"

    const-string v3, "Nonaktif"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOW"

    const-string v3, "RENDAH"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Low"

    const-string v3, "Rendah"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NORMAL"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Normal"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HIGH"

    const-string v3, "TINGGI"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "High"

    const-string v4, "Tinggi"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VERY HIGH"

    const-string v4, "SANGAT TINGGI"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ULTRA"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CUSTOM"

    const-string v4, "KUSTOM"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom"

    const-string v4, "Kustom"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SHADOWS"

    const-string v4, "BAYANGAN"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TEXTURES"

    const-string v4, "TEKSTUR"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SHADER QUALITY"

    const-string v4, "KUALITAS SHADER"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REFLECTIONS"

    const-string v4, "REFLEKSI"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WATER"

    const-string v4, "AIR"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PARTICLES"

    const-string v4, "PARTIKEL"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GRASS"

    const-string v4, "RUMPUT"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POST FX"

    const-string v4, "EFEK PASCA"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AMBIENT OCCLUSION"

    const-string v4, "OKLUSI AMBIEN"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "TESSELLATION"

    const-string v4, "TESELASI"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DISTANCE SCALING"

    const-string v4, "JARAK PANDANG"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POPULATION DENSITY"

    const-string v4, "KEPADATAN POPULASI"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POPULATION VARIETY"

    const-string v4, "VARIASI PENDUDUK"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUDIO"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CONTROLS"

    const-string v4, "KONTROL"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ADVANCED"

    const-string v4, "LANJUTAN"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DIAGNOSTICS"

    const-string v4, "DIAGNOSTIK"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VULKAN DRIVER"

    const-string v4, "DRIVER VULKAN"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLEAR SHADER CACHE"

    const-string v4, "BERSIHKAN CACHE SHADER"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GAME DATA VERSION"

    const-string v4, "VERSI DATA GAME"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Game data version"

    const-string v4, "Versi data game"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-detects GTA V data build (1.61.1 or 1.73.0). Override manually only if custom mods interfere with detection."

    const-string v4, "Deteksi otomatis build data GTA V (1.61.1 atau 1.73.0). Ubah manual hanya jika mod kustom mengganggu deteksi."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model still loading, try Refresh again"

    const-string v4, "Model masih dimuat, coba Segarkan lagi"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RESET DEFAULTS"

    const-string v4, "ATUR ULANG BAWAAN"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset to Default"

    const-string v4, "Atur Ulang Bawaan"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Set Width & Length"

    const-string v4, "Atur Lebar & Panjang"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SET WIDTH & LENGTH"

    const-string v4, "ATUR LEBAR & PANJANG"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Width"

    const-string v4, "Lebar Menu"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Length"

    const-string v4, "Panjang Menu"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset Width & Length"

    const-string v4, "Reset Lebar & Panjang"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Adjust Trainer menu width and length using arrows or direct numeric input."

    const-string v4, "Atur lebar dan panjang menu Trainer memakai panah atau ketik angka langsung."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Use arrows (-/+5%) or tap value to type exact width (20% - 100%)."

    const-string v4, "Gunakan panah (-/+5%) atau ketuk nilai untuk mengetik lebar (20% - 100%)."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Use arrows (-/+5%) or tap value to type exact length (20% - 100%)."

    const-string v4, "Gunakan panah (-/+5%) atau ketuk nilai untuk mengetik panjang (20% - 100%)."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restore automatic menu width and height for the current screen."

    const-string v4, "Kembalikan lebar dan tinggi menu otomatis sesuai layar saat ini."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Width & length reset to default"

    const-string v4, "Lebar & panjang direset ke bawaan"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "14dp minimalist rounded default (0dp for sharp classic corners; up to 24dp)."

    const-string v4, "Bawaan membulat minimalis 14dp (0dp sudut tajam klasik; hingga 24dp)."

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WIDTH"

    const-string v4, "LEBAR"

    invoke-static {v0, v4}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HEIGHT"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lock aspect ratio"

    const-string v3, "Kunci rasio aspek"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "APPLY"

    const-string v3, "TERAPKAN"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Apply"

    const-string v3, "Terapkan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CANCEL"

    const-string v3, "BATAL"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cancel"

    const-string v3, "Batal"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLOSE"

    const-string v3, "TUTUP"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Close"

    const-string v3, "Tutup"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RESET"

    const-string v3, "ATUR ULANG"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Reset"

    const-string v3, "Atur Ulang"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE"

    const-string v3, "SIMPAN"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save"

    const-string v3, "Simpan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DELETE"

    const-string v3, "HAPUS"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete"

    const-string v3, "Hapus"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "BACK"

    const-string v3, "KEMBALI"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Back"

    const-string v3, "Kembali"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SELECT"

    const-string v3, "PILIH"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Select"

    const-string v3, "Pilih"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "REFRESH"

    const-string v3, "SEGAR-ULANG"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Refresh"

    const-string v3, "Segarkan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RUN"

    const-string v3, "JALAN"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "RUN\u2026"

    const-string v3, "JALAN\u2026"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "OK"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ADD"

    const-string v3, "TAMBAH"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Screen Aspect Ratio"

    const-string v3, "Rasio Aspek Layar"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Choose a preset or enter a custom width:height ratio (e.g. 16:9)."

    const-string v3, "Pilih preset atau masukkan rasio lebar:tinggi kustom (mis. 16:9)."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto (Device Native)"

    const-string v3, "Otomatis (Bawaan Perangkat)"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom W : H"

    const-string v3, "Kustom L : T"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invalid ratio (use positive numbers like 16:9)"

    const-string v3, "Rasio tidak valid (gunakan angka positif seperti 16:9)"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "INSTALL"

    const-string v3, "PASANG"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ADDED MODS"

    const-string v3, "MOD TERPASANG"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MORE"

    const-string v3, "LAINNYA"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Game folder"

    const-string v3, "Folder game"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE DATA"

    const-string v3, "DATA SIMPANAN"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save Manager"

    const-string v3, "Pengelola Save"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE MANAGER"

    const-string v3, "PENGELOLA SAVE"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage save locations, select save to load, or start new game"

    const-string v3, "Kelola lokasi save, pilih file save, atau mulai game baru"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save Location"

    const-string v3, "Lokasi Save"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Change Folder"

    const-string v3, "Ubah Folder"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Use Default"

    const-string v3, "Gunakan Bawaan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Start New Game"

    const-string v3, "Mulai Game Baru"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restore Backup"

    const-string v3, "Pulihkan Cadangan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Load This Save"

    const-string v3, "Muat Save Ini"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ACTIVE / NEXT TO LOAD"

    const-string v3, "AKTIF / AKAN DIMUAT"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AUTOSAVE"

    const-string v3, "SIMPAN OTOMATIS"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slot"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No save files found in this folder."

    const-string v3, "Tidak ada file save di folder ini."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Start a new game or switch to a folder containing SGTA5 save files."

    const-string v3, "Mulai game baru atau pilih folder yang berisi file save SGTA5."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Start New Game?"

    const-string v3, "Mulai Game Baru?"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Active saves will be safely backed up before clearing slots so GTA V starts a fresh Prologue."

    const-string v3, "Save aktif akan dicadangkan terlebih dahulu sebelum mengosongkan slot agar GTA V memulai Prolog baru."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected save will load on next launch."

    const-string v3, "Save terpilih akan dimuat saat game dijalankan."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Backed up saves and prepared New Game."

    const-string v3, "Save dicadangkan dan Game Baru siap dijalankan."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No backups available yet."

    const-string v3, "Belum ada cadangan tersimpan."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Restore this backup?"

    const-string v3, "Pulihkan cadangan ini?"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Backup restored successfully."

    const-string v3, "Cadangan berhasil dipulihkan."

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter Save Folder Path"

    const-string v3, "Masukkan Lokasi Folder Save"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Progress"

    const-string v3, "Progres"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Verified"

    const-string v3, "Terverifikasi"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Checksum Warning"

    const-string v3, "Peringatan Checksum"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All"

    const-string v3, "Semua"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\u2605 Favs"

    const-string v3, "\u2605 Favorit"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Favs"

    const-string v3, "Favorit"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Favourites"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Active"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Active Cheats"

    const-string v2, "Cheat Aktif"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Recent"

    const-string v2, "Riwayat"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Recents"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Disable All Active Cheats"

    const-string v2, "Matikan Semua Cheat Aktif"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Turn off every currently active cheat toggle at once."

    const-string v2, "Matikan seluruh toggle cheat yang sedang aktif sekaligus."

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No active cheats right now"

    const-string v2, "Belum ada cheat yang aktif saat ini"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "All active cheats disabled"

    const-string v2, "Semua cheat aktif dimatikan"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap to expand"

    const-string v2, "Ketuk untuk buka"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Search"

    const-string v2, "Pencarian"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Android Addition"

    const-string v2, "Fitur Android"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player"

    const-string v2, "Pemain"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle"

    const-string v3, "Kendaraan"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapons"

    const-string v3, "Senjata"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weather"

    const-string v3, "Cuaca"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time"

    const-string v3, "Waktu"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World"

    const-string v3, "Dunia"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spooner"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Misc"

    const-string v3, "Lainnya"

    invoke-static {v0, v3}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Utama"

    invoke-static {v1, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Main Menu"

    const-string v1, "Menu Utama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Exit Game"

    const-string v1, "Keluar Game"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Main > Exit Game"

    const-string v1, "Utama > Keluar Game"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "main > Exit Game"

    const-string v1, "Menu Utama > Keluar Game"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Close game & trainer cleanly (no crash log)"

    const-string v1, "Tutup game & trainer bersih tanpa crash log"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Search features..."

    const-string v1, "Cari fitur..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No options available"

    const-string v1, "Tidak ada opsi tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap to edit"

    const-string v1, "Ketuk untuk ubah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-Fix"

    const-string v1, "Perbaiki"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CLASSIC NAV (DRAG)"

    const-string v1, "NAVIGASI KLASIK (GESER)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opacity >= 55% enforced"

    const-string v1, "Transparansi minimal 55% diterapkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Text kept 100% opaque"

    const-string v1, "Teks dijaga 100% solid"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "UNVERIFIED"

    const-string v1, "BELUM TERUJI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "LOCKED"

    const-string v1, "TERKUNCI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 TRAINER"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player Options"

    const-string v1, "Opsi Pemain"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Options"

    const-string v1, "Opsi Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Teleport Options"

    const-string v1, "Opsi Teleport"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weapon Options"

    const-string v1, "Opsi Senjata"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Weather Options"

    const-string v1, "Opsi Cuaca"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Time Options"

    const-string v1, "Opsi Waktu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "World Options"

    const-string v1, "Opsi Dunia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Object Spooner"

    const-string v1, "Object Spooner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Misc Options"

    const-string v1, "Opsi Lainnya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Players"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Model Changer"

    const-string v1, "Ganti Model Karakter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bodyguard"

    const-string v1, "Pengawal (Bodyguard)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wardrobe"

    const-string v1, "Lemari Pakaian"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Animations"

    const-string v1, "Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Spawner"

    const-string v1, "Spawner Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spawn Settings"

    const-string v1, "Pengaturan Spawn"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 Customs"

    const-string v1, "D4 Customs"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4 CUSTOMS"

    const-string v1, "D4 CUSTOMS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Nitrous"

    const-string v1, "Nitrous"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NITROUS"

    const-string v1, "NITROUS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EXTRA NITRO & BOOSTS"

    const-string v1, "NITRO & BOOST TAMBAHAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Weapons"

    const-string v1, "Senjata Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto Drive"

    const-string v1, "Mengemudi Otomatis"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "PV Options"

    const-string v1, "Kendaraan Pribadi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slam It"

    const-string v1, "Ceperkan Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Multipliers"

    const-string v1, "Pengali Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Multi-Platform Neons"

    const-string v1, "Neon Bawah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speedometers"

    const-string v1, "Speedometer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "HUD Options"

    const-string v1, "Opsi HUD"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Landmarks & Interiors"

    const-string v1, "Lokasi & Interior"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Landmarks"

    const-string v1, "Lokasi Populer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom Coordinates"

    const-string v1, "Koordinat Kustom"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clock (System Time)"

    const-string v1, "Jam (Waktu Sistem)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Spooner Settings"

    const-string v1, "Pengaturan Spooner"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Themes"

    const-string v1, "Tema"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Colours"

    const-string v1, "Warna Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Menu Position"

    const-string v1, "Posisi Menu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Navigation & Layout"

    const-string v1, "Navigasi & Tata Letak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Opacity (Local)"

    const-string v1, "Transparansi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Button Appearance"

    const-string v1, "Tampilan Tombol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "D4T Toggle Appearance"

    const-string v1, "Tampilan Tombol D4T"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Theme Import / Export"

    const-string v1, "Impor / Ekspor Tema"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "About D4 TRAINER"

    const-string v1, "Tentang D4 TRAINER"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Build Settings"

    const-string v1, "Pengaturan Build"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "My Add On Cars"

    const-string v1, "Mobil Add-On Saya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage Car List"

    const-string v1, "Kelola Daftar Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Categories"

    const-string v1, "Kategori Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle Doors"

    const-string v1, "Pintu Kendaraan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "VEHICLE DOORS"

    const-string v1, "PINTU KENDARAAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Damage Proofs"

    const-string v1, "Kekebalan Kerusakan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Speech Player"

    const-string v1, "Pemutar Suara Karakter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scenario Actions"

    const-string v1, "Aksi Skenario"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Particle FX (TriggerFX)"

    const-string v1, "Efek Partikel (TriggerFX)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wardrobe Plus"

    const-string v1, "Lemari Pakaian Plus"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Selected Entity Properties"

    const-string v1, "Properti Objek Terpilih"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Safehouses"

    const-string v1, "Rumah Aman (Safehouse)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shops & Custom Garages"

    const-string v1, "Toko & Bengkel Modifikasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Landmarks, Sky & Underwater"

    const-string v1, "Landmark, Langit & Bawah Laut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "IPL / Interior Teleports"

    const-string v1, "Teleport IPL / Interior"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cutscene Player"

    const-string v1, "Pemutar Cutscene"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gamepad Controls Guide"

    const-string v1, "Panduan Kontrol Gamepad"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Story Protagonists"

    const-string v1, "Protagonis Cerita"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTA Online / Multiplayer"

    const-string v1, "GTA Online / Multiplayer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Animals"

    const-string v1, "Hewan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Police, Emergency & Military"

    const-string v1, "Polisi, Darurat & Militer"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Story & Mission Characters"

    const-string v1, "Karakter Cerita & Misi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Gangs & Cartels"

    const-string v1, "Geng & Kartel"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Heist Crew"

    const-string v1, "Kru Perampokan (Heist)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Special & Unique"

    const-string v1, "Spesial & Unik"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cutscene Characters"

    const-string v1, "Karakter Cutscene"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ambient Males"

    const-string v1, "Warga Pria (Ambient)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Ambient Females"

    const-string v1, "Warga Wanita (Ambient)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scenario & Worker Males"

    const-string v1, "Pekerja & Skenario Pria"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scenario & Worker Females"

    const-string v1, "Pekerja & Skenario Wanita"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static isIndonesian()Z
    .locals 2

    const-string v0, "id"

    sget-object v1, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLocalized()Z
    .locals 2

    const-string v0, "en"

    sget-object v1, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isSpanish()Z
    .locals 2

    const-string v0, "es"

    sget-object v1, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static languageCode(I)Ljava/lang/String;
    .locals 1

    if-ltz p0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "en"

    :goto_0
    return-object p0
.end method

.method public static languageIndex()I
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    sget-object v3, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-ne v3, v0, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static languages()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->NAMES:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_2

    const/16 v0, 0x5f

    const/16 v1, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_0
    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->CODES:[Ljava/lang/String;

    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v3, v0, v1

    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const-string p0, "en"

    return-object p0
.end method

.method public static pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isIndonesian()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private static put(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TLocale$Indonesian;->MAP:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static setLang(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->use(Ljava/lang/String;)V

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "d4t_language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "d4t_lang.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p0

    :goto_2
    nop

    return-void
.end method

.method public static syncFromDisk(Landroid/content/Context;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/d4trainer/plus/D4TLocale;->sLastFileCheck:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x320

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lcom/d4trainer/plus/D4TLocale;->sLastFileCheck:J

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->init(Landroid/content/Context;)V

    return-void
.end method

.method public static tr(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-eqz p0, :cond_6

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    if-eq v0, p0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    nop

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x61

    if-lt v4, v5, :cond_3

    const/16 v5, 0x7a

    if-gt v4, v5, :cond_3

    nop

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    if-eqz v2, :cond_5

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_5

    return-object v1

    :cond_5
    invoke-static {v0, p0}, Lcom/d4trainer/plus/D4TLocale;->trDynamic(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_2
    return-object p0
.end method

.method public static trArray([Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    return-object p0
.end method

.method private static trDynamic(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const-string v0, "Custom Resolution adjusted to "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Resoluci\u00f3n ajustada a "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "Folder cannot be created or is not writable: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "No se puede crear la carpeta ni escribir en ella: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "Model not available on "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Modelo no disponible en "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string v0, "Personal Vehicle error ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error del veh\u00edculo personal ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const-string v0, "Spawning vehicle: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "Model unsupported on mobile (crash prevented): "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isIndonesian()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_8

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_7

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_37

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v3

    add-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_37

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    :goto_0
    const-string v0, "Apply the "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v3, 0xa

    if-eqz v0, :cond_b

    const-string v0, " preset live without rebuilding views (WCAG AA verified)."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "Aplicar el tema "

    goto :goto_1

    :cond_9
    const-string p1, "Terapkan tema "

    :goto_1
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, " sin recargar las vistas (WCAG AA)."

    goto :goto_2

    :cond_a
    const-string v0, " secara langsung tanpa memuat ulang tampilan (WCAG AA)."

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const-string v0, "Results for \""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v4, 0xc

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_c

    const-string p1, "Resultados para "

    goto :goto_3

    :cond_c
    const-string p1, "Hasil untuk "

    :goto_3
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const-string v0, "Pinned to Favourites: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "Fijado en favoritos: "

    goto :goto_4

    :cond_e
    const-string p1, "Disematkan ke Favorit: "

    :goto_4
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const-string v0, "Color Studio \u00b7 "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v5, 0xf

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_10

    const-string p1, "Estudio de color \u00b7 "

    goto :goto_5

    :cond_10
    const-string p1, "Studio Warna \u00b7 "

    :goto_5
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    const-string v0, "Added: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x7

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_12

    const-string p1, "A\u00f1adido: "

    goto :goto_6

    :cond_12
    const-string p1, "Ditambahkan: "

    :goto_6
    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string v0, "Removed: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v7, 0x9

    if-eqz v0, :cond_15

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_14

    const-string p1, "Eliminado: "

    goto :goto_7

    :cond_14
    const-string p1, "Dihapus: "

    :goto_7
    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    const-string v0, "MANAGE CAR LIST ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v8, 0x11

    if-eqz v0, :cond_17

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_16

    const-string p1, "GESTIONAR COCHES ("

    goto :goto_8

    :cond_16
    const-string p1, "KELOLA DAFTAR MOBIL ("

    :goto_8
    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_17
    const-string v0, "SAVED CARS ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_18

    const-string p1, "COCHES GUARDADOS ("

    goto :goto_9

    :cond_18
    const-string p1, "MOBIL TERSIMPAN ("

    :goto_9
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    const-string v0, "ACTIVE SQUAD ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_1a

    const-string p1, "ESCUADR\u00d3N ACTIVO ("

    goto :goto_a

    :cond_1a
    const-string p1, "PASUKAN AKTIF ("

    :goto_a
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1b
    const-string v0, "SPAWN ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1d

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_1c

    const-string v0, "CREAR ("

    :cond_1c
    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1d
    const-string v0, "INSPECT #"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_1e

    const-string p1, "INSPECCIONAR #"

    goto :goto_b

    :cond_1e
    const-string p1, "INSPEKSI #"

    :goto_b
    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    const-string v0, "Active: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_20

    const-string p1, "Activo: "

    goto :goto_c

    :cond_20
    const-string p1, "Aktif: "

    :goto_c
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    const-string v0, "Standby \u2022 "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_22

    const-string p1, "En espera \u2022 "

    goto :goto_d

    :cond_22
    const-string p1, "Siaga \u2022 "

    :goto_d
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    const-string v0, "Custom model selected: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_24

    const-string p1, "Modelo personalizado elegido: "

    goto :goto_e

    :cond_24
    const-string p1, "Model kustom dipilih: "

    :goto_e
    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_25
    const-string v0, "Saved profile: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_26

    const-string p1, "Perfil guardado: "

    goto :goto_f

    :cond_26
    const-string p1, "Profil disimpan: "

    :goto_f
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    const-string v0, "Deleted profile: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_28

    const-string p1, "Perfil eliminado: "

    goto :goto_10

    :cond_28
    const-string p1, "Profil dihapus: "

    :goto_10
    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const-string v0, "Duplicated: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_2a

    const-string p1, "Duplicado: "

    goto :goto_11

    :cond_2a
    const-string p1, "Diduplikasi: "

    :goto_11
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2b
    const-string v0, "Renamed profile to: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v3, 0x14

    if-eqz v0, :cond_2d

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_2c

    const-string p1, "Perfil renombrado a: "

    goto :goto_12

    :cond_2c
    const-string p1, "Nama profil diubah ke: "

    :goto_12
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2d
    const-string v0, "Overhead label set: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_2e

    const-string p1, "Etiqueta superior: "

    goto :goto_13

    :cond_2e
    const-string p1, "Label atas diatur: "

    :goto_13
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    const-string v0, "Updated #"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_30

    const-string p1, "Actualizado #"

    goto :goto_14

    :cond_30
    const-string p1, "Diperbarui #"

    :goto_14
    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_31
    const-string v0, " cars"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x5

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_32

    const-string p1, " coches"

    goto :goto_15

    :cond_32
    const-string p1, " mobil"

    :goto_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_33
    const-string v0, " categories"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0xb

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_34

    const-string p1, " categor\u00edas"

    goto :goto_16

    :cond_34
    const-string p1, " kategori"

    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_35
    const-string v0, " vehicles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v7

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_36

    const-string p1, " veh\u00edculos"

    goto :goto_17

    :cond_36
    const-string p1, " kendaraan"

    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_37
    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-le v0, v2, :cond_38

    const-string v2, ")"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_38

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_38
    const-string v0, " > "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x10

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    nop

    :goto_18
    array-length p0, p1

    if-ge v1, p0, :cond_3b

    if-lez v1, :cond_39

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_39
    aget-object p0, p1, v1

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_3a

    move-object p0, v3

    :cond_3a
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_3b
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3c
    return-object p1
.end method

.method public static trExact(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->dictionary()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method private static use(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/TrainerLanguages;->release()V

    :cond_2
    sput-object p0, Lcom/d4trainer/plus/D4TLocale;->sLang:Ljava/lang/String;

    return-void
.end method
