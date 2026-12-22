.class final Lcom/d4trainer/plus/D4TLocale$Indonesian;
.super Ljava/lang/Object;
.source "D4TLocale.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/D4TLocale;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Indonesian"
.end annotation


# static fields
.field static final MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0xc00

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/D4TLocale$Indonesian;->MAP:Ljava/util/Map;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitGeneralAndMenus()V

    const-string v0, "Custom Position"

    const-string v1, "Posisi Kustom"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drag to position. Tap Save to apply."

    const-string v1, "Geser lalu ketuk Simpan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drag the indicator anywhere on the screen."

    const-string v1, "Geser indikator ke posisi yang diinginkan."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVE CURRENT SCENE"

    const-string v1, "SIMPAN ADEGAN SAAT INI"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SAVED SCENES"

    const-string v1, "ADEGAN TERSIMPAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Tap a scene to load it."

    const-string v1, "Ketuk adegan untuk memuatnya."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save a scene to get started."

    const-string v1, "Simpan adegan pertama Anda."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scene name"

    const-string v1, "Nama adegan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Save scene"

    const-string v1, "Simpan adegan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Delete scene?"

    const-string v1, "Hapus adegan?"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No Spooner objects to save"

    const-string v1, "Belum ada objek Spooner untuk disimpan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loading scene"

    const-string v1, "Memuat adegan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scene loaded"

    const-string v1, "Adegan dimuat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Could not load scene"

    const-string v1, "Gagal memuat adegan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Could not save scene"

    const-string v1, "Gagal menyimpan adegan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Objects"

    const-string v1, "Objek"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Legacy Spooner files"

    const-string v1, "Berkas Spooner lama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Limit reached"

    const-string v1, "Batas tercapai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Enter a name"

    const-string v1, "Masukkan nama"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wait for the previous operation to finish."

    const-string v1, "Tunggu proses sebelumnya selesai."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Overlay unavailable"

    const-string v1, "Overlay tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Custom Position active"

    const-string v1, "Posisi kustom aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitBuiltInItems()V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitExtraItemsAndOptions()V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitBodyguardAndPanels()V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitBuiltInDescriptions()V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$sminitExtraDescriptions()V

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TRIGGER SLOT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SLOT PEMICU "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Slot "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " Input"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Input Slot "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Function"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fungsi Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gamepad input combo that triggers Slot "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " during gameplay."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Kombinasi tombol gamepad untuk memicu Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " saat bermain."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trainer function executed when Slot "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " input is pressed."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fungsi Trainer yang dijalankan saat tombol Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ditekan."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_0
    const-string v0, "Switch Trainer UI language."

    const-string v1, "Ganti bahasa antarmuka Trainer."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle spawn busy"

    const-string v1, "Tunggu kendaraan sebelumnya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle spawn unavailable"

    const-string v1, "Kendaraan belum bisa dibuat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No driver seat available"

    const-string v1, "Kursi pengemudi tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top-Down View unavailable"

    const-string v1, "Kamera atas tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top-Down View ON"

    const-string v1, "Kamera atas aktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Top-Down View OFF"

    const-string v1, "Kamera atas nonaktif"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Invalid number"

    const-string v1, "Angka tidak valid"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Variation unavailable"

    const-string v1, "Variasi tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Vehicle initialization failed"

    const-string v1, "Inisialisasi kendaraan gagal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Unknown libgtav.so fingerprint \u2014 native bridge disabled"

    const-string v1, "Sidik berkas libgtav.so tidak dikenal \u2014 akses native dinonaktifkan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Animation Add-On"

    const-string v1, "Add-On Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Manage Animation List"

    const-string v1, "Kelola Daftar Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Auto-detect & play custom add-on animation packs (.ycd)."

    const-string v1, "Deteksi otomatis & putar mod add-on animasi (.ycd)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Animation Style"

    const-string v1, "Mode Pemutaran Animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Controls playback mode for clip animations (Full Body Loop / Upper Body Walk / Play Once)."

    const-string v1, "Mengatur mode putar animasi klip (Loop Penuh / Tubuh Atas Sambil Jalan / Sekali Putar)."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Loop (Full Body)"

    const-string v1, "Loop (Tubuh Penuh)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Upper Body (Walk)"

    const-string v1, "Tubuh Atas (Bisa Jalan)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Play Once"

    const-string v1, "Putar Sekali"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Animation stopped"

    const-string v1, "Animasi dihentikan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add-on animation not mounted in game (check dlclist.xml / mods)"

    const-string v1, "Add-on animasi belum ter-mount di game (cek dlclist.xml / mods)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Player unavailable"

    const-string v1, "Karakter pemain tidak tersedia"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scanning add-on animations..."

    const-string v1, "Memindai add-on animasi..."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Add or remove custom add-on animations."

    const-string v1, "Tambah atau hapus animasi add-on kustom."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "animations"

    const-string v1, "animasi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DANCE & PARTY"

    const-string v1, "TARIAN & PESTA"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EMOTES & GESTURES"

    const-string v1, "EMOTE & GESTUR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FITNESS & SPORTS"

    const-string v1, "OLAHRAGA & KEBUGARAN"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CHILL & LIFESTYLE"

    const-string v1, "SANTAI & GAYA HIDUP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WORK & ROLEPLAY"

    const-string v1, "PEKERJAAN & ROLEPLAY"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "ACTION & DRAMATIC"

    const-string v1, "AKSI & DRAMATIS"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Club Dance 1"

    const-string v1, "Tarian Klub 1"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Club Dance 2"

    const-string v1, "Tarian Klub 2"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Silly Dance"

    const-string v1, "Tarian Lucu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "DJ Mix"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Air Guitar"

    const-string v1, "Gitar Udara"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Air Synth"

    const-string v1, "Keyboard Udara"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cheering"

    const-string v1, "Bersorak"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clap & Watch"

    const-string v1, "Tepuk Tangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Salute"

    const-string v1, "Hormat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Wave Hello"

    const-string v1, "Lambaikan Tangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Thumbs Up"

    const-string v1, "Jempol"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Peace Sign"

    const-string v1, "Salam Damai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Facepalm"

    const-string v1, "Tepuk Jidat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Slow Clap"

    const-string v1, "Tepuk Pelan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jazz Hands"

    const-string v1, "Tangan Jazz"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "No Way"

    const-string v1, "Geleng Kepala"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Knuckle Crunch"

    const-string v1, "Krek Jari"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Middle Finger"

    const-string v1, "Jari Tengah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Chicken Taunt"

    const-string v1, "Ejekan Ayam"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Blow Kiss"

    const-string v1, "Cium Jauh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Bro Love"

    const-string v1, "Salam Bro"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Freakout"

    const-string v1, "Panik Heboh"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flex Muscles"

    const-string v1, "Pamer Otot"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jog in Place"

    const-string v1, "Jogging di Tempat"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Stretching"

    const-string v1, "Peregangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Shadow Boxing"

    const-string v1, "Tinju Bayangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Karate Chops"

    const-string v1, "Jurus Karate"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Drink Beer"

    const-string v1, "Minum Bir"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Smoke Joint"

    const-string v1, "Merokok Santai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Text on Phone"

    const-string v1, "Main HP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Record Video"

    const-string v1, "Rekam Video HP"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sunbathe (Back)"

    const-string v1, "Berjemur (Telentang)"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sit on Ground"

    const-string v1, "Duduk di Tanah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sit Relaxed"

    const-string v1, "Duduk Santai"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Lean Wall"

    const-string v1, "Bersandar"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cross Arms"

    const-string v1, "Lipat Tangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Street Hangout"

    const-string v1, "Nongkrong"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Posing Idle"

    const-string v1, "Pose Gaya"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fishing"

    const-string v1, "Memancing"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sleep / Slumped"

    const-string v1, "Tidur / Rebahan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sit Drunk"

    const-string v1, "Duduk Mabuk"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Cop Idle"

    const-string v1, "Gaya Polisi"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Flashlight Patrol"

    const-string v1, "Patroli Senter"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Check Map"

    const-string v1, "Lihat Peta"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hold Clipboard"

    const-string v1, "Catat Clipboard"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hammering"

    const-string v1, "Memalu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Jackhammer Drill"

    const-string v1, "Bor Aspal"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Leaf Blower"

    const-string v1, "Peniup Daun"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Sweep Broom"

    const-string v1, "Menyapu"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Clean Window"

    const-string v1, "Lap Kaca"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Car Mechanic"

    const-string v1, "Mekanik Mobil"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Medic Kneel"

    const-string v1, "Medis Berlutut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CPR / Tend Medic"

    const-string v1, "Pertolongan CPR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Hands Up"

    const-string v1, "Angkat Tangan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Surrender Kneel"

    const-string v1, "Menyerah Berlutut"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Scared Cower"

    const-string v1, "Ketakutan"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Think / Ponder"

    const-string v1, "Berpikir"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Fake Death"

    const-string v1, "Pura-Pura Mati"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Inspect Ground"

    const-string v1, "Periksa Tanah"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->-$$Nest$smput(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
