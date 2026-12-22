package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/**
 * Trainer language selection. Each dictionary loads only on first use.
 */
public final class D4TLocale {
    public static final String LANG_EN = "en";
    public static final String LANG_ID = "id";
    private static final String PREF_KEY = "d4t_language";
    private static final String FILE_NAME = "d4t_lang.txt";

    private static volatile String sLang = LANG_EN;
    public static final String LANG_ES = "es";
    private static volatile long sLastFileCheck = 0L;
    private static final class Indonesian {
        static final Map<String, String> MAP = new HashMap<>(3072);
        static {
            initGeneralAndMenus();
            put("Custom Position","Posisi Kustom");
            put("Drag to position. Tap Save to apply.","Geser lalu ketuk Simpan.");
            put("Drag the indicator anywhere on the screen.","Geser indikator ke posisi yang diinginkan.");
            put("SAVE CURRENT SCENE","SIMPAN ADEGAN SAAT INI");
            put("SAVED SCENES","ADEGAN TERSIMPAN");
            put("Tap a scene to load it.","Ketuk adegan untuk memuatnya.");
            put("Save a scene to get started.","Simpan adegan pertama Anda.");
            put("Scene name","Nama adegan");
            put("Save scene","Simpan adegan");
            put("Delete scene?","Hapus adegan?");
            put("No Spooner objects to save","Belum ada objek Spooner untuk disimpan");
            put("Loading scene","Memuat adegan");
            put("Scene loaded","Adegan dimuat");
            put("Could not load scene","Gagal memuat adegan");
            put("Could not save scene","Gagal menyimpan adegan");
            put("Objects","Objek");
            put("Legacy Spooner files","Berkas Spooner lama");
            put("Limit reached","Batas tercapai");
            put("Enter a name","Masukkan nama");
            put("Wait for the previous operation to finish.","Tunggu proses sebelumnya selesai.");
            put("Overlay unavailable","Overlay tidak tersedia");
            put("Custom Position active","Posisi kustom aktif");

            initBuiltInItems();
            initExtraItemsAndOptions();
            initBodyguardAndPanels();
            initBuiltInDescriptions();
            initExtraDescriptions();
            for (int i = 1; i <= 8; i++) {
                put("TRIGGER SLOT " + i, "SLOT PEMICU " + i);
                put("Slot " + i + " Input", "Input Slot " + i);
                put("Slot " + i + " Function", "Fungsi Slot " + i);
                put("Gamepad input combo that triggers Slot " + i + " during gameplay.",
                    "Kombinasi tombol gamepad untuk memicu Slot " + i + " saat bermain.");
                put("Trainer function executed when Slot " + i + " input is pressed.",
                    "Fungsi Trainer yang dijalankan saat tombol Slot " + i + " ditekan.");
            }
            put("Switch Trainer UI language.", "Ganti bahasa antarmuka Trainer.");
            put("Vehicle spawn busy", "Tunggu kendaraan sebelumnya");
            put("Vehicle spawn unavailable", "Kendaraan belum bisa dibuat");
            put("No driver seat available", "Kursi pengemudi tidak tersedia");
            put("Top-Down View unavailable", "Kamera atas tidak tersedia");
            put("Top-Down View ON", "Kamera atas aktif");
            put("Top-Down View OFF", "Kamera atas nonaktif");
            put("Invalid number", "Angka tidak valid");
            put("Variation unavailable", "Variasi tidak tersedia");
            put("Vehicle initialization failed", "Inisialisasi kendaraan gagal");
            put("Unknown libgtav.so fingerprint — native bridge disabled", "Sidik berkas libgtav.so tidak dikenal — akses native dinonaktifkan");
            // Animation Add-On & Expanded Built-in Animations
            put("Animation Add-On", "Add-On Animasi");
            put("Manage Animation List", "Kelola Daftar Animasi");
            put("Auto-detect & play custom add-on animation packs (.ycd).", "Deteksi otomatis & putar mod add-on animasi (.ycd).");
            put("Animation Style", "Mode Pemutaran Animasi");
            put("Controls playback mode for clip animations (Full Body Loop / Upper Body Walk / Play Once).", "Mengatur mode putar animasi klip (Loop Penuh / Tubuh Atas Sambil Jalan / Sekali Putar).");
            put("Loop (Full Body)", "Loop (Tubuh Penuh)");
            put("Upper Body (Walk)", "Tubuh Atas (Bisa Jalan)");
            put("Play Once", "Putar Sekali");
            put("Animation stopped", "Animasi dihentikan");
            put("Add-on animation not mounted in game (check dlclist.xml / mods)", "Add-on animasi belum ter-mount di game (cek dlclist.xml / mods)");
            put("Player unavailable", "Karakter pemain tidak tersedia");
            put("Scanning add-on animations...", "Memindai add-on animasi...");
            put("Add or remove custom add-on animations.", "Tambah atau hapus animasi add-on kustom.");
            put("animations", "animasi");
            put("DANCE & PARTY", "TARIAN & PESTA");
            put("EMOTES & GESTURES", "EMOTE & GESTUR");
            put("FITNESS & SPORTS", "OLAHRAGA & KEBUGARAN");
            put("CHILL & LIFESTYLE", "SANTAI & GAYA HIDUP");
            put("WORK & ROLEPLAY", "PEKERJAAN & ROLEPLAY");
            put("ACTION & DRAMATIC", "AKSI & DRAMATIS");
            put("Club Dance 1", "Tarian Klub 1");
            put("Club Dance 2", "Tarian Klub 2");
            put("Silly Dance", "Tarian Lucu");
            put("DJ Mix", "DJ Mix");
            put("Air Guitar", "Gitar Udara");
            put("Air Synth", "Keyboard Udara");
            put("Cheering", "Bersorak");
            put("Clap & Watch", "Tepuk Tangan");
            put("Salute", "Hormat");
            put("Wave Hello", "Lambaikan Tangan");
            put("Thumbs Up", "Jempol");
            put("Peace Sign", "Salam Damai");
            put("Facepalm", "Tepuk Jidat");
            put("Slow Clap", "Tepuk Pelan");
            put("Jazz Hands", "Tangan Jazz");
            put("No Way", "Geleng Kepala");
            put("Knuckle Crunch", "Krek Jari");
            put("Middle Finger", "Jari Tengah");
            put("Chicken Taunt", "Ejekan Ayam");
            put("Blow Kiss", "Cium Jauh");
            put("Bro Love", "Salam Bro");
            put("Freakout", "Panik Heboh");
            put("Flex Muscles", "Pamer Otot");
            put("Jog in Place", "Jogging di Tempat");
            put("Stretching", "Peregangan");
            put("Shadow Boxing", "Tinju Bayangan");
            put("Karate Chops", "Jurus Karate");
            put("Drink Beer", "Minum Bir");
            put("Smoke Joint", "Merokok Santai");
            put("Text on Phone", "Main HP");
            put("Record Video", "Rekam Video HP");
            put("Sunbathe (Back)", "Berjemur (Telentang)");
            put("Sit on Ground", "Duduk di Tanah");
            put("Sit Relaxed", "Duduk Santai");
            put("Lean Wall", "Bersandar");
            put("Cross Arms", "Lipat Tangan");
            put("Street Hangout", "Nongkrong");
            put("Posing Idle", "Pose Gaya");
            put("Fishing", "Memancing");
            put("Sleep / Slumped", "Tidur / Rebahan");
            put("Sit Drunk", "Duduk Mabuk");
            put("Cop Idle", "Gaya Polisi");
            put("Flashlight Patrol", "Patroli Senter");
            put("Check Map", "Lihat Peta");
            put("Hold Clipboard", "Catat Clipboard");
            put("Hammering", "Memalu");
            put("Jackhammer Drill", "Bor Aspal");
            put("Leaf Blower", "Peniup Daun");
            put("Sweep Broom", "Menyapu");
            put("Clean Window", "Lap Kaca");
            put("Car Mechanic", "Mekanik Mobil");
            put("Medic Kneel", "Medis Berlutut");
            put("CPR / Tend Medic", "Pertolongan CPR");
            put("Hands Up", "Angkat Tangan");
            put("Surrender Kneel", "Menyerah Berlutut");
            put("Scared Cower", "Ketakutan");
            put("Think / Ponder", "Berpikir");
            put("Fake Death", "Pura-Pura Mati");
            put("Inspect Ground", "Periksa Tanah");
        }
    }

    private static void initGeneralAndMenus() {
        // Launcher & General UI
        put("Settings", "Pengaturan");
        put("SETTINGS", "PENGATURAN");
        put("Benchmark Runs", "Hasil Benchmark");
        put("Mods", "Mods");
        put("MODS", "MODS");
        put("Story Mode", "Mode Cerita");
        put("STORY MODE", "MODE CERITA");
        put("Play", "Main");
        put("PLAY", "MAIN");
        put("Play Story", "Mainkan Cerita");
        put("Tools", "Alat");
        put("TOOLS", "ALAT");
        put("Language", "Bahasa");
        put("LANGUAGE", "BAHASA");
        put("English", "English");
        put("Indonesian", "Bahasa Indonesia");
        put("Bahasa Indonesia", "Bahasa Indonesia");
        put("GAME LOCATION", "LOKASI GAME");
        put("Game Location", "Lokasi Game");
        put("DISPLAY", "TAMPILAN");
        put("Display", "Tampilan");
        put("RESOLUTION", "RESOLUSI");
        put("Resolution", "Resolusi");
        put("CUSTOM RESOLUTION", "RESOLUSI KUSTOM");
        put("Custom Resolution", "Resolusi Kustom");
        put("CUSTOM RATIO", "RASIO KUSTOM");
        put("Custom Ratio", "Rasio Kustom");
        put("VSYNC", "VSYNC");
        put("TARGET FPS", "TARGET FPS");
        put("GRAPHICS", "GRAFIS");
        put("QUALITY", "KUALITAS");
        put("DEFAULT", "BAWAAN");
        put("Default", "Bawaan");
        put("NATIVE", "ASLI");
        put("AUTO", "OTOMATIS");
        put("Auto", "Otomatis");
        put("ON", "AKTIF");
        put("OFF", "NONAKTIF");
        put("On", "Aktif");
        put("Off", "Nonaktif");
        put("LOW", "RENDAH");
        put("Low", "Rendah");
        put("NORMAL", "NORMAL");
        put("Normal", "Normal");
        put("HIGH", "TINGGI");
        put("High", "Tinggi");
        put("VERY HIGH", "SANGAT TINGGI");
        put("ULTRA", "ULTRA");
        put("CUSTOM", "KUSTOM");
        put("Custom", "Kustom");
        put("SHADOWS", "BAYANGAN");
        put("TEXTURES", "TEKSTUR");
        put("SHADER QUALITY", "KUALITAS SHADER");
        put("REFLECTIONS", "REFLEKSI");
        put("WATER", "AIR");
        put("PARTICLES", "PARTIKEL");
        put("GRASS", "RUMPUT");
        put("POST FX", "EFEK PASCA");
        put("AMBIENT OCCLUSION", "OKLUSI AMBIEN");
        put("TESSELLATION", "TESELASI");
        put("DISTANCE SCALING", "JARAK PANDANG");
        put("POPULATION DENSITY", "KEPADATAN POPULASI");
        put("POPULATION VARIETY", "VARIASI PENDUDUK");
        put("AUDIO", "AUDIO");
        put("CONTROLS", "KONTROL");
        put("ADVANCED", "LANJUTAN");
        put("DIAGNOSTICS", "DIAGNOSTIK");
        put("VULKAN DRIVER", "DRIVER VULKAN");
        put("CLEAR SHADER CACHE", "BERSIHKAN CACHE SHADER");
        put("GAME DATA VERSION", "VERSI DATA GAME");
        put("Game data version", "Versi data game");
        put("Auto-detects GTA V data build (1.61.1 or 1.73.0). Override manually only if custom mods interfere with detection.",
            "Deteksi otomatis build data GTA V (1.61.1 atau 1.73.0). Ubah manual hanya jika mod kustom mengganggu deteksi.");
        put("Model still loading, try Refresh again", "Model masih dimuat, coba Segarkan lagi");
        put("RESET DEFAULTS", "ATUR ULANG BAWAAN");
        put("Reset to Default", "Atur Ulang Bawaan");
        put("Set Width & Length", "Atur Lebar & Panjang");
        put("SET WIDTH & LENGTH", "ATUR LEBAR & PANJANG");
        put("Menu Width", "Lebar Menu");
        put("Menu Length", "Panjang Menu");
        put("Reset Width & Length", "Reset Lebar & Panjang");
        put("Adjust Trainer menu width and length using arrows or direct numeric input.",
            "Atur lebar dan panjang menu Trainer memakai panah atau ketik angka langsung.");
        put("Use arrows (-/+5%) or tap value to type exact width (20% - 100%).",
            "Gunakan panah (-/+5%) atau ketuk nilai untuk mengetik lebar (20% - 100%).");
        put("Use arrows (-/+5%) or tap value to type exact length (20% - 100%).",
            "Gunakan panah (-/+5%) atau ketuk nilai untuk mengetik panjang (20% - 100%).");
        put("Restore automatic menu width and height for the current screen.",
            "Kembalikan lebar dan tinggi menu otomatis sesuai layar saat ini.");
        put("Width & length reset to default", "Lebar & panjang direset ke bawaan");
        put("14dp minimalist rounded default (0dp for sharp classic corners; up to 24dp).",
            "Bawaan membulat minimalis 14dp (0dp sudut tajam klasik; hingga 24dp).");
        put("WIDTH", "LEBAR");
        put("HEIGHT", "TINGGI");
        put("Lock aspect ratio", "Kunci rasio aspek");
        put("APPLY", "TERAPKAN");
        put("Apply", "Terapkan");
        put("CANCEL", "BATAL");
        put("Cancel", "Batal");
        put("CLOSE", "TUTUP");
        put("Close", "Tutup");
        put("RESET", "ATUR ULANG");
        put("Reset", "Atur Ulang");
        put("SAVE", "SIMPAN");
        put("Save", "Simpan");
        put("DELETE", "HAPUS");
        put("Delete", "Hapus");
        put("BACK", "KEMBALI");
        put("Back", "Kembali");
        put("SELECT", "PILIH");
        put("Select", "Pilih");
        put("REFRESH", "SEGAR-ULANG");
        put("Refresh", "Segarkan");
        put("RUN", "JALAN");
        put("RUN\u2026", "JALAN\u2026");
        put("OK", "OK");
        put("ADD", "TAMBAH");

        // Custom Ratio & Save Manager
        put("Screen Aspect Ratio", "Rasio Aspek Layar");
        put("Choose a preset or enter a custom width:height ratio (e.g. 16:9).",
            "Pilih preset atau masukkan rasio lebar:tinggi kustom (mis. 16:9).");
        put("Auto (Device Native)", "Otomatis (Bawaan Perangkat)");
        put("Custom W : H", "Kustom L : T");
        put("Invalid ratio (use positive numbers like 16:9)",
            "Rasio tidak valid (gunakan angka positif seperti 16:9)");
        put("INSTALL", "PASANG");
        put("ADDED MODS", "MOD TERPASANG");
        put("MORE", "LAINNYA");
        put("Game folder", "Folder game");
        put("SAVE DATA", "DATA SIMPANAN");
        put("Save Manager", "Pengelola Save");
        put("SAVE MANAGER", "PENGELOLA SAVE");
        put("Manage save locations, select save to load, or start new game",
            "Kelola lokasi save, pilih file save, atau mulai game baru");
        put("Save Location", "Lokasi Save");
        put("Change Folder", "Ubah Folder");
        put("Use Default", "Gunakan Bawaan");
        put("Start New Game", "Mulai Game Baru");
        put("Restore Backup", "Pulihkan Cadangan");
        put("Load This Save", "Muat Save Ini");
        put("ACTIVE / NEXT TO LOAD", "AKTIF / AKAN DIMUAT");
        put("AUTOSAVE", "SIMPAN OTOMATIS");
        put("Slot", "Slot");
        put("No save files found in this folder.", "Tidak ada file save di folder ini.");
        put("Start a new game or switch to a folder containing SGTA5 save files.",
            "Mulai game baru atau pilih folder yang berisi file save SGTA5.");
        put("Start New Game?", "Mulai Game Baru?");
        put("Active saves will be safely backed up before clearing slots so GTA V starts a fresh Prologue.",
            "Save aktif akan dicadangkan terlebih dahulu sebelum mengosongkan slot agar GTA V memulai Prolog baru.");
        put("Selected save will load on next launch.", "Save terpilih akan dimuat saat game dijalankan.");
        put("Backed up saves and prepared New Game.", "Save dicadangkan dan Game Baru siap dijalankan.");
        put("No backups available yet.", "Belum ada cadangan tersimpan.");
        put("Restore this backup?", "Pulihkan cadangan ini?");
        put("Backup restored successfully.", "Cadangan berhasil dipulihkan.");
        put("Enter Save Folder Path", "Masukkan Lokasi Folder Save");
        put("Progress", "Progres");
        put("Verified", "Terverifikasi");
        put("Checksum Warning", "Peringatan Checksum");

        // Category Chips, Header, Search, Empty, Color Studio, Classic Nav
        put("All", "Semua");
        put("Menu", "Menu");
        put("\u2605 Favs", "\u2605 Favorit");
        put("Favs", "Favorit");
        put("Favourites", "Favorit");
        put("Active", "Aktif");
        put("Active Cheats", "Cheat Aktif");
        put("Recent", "Riwayat");
        put("Recents", "Riwayat");
        put("Disable All Active Cheats", "Matikan Semua Cheat Aktif");
        put("Turn off every currently active cheat toggle at once.",
            "Matikan seluruh toggle cheat yang sedang aktif sekaligus.");
        put("No active cheats right now", "Belum ada cheat yang aktif saat ini");
        put("All active cheats disabled", "Semua cheat aktif dimatikan");
        put("Tap to expand", "Ketuk untuk buka");
        put("Search", "Pencarian");
        put("Android Addition", "Fitur Android");
        put("Player", "Pemain");
        put("Vehicle", "Kendaraan");
        put("Teleport", "Teleport");
        put("Weapons", "Senjata");
        put("Weather", "Cuaca");
        put("Time", "Waktu");
        put("World", "Dunia");
        put("Spooner", "Spooner");
        put("Misc", "Lainnya");
        put("Main", "Utama");
        put("Main Menu", "Menu Utama");
        put("Exit Game", "Keluar Game");
        put("Main > Exit Game", "Utama > Keluar Game");
        put("main > Exit Game", "Menu Utama > Keluar Game");
        put("Close game & trainer cleanly (no crash log)",
            "Tutup game & trainer bersih tanpa crash log");
        put("Search features...", "Cari fitur...");
        put("No options available", "Tidak ada opsi tersedia");
        put("Tap to edit", "Ketuk untuk ubah");
        put("Auto-Fix", "Perbaiki");
        put("CLASSIC NAV (DRAG)", "NAVIGASI KLASIK (GESER)");
        put("Opacity >= 55% enforced", "Transparansi minimal 55% diterapkan");
        put("Text kept 100% opaque", "Teks dijaga 100% solid");
        put("UNVERIFIED", "BELUM TERUJI");
        put("LOCKED", "TERKUNCI");

        // ALL 44 Submenu Titles
        put("D4 TRAINER", "D4 TRAINER");
        put("Player Options", "Opsi Pemain");
        put("Vehicle Options", "Opsi Kendaraan");
        put("Teleport Options", "Opsi Teleport");
        put("Weapon Options", "Opsi Senjata");
        put("Weather Options", "Opsi Cuaca");
        put("Time Options", "Opsi Waktu");
        put("World Options", "Opsi Dunia");
        put("Object Spooner", "Object Spooner");
        put("Misc Options", "Opsi Lainnya");
        put("Players", "Pemain");
        put("Model Changer", "Ganti Model Karakter");
        put("Bodyguard", "Pengawal (Bodyguard)");
        put("Wardrobe", "Lemari Pakaian");
        put("Animations", "Animasi");
        put("Vehicle Spawner", "Spawner Kendaraan");
        put("Spawn Settings", "Pengaturan Spawn");
        put("D4 Customs", "D4 Customs");
        put("D4 CUSTOMS", "D4 CUSTOMS");
        put("Nitrous", "Nitrous");
        put("NITROUS", "NITROUS");
        put("EXTRA NITRO & BOOSTS", "NITRO & BOOST TAMBAHAN");
        put("Vehicle Weapons", "Senjata Kendaraan");
        put("Auto Drive", "Mengemudi Otomatis");
        put("PV Options", "Kendaraan Pribadi");
        put("Slam It", "Ceperkan Mobil");
        put("Vehicle Multipliers", "Pengali Kendaraan");
        put("Multi-Platform Neons", "Neon Bawah");
        put("Speedometers", "Speedometer");
        put("HUD Options", "Opsi HUD");
        put("Landmarks & Interiors", "Lokasi & Interior");
        put("Landmarks", "Lokasi Populer");
        put("Custom Coordinates", "Koordinat Kustom");
        put("Clock (System Time)", "Jam (Waktu Sistem)");
        put("Spooner Settings", "Pengaturan Spooner");
        put("Themes", "Tema");
        put("Menu Colours", "Warna Menu");
        put("Menu Position", "Posisi Menu");
        put("Navigation & Layout", "Navigasi & Tata Letak");
        put("Opacity (Local)", "Transparansi");
        put("Button Appearance", "Tampilan Tombol");
        put("D4T Toggle Appearance", "Tampilan Tombol D4T");
        put("Theme Import / Export", "Impor / Ekspor Tema");
        put("About D4 TRAINER", "Tentang D4 TRAINER");
        put("Build Settings", "Pengaturan Build");
        put("My Add On Cars", "Mobil Add-On Saya");
        put("Manage Car List", "Kelola Daftar Mobil");
        put("Vehicle Categories", "Kategori Kendaraan");
        put("Vehicle Doors", "Pintu Kendaraan");
        put("VEHICLE DOORS", "PINTU KENDARAAN");
        put("Damage Proofs", "Kekebalan Kerusakan");
        put("Speech Player", "Pemutar Suara Karakter");
        put("Scenario Actions", "Aksi Skenario");
        put("Particle FX (TriggerFX)", "Efek Partikel (TriggerFX)");
        put("Wardrobe Plus", "Lemari Pakaian Plus");
        put("Selected Entity Properties", "Properti Objek Terpilih");
        put("Safehouses", "Rumah Aman (Safehouse)");
        put("Shops & Custom Garages", "Toko & Bengkel Modifikasi");
        put("Landmarks, Sky & Underwater", "Landmark, Langit & Bawah Laut");
        put("IPL / Interior Teleports", "Teleport IPL / Interior");
        put("Cutscene Player", "Pemutar Cutscene");
        put("Gamepad Controls Guide", "Panduan Kontrol Gamepad");
        put("Story Protagonists", "Protagonis Cerita");
        put("GTA Online / Multiplayer", "GTA Online / Multiplayer");
        put("Animals", "Hewan");
        put("Police, Emergency & Military", "Polisi, Darurat & Militer");
        put("Story & Mission Characters", "Karakter Cerita & Misi");
        put("Gangs & Cartels", "Geng & Kartel");
        put("Heist Crew", "Kru Perampokan (Heist)");
        put("Special & Unique", "Spesial & Unik");
        put("Cutscene Characters", "Karakter Cutscene");
        put("Ambient Males", "Warga Pria (Ambient)");
        put("Ambient Females", "Warga Wanita (Ambient)");
        put("Scenario & Worker Males", "Pekerja & Skenario Pria");
        put("Scenario & Worker Females", "Pekerja & Skenario Wanita");
    }

    private static void initBuiltInItems() {
        put("AUTO UPGRADE", "UPGRADE OTOMATIS");
        put("Acceleration", "Akselerasi");
        put("Accent & Submenu Arrow", "Aksen & Panah Submenu");
        put("Active Capabilities", "Kapabilitas Aktif");
        put("Alien", "Alien");
        put("Alpha Level", "Tingkat Transparansi");
        put("Altruist Camp", "Kamp Altruist");
        put("Apply Teleport", "Terapkan Teleport");
        put("Armour", "Armor");
        put("Army Marine", "Marinir Militer");
        put("Auto-Clean", "Bersihkan Otomatis");
        put("Auto-Flip", "Balik Otomatis");
        put("Auto-Fix WCAG AA Contrast", "Perbaiki Kontras WCAG AA Otomatis");
        put("Auto-Repair", "Perbaiki Otomatis");
        put("Auto-Sit In Vehicle", "Otomatis Duduk di Kendaraan");
        put("Background Opacity", "Transparansi Latar");
        put("Binoculars", "Teropong");
        put("Bolingbroke Penitentiary", "Penjara Bolingbroke");
        put("Border Color", "Warna Bingkai");
        put("Border Thickness", "Ketebalan Bingkai");
        put("Bring Personal Vehicle Here", "Panggil Kendaraan Pribadi ke Sini");
        put("Bullet Time", "Gerak Lambat (Bullet Time)");
        put("Burn Mode", "Mode Terbakar");
        put("Button Fill Color", "Warna Isi Tombol");
        put("Button Opacity", "Transparansi Tombol");
        put("Button Shape", "Bentuk Tombol");
        put("Button Size", "Ukuran Tombol");
        put("Centre Header Title", "Judul Header di Tengah");
        put("Child Locks", "Kunci Pintu Dalam");
        put("Chimp", "Simpanse");
        put("Chop (Dog)", "Chop (Anjing)");
        put("Classic Navigation Pad", "Tombol Navigasi Klasik (D-Pad)");
        put("Clear Area", "Bersihkan Area");
        put("Clock Display", "Tampilan Jam");
        put("Collision", "Tabrakan Fisik");
        put("Corner Radius", "Kelengkungan Sudut");
        put("Cruise Control", "Cruise Control (Kecepatan Tetap)");
        put("Damage & Defense", "Ketahanan & Pertahanan");
        put("Dance / Party", "Joget / Pesta");
        put("Decreased Ped Population", "Kurangi Populasi Pejalan Kaki");
        put("Decreased Vehicle Population", "Kurangi Kepadatan Lalu Lintas");
        put("Default Components", "Pakaian Bawaan");
        put("Del Perro Pier", "Dermaga Del Perro");
        put("Delete Old Vehicle", "Hapus Kendaraan Lama");
        put("Delete Vehicle", "Hapus Kendaraan");
        put("Display FPS & RAM (Android)", "Tampilkan FPS & RAM (Android)");
        put("Display XYZH Coords", "Tampilkan Koordinat XYZH");
        put("Door Locks", "Kunci Pintu");
        put("Downforce Multiplier", "Pengali Gaya Tekan (Downforce)");
        put("Drive On Water", "Berkendara di Atas Air");
        put("Engine", "Mesin");
        put("Entity Removal Gun", "Senjata Penghapus Objek");
        put("Experimental features (not verified on a device)", "Fitur eksperimental (belum terverifikasi)");
        put("Explosive Ammo", "Peluru Peledak");
        put("Explosive Melee", "Pukulan Peledak");
        put("Export Theme JSON", "Ekspor Tema JSON");
        put("FIB Building Roof", "Atap Gedung FIB");
        put("FPS/RAM Position", "Posisi FPS/RAM");
        put("Fix & Wash", "Perbaiki & Cuci");
        put("Flaming Bullets", "Peluru Api");
        put("Fly Mode", "Mode Terbang");
        put("Footer Bar", "Bilah Bawah (Footer)");
        put("Forcefield", "Medan Gaya (Forcefield)");
        put("Fort Zancudo", "Pangkalan Militer Fort Zancudo");
        put("Forward", "Maju ke Depan");
        put("Franklin (Story)", "Franklin (Cerita)");
        put("Franklin's House (Hills)", "Rumah Franklin (Vinewood Hills)");
        put("Franklin's House (Strawberry)", "Rumah Bibi Franklin (Strawberry)");
        put("FreeCam (No-Clip)", "FreeCam (Tembus Dinding)");
        put("Freeze Entity When Moving", "Bekukan Objek Saat Dipindah");
        put("Freeze Vehicle", "Bekukan Kendaraan");
        put("Freeze Wanted Level", "Bekukan Level Bintang");
        put("Galileo Observatory", "Observatorium Galileo");
        put("Give All Weapons", "Berikan Semua Senjata");
        put("Give Max Ammo", "Isi Peluru Maksimal");
        put("Global Search [Android]", "Pencarian Global [Android]");
        put("Glue to Ground", "Tempel ke Tanah");
        put("Go To Waypoint", "Teleport ke Waypoint");
        put("Gradients", "Efek Gradasi");
        put("Gravity Level", "Tingkat Gravitasi");
        put("Guard Stand", "Sikap Penjaga");
        put("Haptic Feedback", "Getaran Sentuh (Haptik)");
        put("Header Banner (End)", "Banner Header (Akhir)");
        put("Header Banner (Start)", "Banner Header (Awal)");
        put("Header Title Text", "Teks Judul Header");
        put("Hide Game HUD", "Sembunyikan HUD Game");
        put("Horizontal Margin", "Margin Horizontal");
        put("Hour", "Jam");
        put("Humane Labs", "Laboratorium Humane");
        put("Hydraulics", "Hidrolik (Suspensi Lompat)");
        put("Idle Fade (Single Shot)", "Redup Otomatis Saat Diam");
        put("Ignored By Everyone", "Diabaikan Semua Orang & Polisi");
        put("Import Theme JSON", "Impor Tema JSON");
        put("Increased Mass", "Tambah Bobot Kendaraan");
        put("Infinite Ammo In Clip", "Peluru Magazin Tak Terbatas");
        put("Infinite Native Boost", "Boost Roket Bawaan Tak Terbatas");
        put("Infinite Parachutes", "Parasut Tak Terbatas");
        put("Input Model", "Masukkan Kode Model");
        put("Invincibility", "Kebal (God Mode)");
        put("Invincibility (Looped)", "Kebal Permanen (Loop)");
        put("Invisibility", "Tak Terlihat (Transparan)");
        put("Keep Engine & Lights On", "Biarkan Mesin & Lampu Menyala");
        put("Kill Engine", "Matikan Mesin");
        put("Label Color (D4T)", "Warna Teks (D4T)");
        put("Landscape Side", "Sisi Layar Lanskap");
        put("Lester's House", "Rumah Lester");
        put("Los Santos Customs", "Los Santos Customs");
        put("Los Santos International Airport", "Bandara Internasional Los Santos");
        put("Manage Entity Database", "Kelola Database Objek");
        put("Manage Saved Files", "Kelola File Tersimpan");
        put("Maze Bank Tower Roof", "Atap Menara Maze Bank");
        put("Menu Sounds", "Suara Menu");
        put("Menu Structure", "Struktur Menu");
        put("Michael (Story)", "Michael (Cerita)");
        put("Michael's House", "Rumah Michael");
        put("Minute", "Menit");
        put("Mission Objective", "Tujuan Misi");
        put("Mount Chiliad Summit", "Puncak Gunung Chiliad");
        put("Mountain Lion", "Singa Gunung");
        put("Movement Speed (Alt)", "Kecepatan Gerak (Alt)");
        put("Network & Telemetry", "Jaringan & Telemetri");
        put("Never Wanted", "Bebas Polisi (Anti Bintang)");
        put("No Gravity", "Tanpa Gravitasi");
        put("No Ragdoll", "Anti Terjatuh (No Ragdoll)");
        put("Noise Level", "Tingkat Kebisingan");
        put("Ocean Wave Strength", "Kekuatan Ombak Laut");
        put("Option Text", "Teks Opsi");
        put("Pacific Standard Bank", "Bank Pacific Standard");
        put("Paleto Bay", "Teluk Paleto (Paleto Bay)");
        put("Panel Background", "Latar Belakang Panel");
        put("Pause Clock Time", "Jeda Waktu Jam");
        put("Play Guitar", "Main Gitar");
        put("Police Officer", "Petugas Polisi");
        put("Portrait Layout", "Tata Letak Potret");
        put("Product", "Produk");
        put("Push-Ups", "Push-Up");
        put("Race Boost On Horn", "Boost Kecepatan Saat Klakson");
        put("Rain Puddles Multiplier", "Pengali Genangan Hujan");
        put("Rainbow Mode", "Mode Warna Pelangi");
        put("Random Components", "Acak Pakaian");
        put("Random Vehicle", "Kendaraan Acak");
        put("Randomize Ped Variation", "Acak Penampilan Karakter");
        put("Rapid Fire", "Tembakan Super Cepat");
        put("Ready To Go (Landmarks)", "Lokasi Cepat (Landmark)");
        put("Rectangle Draw Tool (Mouse) [DEV]", "Alat Gambar Kotak (Mouse) [DEV]");
        put("Reduce Animations", "Kurangi Animasi");
        put("Refill Health When In Cover", "Pulihkan Darah Saat Berlindung");
        put("Remember Vehicle", "Ingat Kendaraan Ini");
        put("Replenish Player", "Pulihkan Penuh Pemain");
        put("Reset All Settings & Toggles", "Reset Semua Pengaturan & Toggle");
        put("Reset Theme To Defaults", "Reset Tema ke Bawaan");
        put("Reset Weather", "Reset Cuaca");
        put("Restricted Area Access", "Akses Area Terlarang Bebas Polisi");
        put("Row Highlight Style", "Gaya Sorotan Baris");
        put("SWAT Operative", "Pasukan SWAT");
        put("Sandy Shores Airfield", "Lapangan Terbang Sandy Shores");
        put("Seatbelt", "Sabuk Pengaman (Anti Terpental)");
        put("Selected Highlight (End)", "Sorotan Baris (Akhir)");
        put("Selected Highlight (Start)", "Sorotan Baris (Awal)");
        put("Selected Row Text", "Teks Baris Terpilih");
        put("Session & Online Guard", "Sesi & Pelindung Online");
        put("Set on Fire", "Bakar Kendaraan");
        put("Show Unavailable Features", "Tampilkan Fitur Tidak Tersedia");
        put("Simple Blackout Mode", "Mode Pemadaman Listrik");
        put("Sit-Ups", "Sit-Up");
        put("Slam It (Increase downforce.)", "Ceperkan Mobil (Tambah Downforce)");
        put("Slidy Tyres", "Ban Licin (Drift)");
        put("Smoking", "Merokok");
        put("Snap To Screen Edge", "Tempel ke Tepi Layar");
        put("Snow On Terrain", "Salju di Daratan");
        put("Snow On Terrain: ON", "Salju di Daratan: AKTIF");
        put("Snow On Terrain: OFF", "Salju di Daratan: NONAKTIF");
        put("Spawn Dynamic Objects", "Spawn Objek Dinamis (Fisika)");
        put("Spawn Entity Into World", "Spawn Objek ke Dunia");
        put("Spawn Invincible", "Spawn dalam Kondisi Kebal");
        put("Spawn Invincible Entities", "Spawn Objek Kebal");
        put("Spawn Persistent", "Spawn Permanen (Misi)");
        put("Spawn Pre-Upgraded", "Spawn Sudah Full Upgrade");
        put("Spawn Random Vehicle", "Spawn Kendaraan Acak");
        put("Spawn Still Peds (Block Fleeing)", "Spawn NPC Diam (Cegah Kabur)");
        put("Speed Unit", "Satuan Kecepatan");
        put("Speedo", "Speedometer");
        put("Speedometer", "Speedometer");
        put("Speed Unit", "Satuan Kecepatan");
        put("Speedometer Position", "Posisi Speedometer");
        put("Speed Number Color", "Warna Angka Kecepatan");
        put("Speed Unit Color", "Warna Satuan Kecepatan");
        put("Nitro / NOS", "Nitro / NOS");
        put("Boost Level", "Level Boost");
        put("NOS Color", "Warna NOS");
        put("Nitro Controls", "Kontrol Nitro");
        put("Gamepad Nitro Button", "Tombol Nitro Gamepad");
        put("Indicator Position", "Posisi Indikator");
        put("Hold Toggle", "Hold Toggle");
        put("Touch Toggle", "Touch Toggle");
        put("1 STREET", "1 STREET");
        put("2 RACE", "2 RACE");
        put("3 OVERDRIVE", "3 OVERDRIVE");
        put("4 HYPER", "4 HYPER");
        put("5 EXTREME", "5 EXTREME");
        put("D-Pad Up", "D-Pad Atas");
        put("D-Pad Down", "D-Pad Bawah");
        put("NITROUS & PANELS", "NITROUS & PANEL");
        put("TP Here (FreeCam) / Flip (Fly)", "TP Sini (FreeCam) / Balik (Fly)");
        put("Fire Nitrous (While Driving)", "Nyalakan Nitrous (Saat Mengemudi)");
        put("Doors, Add-On & Color Panels", "Panel Pintu, Add-On & Warna");
        put("Navigate floating Doors, Add-On Cars/Weapons, Bodyguard, Color Studio & Input dialogs; LB/RB switches tabs.",
            "Navigasi panel Pintu, Mobil/Senjata Add-On, Bodyguard, Studio Warna & dialog Input; LB/RB pindah tab.");
        put("Level Rotation / Carry Distance", "Ratakan Rotasi / Jarak Objek");
        put("R3 / R3 + D-Pad", "R3 / R3 + D-Pad");
        put("Tap R3 to level pitch & roll upright; hold R3 + D-Pad Up/Down to push further or pull closer.",
            "Tekan R3 untuk meratakan rotasi objek; tahan R3 + D-Pad Atas/Bawah untuk menjauhkan atau mendekatkan.");
        put("Drop / Delete Entity", "Jatuhkan / Hapus Objek");
        put("L3 (Configurable)", "L3 (Dapat Diubah)");
        put("Spooner Mode", "Mode Spooner");
        put("Stop Animation", "Hentikan Animasi");
        put("Super Jump", "Lompatan Super");
        put("Super Run", "Lari Super");
        put("SuprKar Mode", "Mode Supercar");
        put("Sweat Level", "Tingkat Keringat");
        put("Tap Outside To Close", "Ketuk Luar Panel untuk Tutup");
        put("Target Build Fingerprint", "Sidik Jari Build Target");
        put("Teleport Gun", "Senjata Teleport");
        put("Teleport Into Closest Vehicle", "Teleport ke Kendaraan Terdekat");
        put("Teleport Into Personal Vehicle", "Teleport ke Kendaraan Pribadi");
        put("Theme Import / Export [Android]", "Impor / Ekspor Tema [Android]");
        put("Time Settings", "Pengaturan Waktu");
        put("Toggle Neons", "Aktifkan Neon");
        put("Toggle OFF Color", "Warna Toggle Nonaktif");
        put("Toggle ON Color", "Warna Toggle Aktif");
        put("Top-Down View", "Kamera Tampak Atas");
        put("Tow Mode (ALPHA)", "Mode Derek (ALPHA)");
        put("Trevor (Story)", "Trevor (Cerita)");
        put("Trevor's Trailer", "Trailer Trevor");
        put("Turn All Off", "Matikan Semua");
        put("UI Scale", "Skala Tampilan (UI)");
        put("Unlimited Special Ability (SP)", "Kemampuan Khusus Tak Terbatas (SP)");
        put("Vanilla Unicorn (Interior)", "Vanilla Unicorn (Interior)");
        put("Vehicle Fireworks", "Kembang Api Kendaraan");
        put("Vehicle Flares", "Suar Kendaraan");
        put("Vehicle Jump", "Lompatan Kendaraan");
        put("Vehicle Minigun", "Minigun Kendaraan");
        put("Vehicle Rockets (RPG)", "Roket RPG Kendaraan");
        put("Vehicle Snowballs", "Bola Salju Kendaraan");
        put("Vertical Margin", "Margin Vertikal");
        put("Vinewood Sign", "Tanda Vinewood");
        put("Walk underwater", "Berjalan di Bawah Air");
        put("Wanted Level", "Level Bintang Polisi");
        put("Waypoint", "Titik Waypoint");
        put("Weapon Damage", "Kerusakan Senjata");
        put("Weather Type", "Jenis Cuaca");
        put("Wind Speed", "Kecepatan Angin");
        put("World Speed", "Kecepatan Dunia");
        put("X Coordinate", "Koordinat X");
        put("Y Coordinate", "Koordinat Y");
        put("Yoga", "Yoga");
        put("Z Coordinate", "Koordinat Z");
        put("Checking...", "Memeriksa...");
        put("Class A Active", "Kelas A Aktif");
        put("Offline / Launcher", "Offline / Launcher");
        put("Zero Network / Local Only", "Tanpa Jaringan / Lokal Saja");
        put("D4 TRAINER V2.6", "D4 TRAINER V2.6");
    }

    private static void initExtraItemsAndOptions() {
        // Extra Menu Item Titles
        put("Ammu-Nation (Downtown)", "Ammu-Nation (Pusat Kota)");
        put("Attach / Detach to Player", "Tempel / Lepas ke Pemain");
        put("Battle Cry", "Teriakan Perang");
        put("Beeker's Garage (Paleto)", "Bengkel Beeker's (Paleto)");
        put("Binco (Vespucci)", "Toko Pakaian Binco (Vespucci)");
        put("Bring Entity to Player", "Tarik Objek ke Pemain");
        put("Burst: Alien Disintegrate", "Efek: Ledakan Alien");
        put("Burst: Clown Smoke", "Efek: Asap Badut");
        put("Burst: Electric Sparks", "Efek: Percikan Listrik");
        put("Burst: Firework Star", "Efek: Bintang Kembang Api");
        put("Burst: Money Rain", "Efek: Hujan Uang");
        put("Cheer", "Sorak Kegirangan");
        put("Clone Selected Entity", "Duplikat Objek Terpilih");
        put("Curse / Swear", "Mengumpat");
        put("Cycle Brakes", "Ganti Rem");
        put("Cycle Fender", "Ganti Fender");
        put("Cycle Horn", "Ganti Klakson");
        put("Cycle Roll Cage / Frame", "Ganti Roll Cage / Rangka");
        put("Cycle Suspension", "Ganti Suspensi");
        put("Cycle Transmission", "Ganti Transmisi");
        put("Cycle Wheels / Rims", "Ganti Velg / Roda");
        put("Diamond Casino Exterior", "Luar Kasino Diamond");
        put("Do Push-Ups", "Lakukan Push-Up");
        put("Do Sit-Ups", "Lakukan Sit-Up");
        put("Do Yoga", "Lakukan Yoga");
        put("Drink Coffee", "Minum Kopi");
        put("Entity Opacity / Alpha", "Transparansi Objek");
        put("Floyd's Apartment", "Apartemen Floyd");
        put("Franklin & Lamar Intro", "Intro Franklin & Lamar");
        put("Franklin's Aunt's House", "Rumah Bibi Franklin");
        put("Franklin's House (Vinewood)", "Rumah Franklin (Vinewood)");
        put("High Altitude Skydive (2500m)", "Terjun Payung Tinggi (2500m)");
        put("Insult", "Menghina");
        put("Looped Particle FX", "Efek Partikel Berulang");
        put("Los Santos Customs (Airport)", "Los Santos Customs (Bandara)");
        put("Los Santos Customs (Burton)", "Los Santos Customs (Burton)");
        put("Los Santos Customs (Harmony)", "Los Santos Customs (Harmony)");
        put("Los Santos Customs (La Mesa)", "Los Santos Customs (La Mesa)");
        put("Michael & Therapist", "Michael & Terapis");
        put("Michael's Mansion", "Rumah Mewah Michael");
        put("Paparazzi Camera", "Kamera Paparazzi");
        put("Ponsonbys (Rockford Hills)", "Toko Ponsonbys (Rockford Hills)");
        put("Prologue: Bank Vault", "Prolog: Brankas Bank");
        put("Say Goodbye", "Ucapkan Selamat Tinggal");
        put("Say Hello", "Ucapkan Halo");
        put("Say Thanks", "Ucapkan Terima Kasih");
        put("Set Waypoint to Player", "Pasang Waypoint di Posisi Pemain");
        put("Shocked", "Terkejut");
        put("Smoke Cigarette", "Hisap Rokok");
        put("Spawn Chop (Dog)", "Munculkan Chop (Anjing)");
        put("Spawn Christmas Tree", "Munculkan Pohon Natal");
        put("Spawn Gold Safe", "Munculkan Brankas Emas");
        put("Spawn SWAT Officer", "Munculkan Petugas SWAT");
        put("Spawn Space Alien", "Munculkan Alien");
        put("Spawn Stunt Tube", "Munculkan Tabung Stunt");
        put("Stop Active Cutscene", "Hentikan Cutscene Aktif");
        put("Stop Current Scenario", "Hentikan Skenario Aktif");
        put("Suburban (Hawick)", "Toko Suburban (Hawick)");
        put("Sunbathe", "Berjemur");
        put("Teleport Player to Entity", "Teleport Pemain ke Objek");
        put("Teleport Up 50m", "Teleport Naik 50m");
        put("Teleport to Ground", "Teleport ke Tanah");
        put("Toggle Entity Collision", "Tabrakan Fisik Objek");
        put("Toggle Entity Gravity", "Gravitasi Objek");
        put("Toggle Entity Invincible", "Objek Kebal");
        put("Toggle Entity Invisible", "Objek Tak Terlihat");
        put("Trevor Intro (Mr. Philips)", "Intro Trevor (Mr. Philips)");
        put("Underwater Mystery Hatch", "Palka Misterius Bawah Laut");
        put("Underwater Sunken UFO", "UFO Tenggelam Bawah Laut");
        put("Use Binoculars", "Gunakan Teropong");
        put("Vanilla Unicorn Office", "Kantor Vanilla Unicorn");
        put("Welding Torch", "Las Listrik");

        // Vehicle Doors & Parts + World Actions + D4 Trainer v2.0 Titles
        put("OPEN ALL DOORS", "BUKA SEMUA PINTU");
        put("CLOSE ALL DOORS", "TUTUP SEMUA PINTU");
        put("FRONT LEFT", "DEPAN KIRI");
        put("FRONT RIGHT", "DEPAN KANAN");
        put("REAR LEFT", "BELAKANG KIRI");
        put("REAR RIGHT", "BELAKANG KANAN");
        put("HOOD", "KAP MESIN");
        put("TRUNK", "BAGASI");
        put("DOORS", "PINTU");
        put("PARTS", "BAGIAN");
        put("DETACH MODE: OFF", "MODE LEPAS: NONAKTIF");
        put("DETACH MODE: ON", "MODE LEPAS: AKTIF");
        put("FRONT BUMPER", "BUMPER DEPAN");
        put("REAR BUMPER", "BUMPER BELAKANG");
        put("WINDOWS DOWN", "TURUNKAN KACA");
        put("WINDOWS UP", "NAIKKAN KACA");
        put("SMASH WINDOWS", "PECAHKAN KACA");
        put("FIX WINDOWS", "PERBAIKI KACA");
        put("POP WINDSCREEN", "LEPAS KACA DEPAN");
        put("CONVERTIBLE ROOF", "ATAP LIPAT");
        put("LOCK DOORS", "KUNCI PINTU");
        put("UNLOCK DOORS", "BUKA KUNCI");
        put("REPAIR ALL", "PERBAIKI SEMUA");
        put("ENGINE TOGGLE", "MESIN ON/OFF");
        put("ENGINE: ON", "MESIN: AKTIF");
        put("ENGINE: OFF", "MESIN: MATI");
        put("VEHICLE EXTRAS", "EKSTRA KENDARAAN");
        put("HAZARD LIGHTS", "LAMPU HAZARD");
        put("Enter a vehicle first", "Masuk ke kendaraan terlebih dahulu");
        put("No nearby vehicle found", "Tidak ada kendaraan terdekat ditemukan");
        put("Turn on radio first", "Nyalakan radio terlebih dahulu");
        put("Teleported into closest vehicle", "Berhasil teleport ke kendaraan terdekat");
        put("No active waypoint set", "Belum ada waypoint yang dipasang");
        put("No active mission objective", "Tidak ada target misi yang aktif");
        put("Teleported to map waypoint", "Berhasil teleport ke waypoint");
        put("Teleported to mission objective", "Berhasil teleport ke target misi");
        put("Teleported 5m forward", "Berhasil teleport 5m ke depan");
        put("Spawns vehicles directly at the player's current position instead of 5m ahead (ON by default).", "Spawn kendaraan tepat di posisi pemain saat ini, bukan 5m di depan (aktif secara default).");
        put("Waiting for Story Mode", "Menunggu Mode Cerita siap");
        put("Not supported on this vehicle", "Tidak didukung di kendaraan ini");
        put("Aim at an entity first", "Bidik objek terlebih dahulu");
        put("Model unavailable", "Model tidak tersedia");
        put("Model not available on 1.61.1", "Model tidak tersedia di 1.61.1");
        put("Model not available on 1.73.0", "Model tidak tersedia di 1.73.0");
        put("Model not available on Safe 1.61.1", "Model tidak tersedia di 1.61.1");
        put("Visual Doors & Parts Panel", "Panel Visual Pintu & Bagian");
        put("BUMPERS & BODY PARTS", "BUMPER & BAGIAN BODI");
        put("WINDOWS & EXTRAS", "KACA & EKSTRA");
        put("Open All Doors", "Buka Semua Pintu");
        put("Close All Doors", "Tutup Semua Pintu");
        put("Front Left Door", "Pintu Depan Kiri");
        put("Front Right Door", "Pintu Depan Kanan");
        put("Rear Left Door", "Pintu Belakang Kiri");
        put("Rear Right Door", "Pintu Belakang Kanan");
        put("Hood", "Kap Mesin");
        put("Trunk", "Bagasi");
        put("Lock / Unlock Doors", "Kunci / Buka Pintu");
        put("Break Front Bumper", "Lepas Bumper Depan");
        put("Break Rear Bumper", "Lepas Bumper Belakang");
        put("Detach Front Left Door", "Lepas Pintu Depan Kiri");
        put("Detach Front Right Door", "Lepas Pintu Depan Kanan");
        put("Detach Rear Left Door", "Lepas Pintu Belakang Kiri");
        put("Detach Rear Right Door", "Lepas Pintu Belakang Kanan");
        put("Detach Hood", "Lepas Kap Mesin");
        put("Detach Trunk", "Lepas Bagasi");
        put("Convertible Roof", "Atap Lipat");
        put("Toggle Vehicle Engine", "Nyalakan / Matikan Mesin");
        put("Repair & Restore All Parts", "Perbaiki & Pulihkan Semua Bagian");
        put("Roll Down All Windows", "Turunkan Semua Kaca");
        put("Roll Up All Windows", "Naikkan Semua Kaca");
        put("Smash All Windows", "Pecahkan Semua Kaca");
        put("Fix All Windows", "Perbaiki Semua Kaca");
        put("Pop Out Windscreen", "Lepas Kaca Depan");
        put("Toggle Extra 1", "Ekstra 1");
        put("Toggle Extra 2", "Ekstra 2");
        put("Toggle Extra 3", "Ekstra 3");
        put("Toggle Extra 4", "Ekstra 4");
        put("Toggle Extra 5", "Ekstra 5");
        put("Toggle Extra 6", "Ekstra 6");
        put("Opened All Doors", "Semua pintu dibuka");
        put("Closed All Doors", "Semua pintu ditutup");
        put("Front Bumper Detached", "Bumper depan dilepas");
        put("Rear Bumper Detached", "Bumper belakang dilepas");
        put("Vehicle Repaired", "Kendaraan diperbaiki");
        put("Windows Rolled Down", "Kaca diturunkan");
        put("Windows Rolled Up", "Kaca dinaikkan");
        put("Windows Smashed", "Kaca dipecahkan");
        put("Windows Fixed", "Kaca diperbaiki");
        put("Windscreen Popped", "Kaca depan dilepas");
        put("WORLD ACTIONS", "AKSI DUNIA");
        put("CONTINUOUS MODES", "MODE BERKELANJUTAN");
        put("Clear Traffic & Peds", "Bersihkan Kendaraan & NPC");
        put("Launch Fireworks Burst", "Luncurkan Kembang Api");
        put("Drop Meteor Strike", "Jatuhkan Meteor");
        put("Bounce Nearby Vehicles", "Lompatkan Kendaraan Terdekat");
        put("Continuous Fireworks", "Kembang Api Terus-Menerus");
        put("Continuous Meteors", "Hujan Meteor Terus-Menerus");
        put("Jump-Around Mode", "Mode Kendaraan Melompat");
        put("Eliminated Nearby Enemies", "Musuh terdekat dilumpuhkan");
        put("Exploded Nearby Vehicles", "Kendaraan terdekat diledakkan");
        put("Area Cleared", "Area dibersihkan");
        put("Fireworks Launched", "Kembang api diluncurkan");
        put("Meteor Strike Triggered", "Serangan meteor dipicu");
        put("Bounced Nearby Vehicles", "Kendaraan terdekat melompat");
        put("VEHICLE EXTRAS", "FITUR TAMBAHAN KENDARAAN");
        put("PLAYER EXTRAS", "FITUR TAMBAHAN PEMAIN");
        put("QUICK WARDROBE", "PAKAIAN CEPAT");
        put("WEAPON EXTRAS", "FITUR TAMBAHAN SENJATA");
        put("SPOONER TOUCH CONTROLS", "KONTROL SENTUH SPOONER");
        put("MISC & CAMERA EXTRAS", "FITUR LAINNYA & KAMERA");
        put("PAINT & WHEELS", "CAT & VELG");
        put("TIME CONTROLS", "KONTROL WAKTU");
        put("QUICK TELEPORTS & LOCATIONS", "TELEPORT CEPAT & LOKASI");
        put("QUICK SPAWN PROPS & ACTORS", "SPAWN CEPAT OBJEK & AKTOR");
        put("Turbo Tuning", "Tuning Turbo");
        put("Xenon Headlights", "Lampu Xenon");
        put("Max Upgrades Applied", "Upgrade maksimal diterapkan");
        put("Vehicle Cloned", "Kendaraan diduplikasi");
        put("Vehicle Flipped Upright", "Kendaraan dibalikkan");
        put("All Tyres Burst", "Semua ban dipecahkan");
        put("All Tyres Fixed", "Semua ban diperbaiki");
        put("All Extra Toggles Reset", "Semua fitur tambahan direset");
        put("Reset All Extra Toggles", "Reset Semua Fitur Tambahan");
        put("Spawn at Player Position", "Spawn di Posisi Pemain");
        put("Make Vehicle Saveable (Garage)", "Siapkan Kendaraan Simpan Garasi");
        put("Vehicle ready to save in garage", "Kendaraan siap disimpan di garasi");
        put("Vehicle Doors & Parts Panel", "Panel Pintu & Bagian Kendaraan");
        put("Open visual Vehicle Doors & Parts controller.", "Buka kontrol visual Pintu & Bagian Kendaraan.");
        put("Full LSC upgrades, spoilers, bumpers, neons, paint, tint & plates.",
            "Upgrade LSC lengkap, spoiler, bumper, neon, cat, kaca film & plat.");
        put("Bulletproof", "Kebal Peluru");
        put("Fireproof", "Kebal Api");
        put("Explosion-Proof", "Kebal Ledakan");
        put("Collision-Proof", "Kebal Tabrakan");
        put("Melee-Proof", "Kebal Pukulan");
        put("Drown-Proof", "Kebal Tenggelam");
        put("Headshot Proof", "Kebal Headshot");
        put("Tiny Player", "Pemain Mini");
        put("Freeze Player Position", "Bekukan Posisi Pemain");
        put("Scuba & Infinite Breath", "Scuba & Napas Tak Terbatas");
        put("Fast Health Recharge", "Pemulihan Darah Cepat");
        put("Superman Flight Mode", "Mode Terbang Superman");
        put("Wetness Level", "Tingkat Kebasahan");
        put("Give Parachute & Reserve", "Berikan Parasut & Cadangan");
        put("Refill Health & Armor", "Isi Penuh Darah & Armor");
        put("Secondary Paint", "Cat Sekunder");
        put("Pearlescent Tint", "Kilau Pearlescent");
        put("Wheel Rim Color", "Warna Velg");
        put("Paint Finish", "Jenis Cat");
        put("Custom RGB Paint", "Cat RGB Kustom");
        put("Tyre Smoke Color", "Warna Asap Ban");
        put("Headlights Mode", "Mode Lampu Depan");
        put("Plate Text Preset", "Teks Plat Kustom");
        put("Vehicle Dirt Level", "Tingkat Kotor Kendaraan");
        put("Instant Nitro Boost", "Dorongan Nitro Instan");
        put("Instant Full Brake", "Rem Berhenti Seketika");
        put("Infinite Rocket Boost", "Boost Roket Tak Terbatas");
        put("Rainbow Neon Underglow", "Neon Bawah Pelangi");
        put("Drift / Low Grip Mode", "Mode Drift / Ban Licin");
        put("Heavy Armor & Strong Axles", "Armor Berat & As Roda Kuat");
        put("Switch Vehicle Seat", "Pindah Kursi Kendaraan");
        put("Trigger Vehicle Alarm", "Nyalakan Alarm Mobil");
        put("Triggerbot (Auto-Aim Fire)", "Triggerbot (Tembak Otomatis)");
        put("Bullet Swap (Projectile Gun)", "Ganti Proyektil Peluru");
        put("Ped & Animal Shooter Gun", "Senjata Penembak NPC & Hewan");
        put("TriggerFX Impact Gun", "Senjata Efek Partikel");
        put("Force Launch Gun", "Senjata Pelontar");
        put("Soul-Switch Gun (SP)", "Senjata Tukar Tubuh (SP)");
        put("Infinite Reserve Ammo", "Peluru Cadangan Tak Terbatas");
        put("Invisible Weapon", "Senjata Tak Terlihat");
        put("Pause In-Game Clock", "Jeda Waktu Game");
        put("Sync With System Time", "Sinkron Waktu Perangkat");
        put("World Speed (Slow-Motion)", "Kecepatan Dunia (Slow-Mo)");
        put("Traffic Density", "Kepadatan Lalu Lintas");
        put("Pedestrian Density", "Kepadatan Pejalan Kaki");
        put("Hide Full HUD & Radar", "Sembunyikan Seluruh HUD & Radar");
        put("Expanded Big Minimap", "Perbesar Minimap");
        put("Camera View Mode", "Mode Sudut Kamera");
        put("Cinematic Camera", "Kamera Sinematik");
        put("Stop Camera Shake", "Hentikan Guncangan Kamera");
        put("Max Upgrade Vehicle", "Upgrade Maksimal Kendaraan");
        put("Cycle Spoiler", "Ganti Spoiler");
        put("Cycle Front Bumper", "Ganti Bumper Depan");
        put("Cycle Rear Bumper", "Ganti Bumper Belakang");
        put("Cycle Side Skirts", "Ganti Side Skirt");
        put("Cycle Exhaust", "Ganti Knalpot");
        put("Cycle Grille", "Ganti Grille");
        put("Cycle Hood", "Ganti Kap Mesin");
        put("Cycle Roof", "Ganti Atap");
        put("Cycle Livery", "Ganti Livery");
        put("Toggle Turbo", "Aktifkan Turbo");
        put("Toggle Xenon Headlights", "Lampu Xenon");
        put("Xenon Color", "Warna Xenon");
        put("Window Tint", "Kaca Film");
        put("Primary Paint", "Cat Utama");
        put("Neon Underglow", "Lampu Neon Bawah");
        put("Wheel Type", "Tipe Velg");
        put("Bulletproof Tyres", "Ban Anti Peluru");
        put("Plate Style", "Gaya Plat Nomor");
        put("Clone Vehicle", "Duplikat Kendaraan");
        put("Flip Upright", "Balikkan Kendaraan");
        put("Interior Light", "Lampu Kabin");
        put("Vehicle Siren", "Sirene Kendaraan");
        put("Turn Signals", "Lampu Sein");
        put("Burst All Tyres", "Pecahkan Semua Ban");
        put("Fix All Tyres", "Perbaiki Semua Ban");
        put("Torque Multiplier", "Pengali Torsi");
        put("Top Speed Boost", "Tambahan Kecepatan Maks");
        put("Vehicle Fly (Touch Controls)", "Terbang Kendaraan (Kontrol Sentuh)");
        put("FreeCam (Touch Controls)", "FreeCam (Kontrol Sentuh)");
        put("No-Clip Air Walk (Touch Controls)", "No-Clip Terbang (Kontrol Sentuh)");
        put("Player Mood", "Ekspresi Wajah");
        put("Walking Style", "Gaya Berjalan");
        put("Night Vision", "Penglihatan Malam");
        put("Thermal Vision", "Penglihatan Termal");
        put("Screen Filter (Timecycle)", "Filter Layar (Timecycle)");
        put("Hair / Head", "Rambut / Kepala");
        put("Torso / Arms", "Lengan / Tubuh");
        put("Legs / Pants", "Celana");
        put("Shoes", "Sepatu");
        put("Tops / Jacket", "Baju / Jaket");
        put("Hat", "Topi");
        put("Glasses", "Kacamata");
        put("Cycle Hair / Head", "Ganti Rambut / Kepala");
        put("Cycle Torso / Arms", "Ganti Lengan / Tubuh");
        put("Cycle Legs / Pants", "Ganti Celana");
        put("Cycle Shoes", "Ganti Sepatu");
        put("Cycle Tops / Jacket", "Ganti Baju / Jaket");
        put("Cycle Hat", "Ganti Topi");
        put("Cycle Glasses", "Ganti Kacamata");
        put("Randomize Outfit", "Acak Pakaian");
        put("Reset Default Outfit", "Reset Pakaian Bawaan");
        put("Clean & Dry Player", "Bersihkan Pemain");
        put("Ghost Rider Mode", "Mode Ghost Rider");
        put("Super Swim", "Renang Super");
        put("Ragdoll Now", "Jatuh Ragdoll");
        put("Suicide", "Bunuh Diri");
        put("Add $100,000 Cash (SP)", "Tambah Uang $100.000 (SP)");
        put("Add $1,000,000 Cash (SP)", "Tambah Uang $1.000.000 (SP)");
        put("Gravity Gun (Touch HUD)", "Senjata Gravitasi (HUD Sentuh)");
        put("Forge Gun (Touch HUD)", "Senjata Forge (HUD Sentuh)");
        put("Magnet Gun", "Senjata Magnet");
        put("Vehicle Shooter Gun", "Senjata Penembak Kendaraan");
        put("Ped Revival Gun", "Senjata Penghidup NPC");
        put("Kaboom Impact Gun", "Senjata Peluru Ledakan");
        put("One-Hit Kill", "Sekali Tembak Mati");
        put("Auto-Kill Nearby Enemies", "Otomatis Bunuh Musuh Dekat");
        put("Remove All Weapons", "Hapus Semua Senjata");
        put("Weapon Tint", "Warna Senjata");
        put("Attach All Weapon Mods", "Pasang Semua Aksesoris Senjata");
        put("Spooner Touch Controller", "Kontrol Sentuh Spooner");
        put("Spooner Mode (FreeCam)", "Mode Spooner (FreeCam)");
        put("Spawn Stunt Ramp", "Munculkan Ramp Stunt");
        put("Spawn Shipping Container", "Munculkan Kontainer");
        put("Spawn Explosive Barrel", "Munculkan Barel Peledak");
        put("Spawn Alien UFO", "Munculkan UFO Alien");
        put("Select Entity In Front", "Pilih Objek Di Depan");
        put("Freeze / Unfreeze Entity", "Bekukan / Cairkan Objek");
        put("Drop Entity to Ground", "Jatuhkan Objek ke Tanah");
        put("Delete Selected Entity", "Hapus Objek Terpilih");
        put("Delete All Spawned", "Hapus Semua Objek Dibuat");
        put("North Yankton", "North Yankton");
        put("USS Luxington Carrier", "Kapal Induk USS Luxington");
        put("Super Yacht", "Kapal Pesiar Super");
        put("Cluckin' Bell Factory", "Pabrik Cluckin' Bell");
        put("Vangelico Jewelry Store", "Toko Perhiasan Vangelico");
        put("Pillbox Hill Hospital", "Rumah Sakit Pillbox Hill");
        put("Coroner Morgue", "Kamar Mayat Coroner");
        put("Lifeinvader Office", "Kantor Lifeinvader");
        put("Cargo Ship", "Kapal Kargo");
        put("Cloud Hat Style", "Gaya Awan Langit");
        put("EMP Blackout Mode", "Mode Pemadaman EMP");
        put("Pedestrian Riot Mode", "Mode Kerusuhan Warga");
        put("Freeze Nearby Peds", "Bekukan NPC Terdekat");
        put("Kill Nearby Enemies", "Bunuh Musuh Terdekat");
        put("Explode Nearby Vehicles", "Ledakkan Kendaraan Terdekat");
        put("Fireworks Show", "Pertunjukan Kembang Api");
        put("Meteor Shower", "Hujan Meteor");
        put("Jump-Around Vehicles", "Kendaraan Melompat");
        put("Mobile Radio", "Radio Portabel");
        put("Skip Radio Track", "Lewati Lagu Radio");
        put("Hide Radar / Minimap", "Sembunyikan Radar / Minimap");
        put("Stop Cutscene", "Hentikan Cutscene");
        put("Fake Wanted Level", "Level Bintang Palsu");
        put("Live Aspect Ratio", "Rasio Aspek Langsung");

        // Touch HUD, Gamepad Guide & Option Values
        put("FREECAM", "FREECAM");
        put("NO-CLIP", "NO-CLIP");
        put("VEH FLY", "TERBANG");
        put("SPOONER", "SPOONER");
        put("GRAVITY GUN", "GRAVITASI");
        put("FORGE GUN", "FORGE");
        put("FLY", "TERBANG");
        put("STEER", "ARAH");
        put("MOVE", "GERAK");
        put("LOOK", "LIHAT");
        put("ROTATE", "PUTAR");
        put("UP", "NAIK");
        put("DOWN", "TURUN");
        put("NEAR", "DEKAT");
        put("FAR", "JAUH");
        put("TP HERE", "TP SINI");
        put("GRAB", "AMBIL");
        put("GRAB / CARRY", "AMBIL / BAWA");
        put("SELECT", "PILIH");
        put("CAM", "KAMERA");
        put("OBJ", "OBJEK");
        put("MENU", "MENU");
        put("Swipe screen to look", "Geser layar untuk arahkan kamera");
        put("GRAB / DROP", "AMBIL / LEPAS");
        put("PICK / DROP", "PILIH / LEPAS");
        put("THROW", "LEMPAR");
        put("SNAP", "TANAH");
        put("LOCK", "KUNCI");
        put("DEL", "HAPUS");
        put("LAUNCH", "LEMPAR");
        put("PULL", "TARIK");
        put("PUSH", "DORONG");
        put("FREEZE", "BEKU");
        put("DROP", "LEPAS");
        put("CLONE", "DUPLIKAT");
        put("FLIP", "BALIK");
        put("EXIT", "KELUAR");
        put("MENU NAVIGATION", "NAVIGASI MENU");
        put("FREECAM / NO-CLIP / VEH FLY", "FREECAM / NO-CLIP / TERBANG");
        put("OBJECT SPOONER", "OBJECT SPOONER");
        put("GRAVITY GUN & FORGE GUN", "SENJATA GRAVITASI & FORGE");
        put("Open / Close Menu", "Buka / Tutup Menu");
        put("Move Selection", "Pindah Pilihan");
        put("Select / Toggle", "Pilih / Aktifkan");
        put("Back / Close", "Kembali / Tutup");
        put("Switch Category Tabs", "Ganti Tab Kategori");
        put("Fast Scroll (5 Rows)", "Gulir Cepat (5 Baris)");
        put("Pin / Unpin Favourite", "Sematkan / Hapus Favorit");
        put("Peek Through Overlay", "Intip Layar Game");
        put("Move / Fly Direction", "Arah Gerak / Terbang");
        put("Look / Pitch & Yaw", "Lihat / Sudut Arah");
        put("Ascend / Descend", "Naik / Turun");
        put("Slower / Faster Speed", "Pelan / Cepat");
        put("Teleport Here (FreeCam)", "Teleport ke Sini (FreeCam)");
        put("Exit Active Mode", "Keluar Mode Aktif");
        put("Switch Cam / Object Mode", "Ganti Mode Kamera / Objek");
        put("Switches between flying Spooner FreeCam (CAM) and precision entity movement (OBJ).",
            "Berpindah antara terbang FreeCam Spooner (KAMERA) dan geser/putar objek presisi (OBJEK).");
        put("Grabs/carries aimed entity in CAM mode or selects entity in OBJ mode.",
            "Ambil/bawa objek bidikan di mode KAMERA atau pilih objek di mode OBJEK.");
        put("Detach camera and explore freely: swipe screen to look + touch Move/Altitude/TP controls.",
            "Lepas kamera untuk menjelajah bebas: geser layar untuk melihat + kontrol sentuh Gerak/Tinggi/TP.");
        put("Menyoo-style Spooner FreeCam with crosshair: swipe screen to look, grab/carry, switch CAM/OBJ, clone, lock & delete.",
            "FreeCam Spooner ala Menyoo dengan bidikan: geser layar untuk melihat, ambil/bawa objek, ganti KAMERA/OBJEK, duplikat, kunci & hapus.");
        put("Grab / Select Entity", "Ambil / Pilih Objek");
        put("Move / Rotate Entity", "Geser / Putar Objek");
        put("Roll Left / Right", "Miring Kiri / Kanan");
        put("Clone / Lock Freeze", "Duplikat / Bekukan");
        put("Grab / Pick / Drop", "Ambil / Lepas Objek");
        put("Throw (Grav) / Snap (Forge)", "Lempar (Grav) / Tanah (Forge)");
        put("Freeze in Mid-Air (Forge)", "Bekukan di Udara (Forge)");
        put("Push Further / Pull Closer", "Dorong Jauh / Tarik Dekat");
        put("Rotate Held Entity (Forge)", "Putar Objek (Forge)");
        put("Gamepad Trigger Set", "Pengaturan Pemicu Gamepad");
        put("Gamepad Support", "Dukungan Gamepad");
        put("Open / Close Menu Trigger", "Pemicu Buka / Tutup Menu");
        put("Function Trigger Slots (1-8)", "Slot Pemicu Fungsi (1-8)");
        put("Block Game Input in Menu", "Blokir Input Game di Menu");
        put("Left Stick Menu Navigation", "Navigasi Menu Analog Kiri");
        put("Gamepad FreeCam / Fly / Spooner", "Gamepad FreeCam / Terbang / Spooner");
        put("Reset Gamepad Trigger Defaults", "Reset Bawaan Pemicu Gamepad");
        put("Gamepad triggers reset to defaults", "Pemicu gamepad dikembalikan ke bawaan");
        put("Same input as Open/Close Menu trigger", "Input sama dengan pemicu Buka/Tutup Menu");
        put("Note: LB + D-Pad conflicts with GTA V Weapon Wheel", "Catatan: LB + D-Pad bentrok dengan Roda Senjata GTA V");
        put("Pinned to Favourites", "Disematkan ke Favorit");
        put("Removed from Favourites", "Dihapus dari Favorit");
        put("Controller mode exited", "Mode kontroler ditutup");
        put("Feature unavailable", "Fitur tidak tersedia");
        put("D-Pad/Stick: Move | A: OK | B: Back | LB/RB: Tabs | LT/RT: Page | X: Fav | Y: Peek",
            "D-Pad/Stick: Gerak | A: Pilih | B: Kembali | LB/RB: Tab | LT/RT: Halaman | X: Fav | Y: Intip");
        put("Left Stick", "Analog Kiri");
        put("Right Stick", "Analog Kanan");
        put("D-Pad / L-Stick", "D-Pad / Analog Kiri");
        put("D-Pad Up / Down", "D-Pad Atas / Bawah");
        put("L-Stick / R-Stick", "Analog Kiri / Kanan");

        // Option Values (Rendered at O(1) via trExact without mutating native e.d.q!)
        put("Disabled", "Nonaktif");
        put("None", "Tidak Ada");
        put("Stock", "Standar");
        put("0% Ghost", "0% Transparan");
        put("100% Solid", "100% Solid");
        put("Morning", "Pagi");
        put("Noon", "Siang");
        put("Afternoon", "Sore");
        put("Night", "Malam");
        put("PRESETS", "PRESET WAKTU");
        put("Sunrise (06:00)", "Matahari Terbit (06:00)");
        put("Noon (12:00)", "Siang (12:00)");
        put("Sunset (19:00)", "Matahari Terbenam (19:00)");
        put("Night (23:00)", "Malam (23:00)");
        put("Set in-game hour (0-23).", "Atur jam di dalam game (0-23).");
        put("Set in-game minute (0-59).", "Atur menit di dalam game (0-59).");
        put("Sets in-game time to 06:00 (Sunrise / Morning).", "Mengatur waktu game ke 06:00 (Matahari Terbit / Pagi).");
        put("Sets in-game time to 12:00 (Noon / Midday).", "Mengatur waktu game ke 12:00 (Siang).");
        put("Sets in-game time to 19:00 (Sunset / Evening).", "Mengatur waktu game ke 19:00 (Matahari Terbenam / Sore).");
        put("Sets in-game time to 23:00 (Night / Midnight).", "Mengatur waktu game ke 23:00 (Malam).");
        put("Time set to Sunrise (06:00)", "Waktu diatur ke Matahari Terbit (06:00)");
        put("Time set to Noon (12:00)", "Waktu diatur ke Siang (12:00)");
        put("Time set to Sunset (19:00)", "Waktu diatur ke Matahari Terbenam (19:00)");
        put("Time set to Night (23:00)", "Waktu diatur ke Malam (23:00)");
        put("Browse installed character & skin dlc.rpf mods.", "Telusuri folder dlc.rpf mod skin & model karakter tambahan.");
        put("Scanning dlc.rpf mods...", "Memindai mod dlc.rpf...");
        put("Looking for installed character & skin dlc.rpf folders.", "Mencari folder dlc.rpf mod skin & model karakter terpasang.");
        put("No character/skin dlc.rpf mods found", "Tidak ada mod dlc.rpf karakter/skin ditemukan");
        put("Install character or skin dlc.rpf mods via Launcher Mods Manager or mods/ folder.", "Instal mod karakter atau skin dlc.rpf lewat Mods Manager Launcher atau folder mods/.");
        put("character models", "model karakter");
        put("Apply character model from", "Terapkan model karakter dari");
        put("Refresh Mod List", "Muat Ulang Daftar Mods");
        put("Refresh Mods List", "Muat Ulang Daftar Mods");
        put("Rescan dlc.rpf folders for newly installed character & skin mods.", "Pindai ulang folder dlc.rpf untuk mod karakter & skin yang baru dipasang.");
        put("Always On", "Selalu Nyala");
        put("High Beams", "Lampu Jauh");
        put("Aiming", "Membidik");
        put("Angry", "Marah");
        put("Happy", "Senang");
        put("Injured", "Terluka");
        put("Stressed", "Stres");
        put("Sulking", "Cemberut");
        put("Drunk", "Mabuk");
        put("Fat", "Gemuk");
        put("Female", "Wanita");
        put("Gangster", "Gangster");
        put("Hobo", "Gelandangan");
        put("Swagger", "Santai");
        put("Tough Guy", "Gagah");
        put("Analogue", "Analog");
        put("Digital", "Digital");
        put("ExtraSunny", "Sangat Cerah");
        put("Clear", "Cerah");
        put("Clouds", "Berawan");
        put("Smog", "Kabut Asap");
        put("Foggy", "Berkabut");
        put("Overcast", "Mendung");
        put("Rain", "Hujan");
        put("Thunder", "Badai Petir");
        put("Clearing", "Reda");
        put("Snow", "Salju");
        put("Blizzard", "Badai Salju");
        put("Xmas", "Salju Natal");
        put("Halloween", "Halloween");
        put("Lower (Moon)", "Rendah (Bulan)");
        put("Zero", "Nol (Melayang)");
        put("Push Out", "Dorong Keluar");
        put("Destroy", "Hancurkan");
        put("Fix Only", "Perbaiki Saja");
        put("Wash Only", "Cuci Saja");
        put("Tap", "Ketuk");
        put("Hold", "Tahan");
        put("Left", "Kiri");
        put("Right", "Kanan");
        put("Hazards", "Hazard");
        put("Top Right", "Kanan Atas");
        put("Top Left", "Kiri Atas");
        put("Bottom Left", "Kiri Bawah");
        put("Bottom Right", "Kanan Bawah");
        put("Bottom Sheet", "Panel Bawah");
        put("Full Panel", "Panel Penuh");
        put("Circle", "Lingkaran");
        put("Rounded", "Membulat");
        put("Pill", "Kapsul");
        put("Square", "Kotak");
        put("Flat", "Datar");
        put("Outlined", "Garis Tepi");
        put("Filled", "Penuh");
        put("Drill-Down", "Submenu");
        put("Accordion", "Akordeon");
        put("Third Person Near", "Orang Ketiga Dekat");
        put("Third Person Mid", "Orang Ketiga Sedang");
        put("Third Person Far", "Orang Ketiga Jauh");
        put("First Person", "Orang Pertama");
        put("Clear Custom RGB", "Hapus RGB Kustom");
        put("Black", "Hitam");
        put("White", "Putih");
        put("Red", "Merah");
        put("Blue", "Biru");
        put("Green", "Hijau");
        put("Yellow", "Kuning");
        put("Orange", "Oranye");
        put("Purple", "Ungu");
        put("Pink", "Pink");
        put("Cyan", "Cyan");
        put("Gold", "Emas");
        put("Platinum", "Platinum");
        put("Chrome", "Krom");
        put("Matte", "Doff (Matte)");
        put("Metal", "Logam");
        put("Metallic", "Metalik");
        put("Pearl", "Mutiara");
        put("Graphite", "Grafit");
        put("Pure Black", "Hitam Pekat");
        put("Pure White", "Putih Murni");
        put("Matte Black", "Hitam Doff");
        put("Metallic Black", "Hitam Metalik");
        put("Stealth Black", "Hitam Siluman");
        put("Ice White", "Putih Es");
        put("Ice Cyan", "Sian Es");
        put("Electric Blue", "Biru Elektrik");
        put("Midnight Blue", "Biru Tengah Malam");
        put("Ultra Blue", "Biru Ultra");
        put("Midnight Violet", "Ungu Tengah Malam");
        put("Schafter Purple", "Ungu Schafter");
        put("Crimson Red", "Merah Krimson");
        put("Formula Red", "Merah Formula");
        put("Torino Red", "Merah Torino");
        put("Bright Green", "Hijau Terang");
        put("Lime Green", "Hijau Limau");
        put("Mint Green", "Hijau Mint");
        put("Neon Green", "Hijau Neon");
        put("Toxic Green", "Hijau Toksik");
        put("Candy Pink", "Merah Muda Permen");
        put("Hot Pink", "Merah Muda Cerah");
        put("Pony Pink", "Merah Muda Poni");
        put("Race Yellow", "Kuning Balap");
        put("Sunrise Orange", "Oranye Senja");
        put("Sunset Gold", "Emas Senja");
        put("Brushed Gold", "Emas Sikat");
        put("Blacklight", "Sinar UV");
        put("Light Smoke", "Gelap Tipis");
        put("Dark Smoke", "Gelap Pekat");
        put("Limo", "Gelap Limo");
        put("Blue/White 1", "Biru/Putih 1");
        put("Blue/White 2", "Biru/Putih 2");
        put("Blue/White 3", "Biru/Putih 3");
        put("Yellow/Black", "Kuning/Hitam");
        put("Yellow/Blue", "Kuning/Biru");
        put("Army", "Militer");
        put("Business", "Bisnis");
        put("High End", "Mewah");
        put("Lowrider", "Lowrider");
        put("Offroad", "Offroad");
        put("Sport", "Sport");
        put("Tuner", "Tuner");
        put("Bike", "Motor");
        put("Alien Energy", "Energi Alien");
        put("Alien Plasma", "Plasma Alien");
        put("Clown Burst", "Asap Badut");
        put("Electric Sparks", "Percikan Listrik");
        put("Fire", "Api");
        put("Firework", "Kembang Api");
        put("Firework Stars", "Bintang Kembang Api");
        put("Fireworks", "Kembang Api");
        put("Flare", "Suar");
        put("Golden Shower", "Hujan Emas");
        put("Grenade", "Granat");
        put("Molotov", "Molotov");
        put("Money Rain", "Hujan Uang");
        put("RPG Rocket", "Roket RPG");
        put("Railgun", "Railgun");
        put("Snowball", "Bola Salju");
        put("Water Splash", "Percikan Air");
        put("Clear 01", "Cerah 01");
        put("Cloudy 01", "Berawan 01");
        put("Snowy 01", "Bersalju 01");
        put("Stormy 01", "Badai 01");
        put("Altostratus", "Awan Altostratus");
        put("Cirrus", "Awan Cirrus");
        put("Contrails", "Jejak Pesawat");
        put("Horizon", "Cakrawala");
        put("Nimbus", "Awan Nimbus");
        put("Puffs", "Awan Gumpal");
        put("Wispy", "Awan Tipis");
        put("God Mode", "Mode Kebal (God Mode)");
        put("Heal & Full Armor", "Pulihkan Darah & Armor Penuh");
        put("Horn Boost", "Boost Klakson");
        put("Infinite Clip", "Magazin Tak Terbatas");
        put("Max Ammo", "Peluru Maksimal");
        put("Player Invisibility", "Pemain Tak Terlihat");
        put("Rainbow Vehicle", "Kendaraan Pelangi");
        put("Repair & Wash Vehicle", "Perbaiki & Cuci Kendaraan");
        put("Teleport Forward", "Teleport Maju");
        put("Teleport to Closest Vehicle", "Teleport ke Kendaraan Terdekat");
        put("Teleport to Waypoint", "Teleport ke Waypoint");
        put("Vehicle God Mode", "Kendaraan Kebal");
        put("Vehicle Super Jump", "Lompatan Super Kendaraan");
        put("Dark", "Gelap");
        put("Light", "Terang");
        put("Ocean", "Samudra");
        put("Forest", "Hutan");
        put("Ember", "Bara Api");
        put("High Contrast", "Kontras Tinggi");
        put("Midnight Cyan", "Midnight Cyan");
        put("Obsidian", "Obsidian");
        put("Arctic", "Arctic");
        put("Emerald", "Emerald");
        put("Violet Pulse", "Violet Pulse");
        put("Monochrome", "Monochrome");
        put("Search features...", "Cari fitur...");
        put("No active cheats right now", "Tidak ada cheat aktif saat ini");
        put("All active cheats disabled", "Semua cheat aktif dimatikan");
        put("Theme reset to Midnight Cyan default", "Tema direset ke bawaan Midnight Cyan");
        put("Imported", "Diimpor");
    }

    private static void initBodyguardAndPanels() {
        // 22 Vehicle Categories & AddOnCarPanel
        put("Super", "Super");
        put("Sports", "Sport");
        put("Sports Classics", "Sport Klasik");
        put("Muscle", "Muscle");
        put("Coupes", "Coupe");
        put("Sedans", "Sedan");
        put("SUVs", "SUV");
        put("Off-Road", "Off-Road");
        put("Compacts", "Kompak");
        put("Motorcycles", "Motor");
        put("Helicopters", "Helikopter");
        put("Planes", "Pesawat");
        put("Military", "Militer");
        put("Emergency", "Darurat");
        put("Service", "Layanan");
        put("Boats", "Perahu & Kapal");
        put("Industrial", "Industri");
        put("Commercial", "Komersial");
        put("Vans", "Van");
        put("Utility", "Utilitas");
        put("Cycles", "Sepeda");
        put("Open Wheel", "Balap Formula");
        put("ALL CATEGORIES", "SEMUA KATEGORI");
        put("BACK TO MY ADD ON CARS", "KEMBALI KE MOBIL ADD-ON");
        put("ADD CUSTOM CAR TO LIST", "TAMBAH MOBIL KUSTOM KE DAFTAR");
        put("Title (e.g. Lada Vesta)", "Nama Mobil (mis. Avanza)");
        put("Model code (e.g. vesta)", "Kode Model (mis. vesta)");
        put("No saved cars yet.", "Belum ada mobil tersimpan.");
        put("No saved add-on cars. Open Manage Car List to add.",
            "Belum ada mobil add-on. Buka Kelola Daftar Mobil untuk menambah.");
        put("Enter Title and Model Code", "Masukkan Nama dan Kode Model");
        put("Add or remove custom add-on vehicles.", "Tambah atau hapus kendaraan add-on kustom.");
        put("Select a vehicle category.", "Pilih kategori kendaraan.");
        put("Tap a vehicle to spawn using Spawn Settings.",
            "Ketuk kendaraan untuk spawn sesuai Pengaturan Spawn.");
        put("Tap a saved car to spawn using Spawn Settings.",
            "Ketuk mobil tersimpan untuk spawn sesuai Pengaturan Spawn.");
        put("Vehicle spawner unavailable", "Spawner kendaraan tidak tersedia");
        put("Model unsupported on mobile (crash prevented)", "Model tidak didukung di mobile (crash dicegah)");
        put("Add-on not mounted in game (check dlclist.xml / mods)", "Add-on belum ter-mount di game (cek dlclist.xml / mods)");
        put("Spawning vehicle", "Memunculkan kendaraan");
        put("Invalid vehicle model name", "Nama model kendaraan tidak valid");

        // Bodyguard UI & Catalog (concise Indonesian labels + multi-line wrapping = zero truncation)
        put("ACTIVE SQUAD (0)", "PASUKAN AKTIF (0)");
        put("ALIVE", "HIDUP");
        put("DEAD", "MATI");
        put("MISSING", "HILANG");
        put("APPEARANCE", "TAMPILAN");
        put("AUTO-RESPAWN & RECOVERY", "RESPAWN & PEMULIHAN");
        put("COMBAT", "PERTEMPURAN");
        put("CUSTOM MODEL NAME OR HASH", "NAMA MODEL / HASH KUSTOM");
        put("DISMISS", "BUBAR");
        put("DISMISS ALL", "BUBARKAN SEMUA");
        put("DUP", "DUP");
        put("FOLLOW", "IKUTI");
        put("FORMATION & FOLLOW", "FORMASI & IKUTI");
        put("GLOBAL", "GLOBAL");
        put("HEAL", "HEAL");
        put("HOLD", "TAHAN");
        put("ATTACK", "SERANG");
        put("CEASE FIRE", "TAHAN TEMBAK");
        put("LOAD", "MUAT");
        put("PED MODEL (GLOBAL)", "MODEL NPC (GLOBAL)");
        put("PHYSICAL", "FISIK");
        put("PRESET", "PRESET");
        put("PROFILES", "PROFIL");
        put("QUICK COMMANDS", "PERINTAH CEPAT");
        put("RELATIONSHIPS", "HUBUNGAN");
        put("REN", "NAMA");
        put("RESET GLOBAL SETTINGS TO DEFAULT", "RESET KE BAWAAN");
        put("REVERT GLOBAL", "RESET GLOBAL");
        put("SAVE NEW", "SIMPAN");
        put("SET", "ATUR");
        put("SPAWN QUANTITY", "JUMLAH SPAWN");
        put("SWAP", "GANTI");
        put("SYNC", "SINKRON");
        put("USE", "PAKAI");
        put("VEHICLES", "KENDARAAN");
        put("WEAPONS", "SENJATA");
        put("Accuracy", "Akurasi");
        put("Allow Drive-By", "Tembak dari Mobil");
        put("Allow Drive-By Shooting", "Tembak dari Mobil");
        put("Always Friend", "Selalu Teman");
        put("Ammo", "Peluru");
        put("Ammo Count", "Jumlah Peluru");
        put("Anti-Ragdoll", "Anti Ragdoll");
        put("Armor", "Armor");
        put("Attachments", "Aksesoris");
        put("Attachments & tints apply automatically only to compatible firearms.",
            "Aksesoris & warna otomatis diterapkan hanya pada senjata yang kompatibel.");
        put("Attack Target", "Serang Target");
        put("Auto-Replace Missing/Stuck", "Auto-Ganti Hilang/Macet");
        put("Auto-Respawn Dead", "Auto-Respawn Mati");
        put("Auto-TP Distance", "Jarak Auto-TP");
        put("Auto-Teleport If Far", "Auto-TP Jika Jauh");
        put("Blip Color", "Warna Ikon Peta");
        put("Bodyguard settings reset to defaults", "Pengaturan pengawal dikembalikan ke bawaan");
        put("Cease Fire", "Tahan Tembak");
        put("Combat Ability", "Kemampuan Tempur");
        put("Combat Movement", "Gerak Tempur");
        put("Combat Range", "Jarak Tempur");
        put("Custom overhead label...", "Label nama di atas kepala...");
        put("Custom ped model / hash...", "Kode model NPC / hash kustom...");
        put("Dismiss All", "Bubarkan Semua");
        put("Edit name above, then tap APPLY", "Ubah nama di atas, lalu ketuk TERAPKAN");
        put("Enter a valid ped model or hash", "Masukkan nama model NPC atau hash yang valid");
        put("Enter ped model name or hex/int hash", "Masukkan nama model NPC atau hash hex/angka");
        put("Fight Police", "Lawan Polisi");
        put("Follow", "Ikuti");
        put("Follow Distance", "Jarak Ikuti");
        put("Follow Speed", "Kecepatan Ikuti");
        put("Formation", "Formasi");
        put("Friendly Fire", "Tembak Rekan");
        put("Global model changes apply on next spawn. Tap a bodyguard in Active Squad to swap model live.",
            "Perubahan model global berlaku pada spawn berikutnya. Ketuk pengawal di Pasukan Aktif untuk ganti langsung.");
        put("Heal All", "Heal Semua");
        put("Health", "Kesehatan");
        put("Hold Pos", "Tahan Posisi");
        put("Infinite Ammo", "Peluru Unlimited");
        put("Invincible", "Kebal");
        put("Launch Story mode to spawn bodyguards.", "Masuk ke Mode Cerita untuk memanggil pengawal.");
        put("Map Blip", "Ikon Peta");
        put("Model Preset", "Preset Model");
        put("Model swap respawns this slot in-place while preserving overrides.",
            "Ganti model akan respawn slot ini di tempat dengan tetap menjaga pengaturan kustom.");
        put("No active bodyguards. Tap Spawn above or load a Profile.",
            "Belum ada pengawal aktif. Ketuk Spawn di atas atau muat Profil.");
        put("Overhead Label", "Label Nama");
        put("Overhead Name Label", "Label Nama");
        put("Own Escort SUV spawns a shared Granger SUV that follows your vehicle.",
            "SUV Pengawal memunculkan Granger SUV yang mengikuti kendaraan Anda.");
        put("Pauses safely during death screens, fades, and character switches.",
            "Otomatis jeda dengan aman saat mati, layar gelap, atau ganti karakter.");
        put("Pedestrian Attitude", "Sikap ke Warga");
        put("Player Attitude", "Sikap ke Pemain");
        put("Police Attitude", "Sikap ke Polisi");
        put("Profile name...", "Nama profil...");
        put("Random Outfit", "Pakaian Acak");
        put("Random Outfit Variation", "Variasi Pakaian");
        put("Random Weapon Per Guard", "Senjata Acak");
        put("Random Wpn", "Senjata Acak");
        put("Random outfit only alters models with multiple asset variations.",
            "Pakaian acak hanya berlaku untuk model yang memiliki variasi pakaian.");
        put("Rearm All", "Isi Peluru");
        put("Respawn Delay", "Jeda Respawn");
        put("Revive Dead", "Revive Mati");
        put("Seat Preference", "Pilihan Kursi");
        put("Shoot Rate", "Laju Tembak");
        put("TP To Me", "TP ke Saya");
        put("Tap any active bodyguard to inspect or override settings.",
            "Ketuk pengawal aktif untuk memeriksa atau mengubah pengaturannya.");
        put("Vehicle Behavior", "Perilaku Mobil");
        put("Weapon", "Senjata");
        put("e.g. s_m_y_swat_01 or 0x8D8F1B10", "mis. s_m_y_swat_01 atau 0x8D8F1B10");
        put("Security Guard", "Penjaga");
        put("Security", "Keamanan");
        put("High Security", "Keamanan Tinggi");
        put("SWAT Tactical", "SWAT Taktis");
        put("Tactical", "Taktis");
        put("Armored Guard", "Penjaga Baja");
        put("Law", "Hukum");
        put("FIB Agent", "Agen FIB");
        put("Agency", "Agensi");
        put("IAA Suit", "Setelan IAA");
        put("Gang", "Geng");
        put("Ballas Gang", "Geng Ballas");
        put("Vagos Gang", "Geng Vagos");
        put("Unarmed", "Tangan Kosong");
        put("Aggressive", "Agresif");
        put("Any Free Seat", "Kursi Mana Saja");
        put("Average", "Rata-rata");
        put("Defensive", "Bertahan");
        put("Enter Player Veh", "Masuk Mobil");
        put("Ext. Clip", "Mag Besar");
        put("Far", "Jauh");
        put("Flashlight", "Senter");
        put("Front", "Depan");
        put("Front Passenger", "Kursi Depan");
        put("Grip", "Grip");
        put("Hostile", "Musuh");
        put("Instant Warp", "Warp Instan");
        put("Line Behind", "Baris Belakang");
        put("Medium", "Sedang");
        put("Near", "Dekat");
        put("Neutral", "Netral");
        put("Offensive", "Menyerang");
        put("Own Escort SUV", "SUV Pengawal Sendiri");
        put("Poor", "Rendah");
        put("Professional", "Profesional");
        put("Rear Left", "Belakang Kiri");
        put("Rear Right", "Belakang Kanan");
        put("Respect", "Hormat");
        put("Run", "Lari");
        put("Scope", "Teropong (Scope)");
        put("Side-by-Side", "Berdampingan");
        put("Sprint", "Lari Cepat");
        put("Stationary", "Diam di Tempat");
        put("Stay On Foot", "Tetap Jalan Kaki");
        put("Suppressor", "Peredam Suara");
        put("Unknown", "Tidak Diketahui");
        put("Walk", "Jalan");
    }

    private static void initBuiltInDescriptions() {
        put("8 Modern Themes", "8 Tema Modern");
        put("8 Modern Themes: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark & Light.",
            "8 Tema Modern: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Gelap & Terang.");
        put("AI chauffeur driving to active map waypoint.", "Sopir AI otomatis menyetir menuju waypoint peta.");
        put("Adjust downforce slam intensity.", "Atur tingkat ceper dan gaya tekan kendaraan.");
        put("Adjust ped sweat level (0-100).", "Atur tingkat keringat karakter (0-100).");
        put("Adjusts ocean wave height.", "Mengatur ketinggian ombak laut.");
        put("Adjusts world physics gravity.", "Mengatur fisika gravitasi dunia.");
        put("Allows ground vehicles to fly through the air.", "Membuat kendaraan darat bisa terbang di udara.");
        put("Always keeps a parachute equipped.", "Selalu melengkapi parasut secara otomatis.");
        put("Applies forward speed boost when pressing horn.", "Memberikan dorongan kecepatan saat klakson ditekan.");
        put("Auto-upgrade, performance mods, paints, wheels, windows & doors.",
            "Upgrade otomatis, mod performa, cat, velg, kaca & pintu.");
        put("Automatically cleans blood, dirt and wetness.", "Otomatis membersihkan darah, kotoran, dan basah.");
        put("Automatically repairs vehicle whenever damaged.", "Otomatis memperbaiki kendaraan setiap kali rusak.");
        put("Automatically rights vehicle when flipped upside down.", "Otomatis membalikkan kendaraan saat terbalik.");
        put("Bank lobby interior in Vinewood.", "Interior lobi bank di Vinewood.");
        put("Banner text color (forced 100% opaque).", "Warna teks judul banner (selalu 100% solid).");
        put("Boost acceleration, braking/reverse and traction.", "Tingkatkan akselerasi, pengereman, dan cengkeraman ban.");
        put("Browse vehicles by category.", "Jelajahi kendaraan berdasarkan kategori.");
        put("Bullets explode on impact.", "Peluru meledak saat mengenai target.");
        put("Bullets ignite targets on impact.", "Peluru membakar target saat terkena.");
        put("Centers header title text (default) or aligns it to the left.",
            "Menempatkan judul header di tengah (bawaan) atau rata kiri.");
        put("Change player ped model (Story, Animals, Ambient, Custom).",
            "Ubah model karakter pemain (Cerita, Hewan, NPC, Kustom).");
        put("Choose speedometer unit (KM/H or MPH).", "Pilih satuan speedometer (KM/H atau MPH).");
        put("Classic D-pad mode, Accordion list mode, Tap Outside To Close, Reduce Animations & Sounds.",
            "Mode D-pad klasik, daftar Akordeon, Ketuk Luar untuk Tutup, Kurangi Animasi & Suara.");
        put("Classic overhead GTA camera view.", "Sudut kamera tampak atas klasik GTA.");
        put("Closes the trainer menu when tapping the scrim outside the panel (off by default).",
            "Menutup menu trainer saat mengetuk area luar panel (nonaktif secara bawaan).");
        put("Configure minimalist speedometer overlay, unit and screen position.",
            "Atur overlay speedometer minimalis, satuan, dan posisi di layar.");
        put("Configure on-screen Nitrous boost, power level, flame color, control mode & indicator position.",
            "Atur dorongan Nitrous di layar, level tenaga, warna api, mode kontrol & posisi indikator.");
        put("Enable Nitrous system (shows NOS button & indicator automatically while driving).",
            "Aktifkan sistem Nitrous (tombol NOS & indikator muncul otomatis saat mengemudi).");
        put("Select boost intensity: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), or 5 EXTREME (+150%).",
            "Pilih intensitas dorongan: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), atau 5 EXTREME (+150%).");
        put("Controller button to fire Nitrous while driving (supports Hold & Touch Toggle with RT gas and steering).",
            "Tombol gamepad untuk menyalakan Nitrous saat mengemudi (mendukung Hold & Touch Toggle bersamaan gas RT dan setir).");
        put("Unlimited Nitrous tank & instant rocket boost recharge for Oppressor, Vigilante & Rocket Voltic.",
            "Tangki Nitrous tak terbatas & isi ulang roket instan untuk Oppressor, Vigilante & Rocket Voltic.");
        put("Teleports to FreeCam spot or flips vehicle upright in Vehicle Fly.",
            "Teleport ke posisi FreeCam atau membalikkan kendaraan di mode Vehicle Fly.");
        put("Triggers Nitrous in Hold or Touch Toggle mode simultaneously with RT gas and steering.",
            "Mengaktifkan Nitrous mode Hold atau Touch Toggle bersamaan dengan gas RT dan setir.");
        put("Navigate floating Doors, Add-On Cars/Weapons, Bodyguard & Color Studio panels; LB/RB switches tabs.",
            "Navigasi panel Pintu, Mobil/Senjata Add-On, Bodyguard & Studio Warna; LB/RB ganti tab.");
        put("D-Pad Down places entity on ground; D-Pad Up deletes selected entity.",
            "D-Pad Bawah letakkan objek ke tanah; D-Pad Atas hapus objek terpilih.");
        put("Adjusts Spooner movement and rotation speed.",
            "Mengatur kecepatan gerak dan rotasi Spooner.");
        put("Changes both exhaust flame particle color and Nitro indicator bar color live.",
            "Mengubah warna partikel api knalpot dan bilah indikator Nitro secara langsung.");
        put("Hold Toggle: active while held; Touch Toggle: tap once ON, tap again OFF.",
            "Hold Toggle: aktif selama ditahan; Touch Toggle: sentuh sekali aktif, sentuh lagi mati.");
        put("Select screen corner for the Nitro indicator capsule (safe-area aware).",
            "Pilih sudut layar untuk kapsul indikator Nitro (mengikuti safe area).");
        put("Show minimalist floating speedometer overlay while inside a vehicle.",
            "Tampilkan overlay speedometer minimalis saat berada di dalam kendaraan.");
        put("Select screen corner for the Speedometer overlay (stacks cleanly with Nitro indicator).",
            "Pilih sudut layar untuk overlay Speedometer (tersusun rapi bersama indikator Nitro).");
        put("Customize the color of the Speedometer digits live.",
            "Sesuaikan warna angka Speedometer secara langsung.");
        put("Customize the color of the Speedometer unit label (KM/H or MPH) live.",
            "Sesuaikan warna teks satuan Speedometer (KM/H atau MPH) secara langsung.");
        put("Configure persistent default Object Spooner behavior (Class A).",
            "Atur perilaku bawaan Object Spooner (Kelas A).");
        put("Configure persistent default options for spawned vehicles (Class A).",
            "Atur opsi bawaan untuk kendaraan yang di-spawn (Kelas A).");
        put("Continuously cycles primary and secondary paint hues.",
            "Mengubah warna cat utama & sekunder terus-menerus seperti pelangi.");
        put("Corner radius (14dp minimalist default; 0..16dp), row highlight style & flat/gradient mode.",
            "Radius sudut (bawaan 14dp), gaya sorotan baris & mode datar/gradasi.");
        put("Covers roads and landscape in snow.", "Menyelimuti jalan dan daratan dengan salju.");
        put("Customize every surface & text color with RGB(A) sliders, Hex input & WCAG AA contrast guard.",
            "Sesuaikan semua warna permukaan & teks dengan slider RGB(A), kode Hex & penjaga kontras WCAG AA.");
        put("Customize floating D4T opener size, shape, colors, opacity, border, edge snap & idle fade.",
            "Atur ukuran, bentuk, warna, transparansi, bingkai, tempel tepi & redup tombol mengambang D4T.");
        put("Customize ped clothing, accessories, decals and outfits.",
            "Sesuaikan pakaian, aksesoris, dan setelan karakter.");
        put("Deletes the current vehicle from the world.", "Menghapus kendaraan saat ini dari dunia.");
        put("Deletes the entity hit by your weapon.", "Menghapus objek yang terkena tembakan senjata Anda.");
        put("Deliver your remembered personal vehicle right in front of you.",
            "Antarkan kendaraan pribadi tersimpan tepat di depan Anda.");
        put("Desert airstrip in Blaine County.", "Landasan gurun di Blaine County.");
        put("Dims D4T button after 4s idle (single delayed callback, cancelled on detach).",
            "Meredupkan tombol D4T setelah 4 detik diam.");
        put("Disables all active vehicle weapons.", "Menonaktifkan semua senjata kendaraan yang aktif.");
        put("Disables all city streetlights and building lighting.", "Mematikan seluruh lampu jalan dan bangunan kota.");
        put("Disables gravity for the current vehicle.", "Menonaktifkan gravitasi untuk kendaraan saat ini.");
        put("Disables open/close fade/scale transitions for instant response.",
            "Menonaktifkan animasi transisi buka/tutup agar respons instan.");
        put("Displays player world coordinates and heading.", "Menampilkan koordinat dunia dan arah hadap pemain.");
        put("Downtown FIB tower helipad.", "Helipad puncak gedung FIB pusat kota.");
        put("Drive across oceans and lakes on water surface.", "Berkendara melintasi laut dan danau di permukaan air.");
        put("El Burro Heights safehouse.", "Rumah aman di El Burro Heights.");
        put("Enable all 4 underglow neon bars.", "Aktifkan keempat lampu neon kolong kendaraan.");
        put("Enables bouncy lowrider suspension.", "Mengaktifkan suspensi hidrolik memantul ala lowrider.");
        put("Enables super-height jumping every frame.", "Mengaktifkan lompatan super tinggi.");
        put("Engine power multiplier (0-200).", "Pengali tenaga mesin kendaraan (0-200).");
        put("Enter Fort Zancudo & Bolingbroke without instant stars.",
            "Masuki Fort Zancudo & Penjara Bolingbroke tanpa langsung dikejar polisi.");
        put("Enter exact X, Y, Z coordinates to teleport.", "Masukkan koordinat X, Y, Z persis untuk teleport.");
        put("Enter ped model name (e.g. player_zero, a_c_chop).",
            "Masukkan nama model karakter (mis. player_zero, a_c_chop).");
        put("Export or import theme JSON files via Android system file picker (no extra permissions).",
            "Ekspor atau impor file tema JSON lewat pemilih file Android.");
        put("Extra traction, boost and braking responsiveness.", "Tambahan cengkeraman ban, akselerasi, dan pengereman responsif.");
        put("Fill color of the D4T toggle.", "Warna isi tombol mengambang D4T.");
        put("Fire RPG rockets from vehicle using Horn/Aim.", "Tembakkan roket RPG dari kendaraan dengan Klakson/Bidik.");
        put("Fire rockets, bullets or flares from your current vehicle.",
            "Tembakkan roket, peluru, atau suar dari kendaraan Anda.");
        put("Fires projectiles rapidly without cooldown.", "Menembak cepat terus-menerus tanpa jeda.");
        put("Fly camera and character freely through terrain and walls.",
            "Terbangkan kamera dan karakter bebas menembus dinding.");
        put("Footer gradient base color.", "Warna dasar bilah footer.");
        put("Free-camera raycast entity placer and manipulator.", "Penempat dan pengatur objek dengan kamera bebas.");
        put("Freezes current vehicle in place.", "Membekukan kendaraan saat ini di tempat.");
        put("Freezes in-game time of day.", "Membekukan waktu di dalam game.");
        put("Game time scale (0.0 slow-mo to 1.0 normal).", "Skala kecepatan waktu game (0.0 slow-mo hingga 1.0 normal).");
        put("Give/remove weapons, infinite ammo, explosive rounds & special guns.",
            "Berikan/hapus senjata, peluru tak terbatas, peluru peledak & senjata khusus.");
        put("Glossy OFF badge fill color.", "Warna lencana status NONAKTIF.");
        put("Glossy ON badge fill color.", "Warna lencana status AKTIF.");
        put("Gradually regenerates health while taking cover.", "Memulihkan darah perlahan saat berlindung.");
        put("Grants every single-player weapon with full ammo.", "Memberikan semua senjata Mode Cerita dengan peluru penuh.");
        put("HUD FPS/RAM overlay (Class A), FreeCam, blackout, traffic density & camera tools.",
            "Overlay FPS/RAM (Kelas A), FreeCam, pemadaman, kepadatan lalu lintas & alat kamera.");
        put("Health, invincibility, wanted level, movement, wardrobe, models & animations.",
            "Darah, kebal, level bintang, gerakan, pakaian, model karakter & animasi.");
        put("Helipad atop Maze Bank Tower.", "Helipad di puncak Menara Maze Bank.");
        put("Hides GTA V native HUD and radar.", "Menyembunyikan HUD dan radar bawaan GTA V.");
        put("Hilltop overlooking Los Santos.", "Puncak bukit dengan pemandangan Los Santos.");
        put("Holds current forward speed automatically.", "Mempertahankan kecepatan kendaraan saat ini secara otomatis.");
        put("Iconic beachfront pier.", "Dermaga pantai ikonik.");
        put("Ignites the current vehicle.", "Membakar kendaraan saat ini.");
        put("Immediately clears current animation tasks.", "Langsung menghentikan animasi yang sedang berjalan.");
        put("Immediately shuts off the current vehicle engine.", "Langsung mematikan mesin kendaraan saat ini.");
        put("Increase downforce and lower suspension stance.", "Meningkatkan gaya tekan dan menceperkan suspensi.");
        put("Installs highest performance upgrades on current vehicle.",
            "Memasang upgrade performa tertinggi pada kendaraan saat ini.");
        put("Interior club in Strawberry.", "Interior klub di Strawberry.");
        put("Keep spawned vehicle locked as mission entity (OFF allows saving in garages).",
            "Kunci kendaraan spawn sebagai objek misi (NONAKTIF agar bisa disimpan di garasi).");
        put("Keeps Michael/Franklin/Trevor special bar full.",
            "Menjaga bar kemampuan khusus Michael/Franklin/Trevor selalu penuh.");
        put("Keeps current vehicle indestructible with bulletproof tyres.",
            "Menjaga kendaraan tak bisa hancur dengan ban anti peluru.");
        put("Keeps tyres planted firmly to terrain.", "Menjaga ban menempel kuat pada permukaan jalan.");
        put("Landscape side (Left/Right, <=40% width), portrait mode (Bottom Sheet/Full Panel) & margins.",
            "Sisi lanskap (Kiri/Kanan), mode potret (Panel Bawah/Penuh) & margin.");
        put("Launch fireworks from vehicle using Horn/Aim.", "Luncurkan kembang api dari kendaraan dengan Klakson/Bidik.");
        put("Launch vehicle upward on trigger.", "Melompatkan kendaraan ke udara saat dipicu.");
        put("Leaves engine and headlights running when exiting.",
            "Membiarkan mesin dan lampu tetap menyala saat keluar kendaraan.");
        put("Live Android FPS/RAM overlay meter (Class A) & GTA HUD controls.",
            "Meteran FPS/RAM Android langsung (Kelas A) & kontrol HUD GTA.");
        put("Locks vehicle doors from outside entry.", "Mengunci pintu kendaraan agar tidak bisa dibuka dari luar.");
        put("Locks wanted stars at their current level.", "Mengunci jumlah bintang polisi pada level saat ini.");
        put("Look through binoculars.", "Melihat melalui teropong.");
        put("Main Burton vehicle mod shop.", "Bengkel modifikasi utama di Burton.");
        put("Main option list background color.", "Warna latar belakang daftar menu utama.");
        put("Makes current vehicle locally invisible.", "Membuat kendaraan saat ini tak terlihat.");
        put("Makes the player character locally invisible.", "Membuat karakter pemain tak terlihat.");
        put("Makes vehicle heavy to plow through traffic.",
            "Membuat bobot kendaraan sangat berat untuk menerobos lalu lintas.");
        put("Matches GTA V clock to real Android local time.", "Menyelaraskan jam GTA V dengan waktu perangkat Android.");
        put("Melee hits trigger explosions.", "Pukulan jarak dekat memicu ledakan.");
        put("Mountain compound on Mt. Chiliad.", "Markas pegunungan di Gunung Chiliad.");
        put("Move, rotate, freeze, attach, or delete spawned entities.",
            "Geser, putar, bekukan, tempelkan, atau hapus objek yang dibuat.");
        put("Multiplayer session player list (disabled: single-player offline only).",
            "Daftar pemain multiplayer (nonaktif: khusus Mode Cerita offline).");
        put("Northern coastal town.", "Kota pesisir utara.");
        put("Observatory courtyard above city.", "Halaman observatorium di atas kota.");
        put("Off by default for clean flat surfaces; enable for classic gradient bars.",
            "Nonaktif secara bawaan untuk tampilan datar bersih; aktifkan untuk gradasi klasik.");
        put("Off by default so the D4T button floats freely anywhere; enable to snap to any screen edge.",
            "Nonaktif secara bawaan agar tombol D4T bebas digeser; aktifkan untuk menempel di tepi layar.");
        put("Override world weather immediately.", "Mengubah cuaca dunia secara langsung.");
        put("PC Win32 mouse coordinate helper not applicable to Android touchscreen.",
            "Alat koordinat mouse PC tidak berlaku untuk layar sentuh Android.");
        put("Perform push-ups in place.", "Melakukan push-up di tempat.");
        put("Perform sit-ups in place.", "Melakukan sit-up di tempat.");
        put("Perform yoga pose in place.", "Melakukan pose yoga di tempat.");
        put("Persisted preference: apply max LSC performance upgrades on spawn.",
            "Pengaturan tersimpan: pasang upgrade LSC maksimal saat spawn.");
        put("Persisted preference: delete previous vehicle before spawning.",
            "Pengaturan tersimpan: hapus kendaraan sebelumnya saat spawn baru.");
        put("Persisted preference: enable physics on newly spawned objects.",
            "Pengaturan tersimpan: aktifkan fisika pada objek yang baru dibuat.");
        put("Persisted preference: lock entity position during placement.",
            "Pengaturan tersimpan: kunci posisi objek saat penempatan.");
        put("Persisted preference: make newly spawned entities indestructible.",
            "Pengaturan tersimpan: buat objek yang baru dibuat kebal.");
        put("Persisted preference: place player directly into driver seat.",
            "Pengaturan tersimpan: tempatkan pemain langsung di kursi pengemudi.");
        put("Persisted preference: prevent spawned NPCs from fleeing.",
            "Pengaturan tersimpan: cegah NPC yang di-spawn kabur.");
        put("Persisted preference: spawn vehicles with invincibility enabled.",
            "Pengaturan tersimpan: spawn kendaraan dalam kondisi kebal.");
        put("Play acoustic guitar scenario.", "Memainkan skenario gitar akustik.");
        put("Play dancing / party scenario.", "Memainkan skenario joget / pesta.");
        put("Play or stop ped animations and scenarios.", "Jalankan atau hentikan animasi dan skenario karakter.");
        put("Player stealth noise multiplier.", "Pengali suara langkah pemain (mode senyap).");
        put("Player weapon damage multiplier.", "Pengali kerusakan senjata pemain.");
        put("Plays subtle tactile audio click feedback on navigation and selection.",
            "Memutar suara klik halus saat navigasi dan memilih menu.");
        put("Police, hostile NPCs and pedestrians ignore the player.", "Polisi, musuh NPC, dan warga mengabaikan pemain.");
        put("Prevents all health damage and death (God Mode).", "Mencegah segala kerusakan darah dan kematian (God Mode).");
        put("Prevents ejection through windshields or off motorcycles.",
            "Mencegah terpental dari kaca depan mobil atau terjatuh dari motor.");
        put("Prevents gaining any wanted stars.", "Mencegah mendapatkan bintang polisi sama sekali.");
        put("Prevents occupants from exiting the vehicle.", "Mencegah penumpang keluar dari kendaraan.");
        put("Prevents player ped from falling into ragdoll physics.", "Mencegah karakter terjatuh ke mode ragdoll.");
        put("Primary header gradient color.", "Warna utama gradasi header.");
        put("Pushes or destroys nearby entities around the player.", "Mendorong atau menghancurkan objek di sekitar pemain.");
        put("Randomizes all wearable clothing components.", "Mengacak semua komponen pakaian yang dipakai.");
        put("Randomizes current ped appearance.", "Mengacak penampilan karakter saat ini.");
        put("Rapid-fire minigun bullets from vehicle using Horn/Aim.",
            "Tembakan minigun cepat dari kendaraan dengan Klakson/Bidik.");
        put("Real-time Android system clock overlay (Digital / Analogue) \u2014 Class A.",
            "Overlay jam sistem Android langsung (Digital / Analog) \u2014 Kelas A.");
        put("Reduces ambient pedestrian density to minimum.", "Mengurangi jumlah pejalan kaki ke tingkat minimal.");
        put("Reduces ambient road traffic density.", "Mengurangi kepadatan lalu lintas di jalan.");
        put("Reduces tyre traction for easy drifting.", "Mengurangi cengkeraman ban agar mudah drift.");
        put("Refills ammunition for all owned weapons.", "Mengisi penuh peluru semua senjata yang dimiliki.");
        put("Remember a personal vehicle and teleport to/from it.",
            "Simpan kendaraan pribadi dan teleport ke atau panggil kendaraan tersebut.");
        put("Removes nearby ambient vehicles, peds and objects.", "Menghapus kendaraan, NPC, dan objek di sekitar.");
        put("Repair vehicle body/engine and wash off dirt.", "Memperbaiki bodi/mesin kendaraan dan mencuci kotoran.");
        put("Research facility courtyard.", "Halaman fasilitas penelitian.");
        put("Resets ped clothing to default.", "Mengembalikan pakaian karakter ke bawaan.");
        put("Restore health, armour, stamina and clean ped decals.",
            "Pulihkan darah, armor, stamina, dan bersihkan tubuh karakter.");
        put("Restores dynamic natural weather progression.", "Mengembalikan perubahan cuaca alami.");
        put("Reveals real native Class B game features that could not be verified in live 3D emulator gameplay. Marked UNVERIFIED; fail-closed.",
            "Menampilkan fitur native Kelas B yang belum terverifikasi. Ditandai BELUM TERUJI.");
        put("Reveals unsupported or locked options greyed out with a lock icon and 1-line reason.",
            "Menampilkan opsi yang terkunci dengan ikon gembok dan alasannya.");
        put("Run and swim speed multiplier.", "Pengali kecepatan lari dan berenang.");
        put("Safehouse in Rockford Hills.", "Rumah aman di Rockford Hills.");
        put("Safehouse in Sandy Shores.", "Rumah aman di Sandy Shores.");
        put("Safehouse in Vinewood Hills.", "Rumah aman di Vinewood Hills.");
        put("Safehouse on Forum Drive.", "Rumah aman di Forum Drive.");
        put("Safehouses, Mt. Chiliad, Airport, Military Base & Interiors.",
            "Rumah aman, Gn. Chiliad, Bandara, Pangkalan Militer & Interior.");
        put("Save current vehicle handle as personal vehicle.", "Simpan kendaraan saat ini sebagai kendaraan pribadi.");
        put("Save or load Spooner XML/JSON map placements.", "Simpan atau muat penempatan peta Spooner XML/JSON.");
        put("Saved add-on vehicles.", "Kendaraan add-on yang tersimpan.");
        put("Search across all menu options by title or keyword and jump straight to the feature.",
            "Cari seluruh fitur berdasarkan judul atau kata kunci dan langsung buka fiturnya.");
        put("Secondary header gradient color.", "Warna kedua gradasi header.");
        put("Select engine tune level.", "Pilih tingkat tuning mesin.");
        put("Select screen corner for the FPS & RAM bar (Top Right, Top Left, Bottom Left, Bottom Right).",
            "Pilih sudut layar untuk bar FPS & RAM (Kanan Atas, Kiri Atas, Kiri Bawah, Kanan Bawah).");
        put("Select speedometer overlay style.", "Pilih gaya tampilan overlay speedometer.");
        put("Select vehicle armour level.", "Pilih tingkat armor kendaraan.");
        put("Selected row left gradient color.", "Warna gradasi kiri baris terpilih.");
        put("Selected row right gradient color.", "Warna gradasi kanan baris terpilih.");
        put("Set active police wanted star level (0-5).", "Atur level bintang polisi aktif (0-5).");
        put("Set in-game hour (0-23).", "Atur jam di dalam game (0-23).");
        put("Set in-game minute (0-59).", "Atur menit di dalam game (0-59).");
        put("Set in-game time preset (Morning 06:00, Noon 12:00, Afternoon 15:00, Night 20:00).",
            "Atur preset waktu game (Pagi 06:00, Siang 12:00, Sore 15:00, Malam 20:00).");
        put("Set local vehicle alpha transparency (0-255).", "Atur tingkat transparansi kendaraan (0-255).");
        put("Sets player ped visually on fire.", "Menyalakan efek api pada karakter pemain.");
        put("Shoot continuously without ever reloading.", "Menembak terus-menerus tanpa perlu isi ulang magazin.");
        put("Shoot flares from vehicle using Horn/Aim.", "Menembakkan suar dari kendaraan dengan Klakson/Bidik.");
        put("Shows a compact draggable D-pad (Up/Down/Left/Right/OK/Back) for classic cursor navigation.",
            "Menampilkan D-pad ringkas yang bisa digeser untuk navigasi kursor klasik.");
        put("Shows real-time own-process FPS & memory PSS overlay pill (stopped with 0 overhead when OFF).",
            "Menampilkan overlay FPS & memori RAM langsung (0 beban saat nonaktif).");
        put("Shows a lightweight live system clock pill (1 Hz update only while enabled; 0 work when Off).",
            "Menampilkan overlay jam sistem ringan (0 beban saat nonaktif).");
        put("Significantly increases running sprint speed.", "Meningkatkan kecepatan lari sprint secara drastis.");
        put("Slows time while free-aiming a weapon.", "Memperlambat waktu saat membidik senjata.");
        put("Spawn and manage loyal bodyguards that follow and protect you.",
            "Panggil dan kelola pengawal setia yang mengikuti serta melindungi Anda.");
        put("Spawn props, peds, or vehicles into the Spooner database.",
            "Munculkan objek, NPC, atau kendaraan ke database Spooner.");
        put("Spawn vehicles by class or configure Spawn Settings (Class A).",
            "Spawn kendaraan berdasarkan kelas atau atur Pengaturan Spawn (Kelas A).");
        put("Spawn, move, attach and manage props/peds/vehicles plus Spooner settings.",
            "Munculkan, geser, tempelkan, dan kelola objek/NPC/kendaraan plus pengaturan Spooner.");
        put("Spawns a random single-player vehicle.", "Memunculkan kendaraan Mode Cerita secara acak.");
        put("Stand and smoke in place.", "Berdiri dan merokok di tempat.");
        put("Stand in security guard posture.", "Berdiri dengan sikap penjaga keamanan.");
        put("Start AI chauffeur to map waypoint.", "Mulai sopir AI menuju waypoint peta.");
        put("State prison yard.", "Halaman penjara negara bagian.");
        put("Stroke border color of the D4T toggle.", "Warna garis tepi tombol D4T.");
        put("Submenu '>' arrow and active accent color.", "Warna panah submenu '>' dan aksen aktif.");
        put("Subtle tactile vibration feedback on taps, switches, and steppers.",
            "Getaran halus saat mengetuk menu, tombol, dan pengatur nilai.");
        put("Switch player model to Alien costume.", "Ubah model pemain ke kostum Alien.");
        put("Switch player model to Chimpanzee.", "Ubah model pemain ke Simpanse.");
        put("Switch player model to Chop.", "Ubah model pemain ke anjing Chop.");
        put("Switch player model to Fort Zancudo Marine.", "Ubah model pemain ke Marinir Fort Zancudo.");
        put("Switch player model to Franklin Clinton.", "Ubah model pemain ke Franklin Clinton.");
        put("Switch player model to LSPD officer.", "Ubah model pemain ke petugas LSPD.");
        put("Switch player model to Michael De Santa.", "Ubah model pemain ke Michael De Santa.");
        put("Switch player model to Mountain Lion.", "Ubah model pemain ke Singa Gunung.");
        put("Switch player model to NOOSE SWAT.", "Ubah model pemain ke pasukan NOOSE SWAT.");
        put("Switch player model to Trevor Philips.", "Ubah model pemain ke Trevor Philips.");
        put("System clock overlay (Class A) plus in-game time, pause & world speed.",
            "Overlay jam sistem (Kelas A) plus waktu game, jeda & kecepatan dunia.");
        put("Target X world coordinate.", "Target koordinat X dunia.");
        put("Target Y world coordinate.", "Target koordinat Y dunia.");
        put("Target Z world elevation.", "Target ketinggian Z dunia.");
        put("Teleport 5 meters straight ahead.", "Teleport 5 meter lurus ke depan.");
        put("Teleport player (and current vehicle) to map waypoint.",
            "Teleport pemain (beserta kendaraan) ke waypoint peta.");
        put("Teleport to active mission objective marker.", "Teleport ke penanda tujuan misi aktif.");
        put("Text color of 'D4T' (forced opaque).", "Warna teks 'D4T' (selalu solid).");
        put("Text color on the selected row (forced 100% opaque).", "Warna teks baris terpilih (selalu 100% solid).");
        put("Themes, colors, transparency, UI scale, D4T toggle, navigation, search & About.",
            "Tema, warna, transparansi, skala UI, tombol D4T, navigasi, pencarian & Tentang.");
        put("Throw snowballs from vehicle using Horn/Aim.", "Lempar bola salju dari kendaraan dengan Klakson/Bidik.");
        put("Toggles player ped physical world collision.", "Mengaktifkan atau menonaktifkan tabrakan fisik karakter.");
        put("Tows nearby vehicles behind current vehicle.", "Menderek kendaraan terdekat di belakang kendaraan Anda.");
        put("Underglow neon lighting, intensity and RGB colors.", "Lampu neon kolong, intensitas, dan warna RGB.");
        put("Unlimited rocket boost for Rocket Voltic / Oppressor.",
            "Boost roket tak terbatas untuk Rocket Voltic / Oppressor.");
        put("Unselected row text color (forced 100% opaque).", "Warna teks baris tidak terpilih (selalu 100% solid).");
        put("Vehicle damage resistance multiplier.", "Pengali ketahanan kerusakan kendaraan.");
        put("Vehicle opacity (0 invisible - 255 solid).", "Transparansi kendaraan (0 tak terlihat - 255 solid).");
        put("Vehicle spawner, customs, repair, invincibility, handling & spawn settings.",
            "Spawner kendaraan, modifikasi, perbaikan, kebal, handling & pengaturan spawn.");
        put("Version, target game fingerprint & online-guard status.", "Versi, sidik jari game target & status pelindung online.");
        put("Walk normally on the seabed with infinite oxygen.", "Berjalan normal di dasar laut dengan oksigen tak terbatas.");
        put("Warp directly into your remembered personal vehicle.", "Langsung masuk ke kendaraan pribadi tersimpan.");
        put("Warp to entered X/Y/Z coordinates.", "Teleport ke koordinat X/Y/Z yang dimasukkan.");
        put("Warp to waypoint, mission objective, landmarks, or custom XYZ coordinates.",
            "Teleport ke waypoint, tujuan misi, lokasi populer, atau koordinat XYZ kustom.");
        put("Warps player into the driver seat of the nearest vehicle.",
            "Masuk langsung ke kursi pengemudi kendaraan terdekat.");
        put("Warps player to where bullets impact.", "Teleport pemain ke titik jatuhnya peluru.");
        put("Weather presets, snow, wind speed, waves, rain puddles & world gravity.",
            "Preset cuaca, salju, angin, ombak, genangan hujan & gravitasi dunia.");
        put("Wet ground puddle intensity.", "Intensitas genangan air di permukaan tanah.");
        put("World wind speed intensity.", "Intensitas kecepatan angin dunia.");
        put("14dp minimalist rounded default (0dp for sharp classic corners; up to 16dp).",
            "Radius sudut bawaan 14dp (0dp untuk sudut tajam; hingga 16dp).");
        put("Adjust menu panel transparency (safe minimum 55%; text always stays 100% opaque).",
            "Atur transparansi panel menu (minimal aman 55%; teks selalu 100% solid).");
        put("Anchor menu column to the Left (default) or Right edge in landscape.",
            "Tempelkan panel menu di sisi Kiri (bawaan) atau Kanan saat lanskap.");
        put("Automatically adjusts any low-contrast text or accent colors to meet WCAG AA (4.5:1 / 3:1).",
            "Otomatis menyesuaikan warna teks/aksen kontras rendah agar memenuhi standar WCAG AA.");
        put("Background opacity of the floating D4T button (label remains opaque).",
            "Transparansi latar tombol mengambang D4T (teks tetap solid).");
        put("Choose Flat (minimalist default), Outlined, or Filled (classic).",
            "Pilih Datar (bawaan minimalis), Garis Tepi, atau Penuh (klasik).");
        put("Diameter/height of the floating D4T button (default 48dp).",
            "Diameter/tinggi tombol mengambang D4T (bawaan 48dp).");
        put("Display menu as a thumb-friendly Bottom Sheet or Full-Width Panel in portrait.",
            "Tampilkan menu sebagai Panel Bawah atau Panel Penuh pada mode potret.");
        put("Drill-Down (classic submenus) or expandable Accordion list.",
            "Submenu (klasik) atau daftar Akordeon yang dapat dibuka-tutup.");
        put("Horizontal inset offset from safe edge (dp). Tap value to type exact number.",
            "Jarak geser horizontal dari tepi aman (dp). Ketuk nilai untuk mengetik angka.");
        put("Loads and validates a JSON theme file via the Android system file picker.",
            "Memuat dan memvalidasi file tema JSON melalui pemilih file Android.");
        put("Outline stroke width around the D4T button (0-4dp).", "Ketebalan garis tepi tombol D4T (0-4dp).");
        put("Reset all colors, button styles, and D4 badge appearance to Midnight Cyan default?",
            "Reset semua warna, gaya tombol, dan tampilan lencana D4 ke bawaan Midnight Cyan?");
        put("Reset all trainer settings, HUD toggles, and theme to factory defaults?",
            "Reset semua pengaturan trainer, toggle HUD, dan tema ke pengaturan awal?");
        put("Resets all trainer toggles, layout preferences, and theme settings to defaults.",
            "Mengembalikan semua toggle trainer, tata letak, dan tema ke bawaan.");
        put("Restores Midnight Cyan default theme, 18dp corners, 100% scale and default D4 badge.",
            "Mengembalikan tema bawaan Midnight Cyan, sudut 18dp, skala 100%, dan lencana D4 bawaan.");
        put("Saves the current theme as a portable JSON file via the Android system file picker.",
            "Menyimpan tema saat ini sebagai file JSON melalui pemilih file Android.");
        put("Shape of the floating D4T button.", "Bentuk tombol mengambang D4T.");
        put("Uniformly scales menu width, row height (~56dp at 100%) and text size (16sp at 100%).",
            "Mengubah skala lebar menu, tinggi baris, dan ukuran teks secara seragam.");
        put("Vertical inset offset from safe edge (dp). Tap value to type exact number.",
            "Jarak geser vertikal dari tepi aman (dp). Ketuk nilai untuk mengetik angka.");
        put("D4 TRAINER V2.6 (Android Touchscreen & Gamepad Trainer)",
            "D4 TRAINER V2.6 (Trainer Layar Sentuh & Gamepad Android)");
        put("Class A active; Class B requires verified arm64 native bridge on offline Story mode.",
            "Kelas A aktif; Kelas B memerlukan bridge native arm64 terverifikasi pada Mode Cerita offline.");
        put("D4 TRAINER performs zero network calls, zero analytics, and zero data collection.",
            "D4 TRAINER tidak melakukan koneksi jaringan, analitik, atau pengumpulan data apa pun.");
        put("Live offline/online detection status from :game process.",
            "Status deteksi offline/online langsung dari proses game.");
        put("Verified package, versionCode, build-stamp, and libgtav.so fingerprint.",
            "Paket, versionCode, build-stamp, dan sidik jari libgtav.so terverifikasi.");
    }

    private static void initExtraDescriptions() {
        put("100x player weapon damage.", "Kerusakan senjata pemain 100x lipat.");
        put("Adds $1,000,000 to current Story protagonist.", "Menambahkan uang $1.000.000 ke karakter Mode Cerita aktif.");
        put("Adds $100,000 to current Story protagonist.", "Menambahkan uang $100.000 ke karakter Mode Cerita aktif.");
        put("Adjusts hold distance smoothly.", "Mengatur jarak pegangan objek secara halus.");
        put("Adjusts in-game aspect ratio override live.", "Mengubah rasio aspek layar di dalam game secara langsung.");
        put("Adjusts movement speed multiplier on the fly.", "Mengatur pengali kecepatan gerak secara langsung.");
        put("Adjusts ped clothing wetness height (0 = dry, 2 = soaked).",
            "Mengatur tingkat kebasahan pakaian (0 = kering, 2 = basah kuyup).");
        put("Adjusts transparency of selected entity.", "Mengatur transparansi objek yang dipilih.");
        put("Adjusts world simulation speed (0.1x slow-motion to 1.0x normal).",
            "Mengatur kecepatan simulasi dunia (0.1x slow-mo hingga 1.0x normal).");
        put("Applies custom RGB paint preset or resets to standard.",
            "Menerapkan preset cat RGB kustom atau kembalikan ke standar.");
        put("Applies random clothing.", "Menerapkan pakaian acak.");
        put("Applies visual screen timecycle filters.", "Menerapkan filter visual layar (timecycle).");
        put("Attaches selected entity onto player or vehicle.", "Menempelkan objek terpilih ke pemain atau kendaraan.");
        put("Attaches suppressor, scope, flashlight & extended mag.",
            "Memasang peredam, teropong, senter & magazin besar.");
        put("Automatically fires a lethal headshot whenever you free-aim at an NPC.",
            "Otomatis menembak headshot saat Anda membidik NPC.");
        put("Beach Clothing Store.", "Toko Pakaian Pantai.");
        put("Blaine County Runway.", "Landasan Pacu Blaine County.");
        put("Blasts any vehicle, ped, or object you shoot sky-high.",
            "Melontarkan kendaraan, NPC, atau objek yang ditembak ke angkasa.");
        put("Breaks off the Front Left door.", "Melepas pintu Depan Kiri.");
        put("Breaks off the Front Right door.", "Melepas pintu Depan Kanan.");
        put("Breaks off the Rear Left door.", "Melepas pintu Belakang Kiri.");
        put("Breaks off the Rear Right door.", "Melepas pintu Belakang Kanan.");
        put("Breaks off the vehicle hood.", "Melepas kap mesin kendaraan.");
        put("Breaks off the vehicle trunk.", "Melepas bagasi kendaraan.");
        put("Brings current vehicle to an immediate dead stop.", "Menghentikan kendaraan saat ini seketika.");
        put("Bursts all tyres on current vehicle.", "Memecahkan semua ban kendaraan saat ini.");
        put("Calls down an immediate meteor strike nearby.", "Menjatuhkan serangan meteor seketika di sekitar.");
        put("Cancels active scenario immediately.", "Membatalkan skenario aktif seketika.");
        put("Central LSC Garage.", "Bengkel LSC Pusat.");
        put("Changes GTA V sky cloud formation.", "Mengubah formasi awan langit GTA V.");
        put("Changes facial expression mood.", "Mengubah ekspresi wajah karakter.");
        put("Changes ped movement/walking clipset.", "Mengubah gaya berjalan karakter.");
        put("Changes tint of current weapon.", "Mengubah warna senjata yang sedang dipegang.");
        put("Clean cinematic screenshot mode hiding all HUD elements.",
            "Mode tangkapan layar bersih dengan menyembunyikan seluruh HUD.");
        put("Cleanly exits the active flight or camera mode.", "Keluar dari mode terbang atau kamera aktif dengan rapi.");
        put("Clears all weapons from player.", "Menghapus semua senjata milik pemain.");
        put("Clears blood, dirt & wetness.", "Membersihkan darah, kotoran & basah.");
        put("Clears nearby vehicles, pedestrians, cops & projectiles.",
            "Membersihkan kendaraan, warga, polisi & proyektil di sekitar.");
        put("Closes all open doors, hood & trunk.", "Menutup semua pintu, kap mesin & bagasi.");
        put("Continuously bounces nearby vehicles.", "Membuat kendaraan sekitar terus melompat.");
        put("Continuously cycles RGB colors across all 4 underglow neons.",
            "Mengubah warna RGB pelangi terus-menerus pada 4 lampu neon kolong.");
        put("Continuously emits selected effect on player or vehicle.",
            "Memancarkan efek partikel terpilih terus-menerus pada pemain/kendaraan.");
        put("Continuously launches fireworks in the sky.", "Meluncurkan kembang api di langit terus-menerus.");
        put("Continuously syncs GTA V time with your device clock.",
            "Terus menyinkronkan waktu GTA V dengan jam perangkat Anda.");
        put("Continuously triggers meteor impacts nearby.", "Terus menjatuhkan meteor di sekitar.");
        put("Control FreeCam, No-Clip, Vehicle Fly, Spooner, Gravity & Forge Gun directly with gamepad.",
            "Kontrol FreeCam, No-Clip, Terbang Kendaraan, Spooner, Gravitasi & Forge langsung dengan gamepad.");
        put("Control doors, hood, trunk, front/rear bumpers, windows, roof & vehicle parts.",
            "Kontrol pintu, kap mesin, bagasi, bumper depan/belakang, kaca, atap & bagian kendaraan.");
        put("Controls left/right/hazard turn signals.", "Mengatur lampu sein kiri, kanan, atau hazard.");
        put("Creates a duplicate of selected entity.", "Membuat duplikat objek yang dipilih.");
        put("Creates massive fiery blasts on bullet impact.", "Menciptakan ledakan api besar di titik jatuh peluru.");
        put("Cycles between driver & passenger seats in your current vehicle.",
            "Berpindah antara kursi pengemudi & penumpang di kendaraan saat ini.");
        put("Cycles brake upgrade levels.", "Mengganti level upgrade rem.");
        put("Cycles chassis & roll cage mods.", "Mengganti mod rangka & roll cage.");
        put("Cycles custom vehicle horns.", "Mengganti klakson kustom kendaraan.");
        put("Cycles exhaust mods.", "Mengganti mod knalpot.");
        put("Cycles front bumper mods.", "Mengganti mod bumper depan.");
        put("Cycles glasses prop.", "Mengganti kacamata karakter.");
        put("Cycles grille mods.", "Mengganti mod grille.");
        put("Cycles hair/head drawable.", "Mengganti gaya rambut/kepala.");
        put("Cycles hat prop.", "Mengganti topi karakter.");
        put("Cycles hood mods.", "Mengganti mod kap mesin.");
        put("Cycles jacket/top drawable.", "Mengganti baju/jaket.");
        put("Cycles left/right fender mods.", "Mengganti mod fender kiri/kanan.");
        put("Cycles legs drawable.", "Mengganti celana.");
        put("Cycles rear bumper mods.", "Mengganti mod bumper belakang.");
        put("Cycles rim styles in selected wheel category.", "Mengganti model velg dalam kategori roda terpilih.");
        put("Cycles roof mods.", "Mengganti mod atap.");
        put("Cycles shoes drawable.", "Mengganti sepatu.");
        put("Cycles side skirt mods.", "Mengganti mod side skirt.");
        put("Cycles suspension height & stiffness.", "Mengganti ketinggian & kekakuan suspensi.");
        put("Cycles torso drawable.", "Mengganti lengan/tubuh.");
        put("Cycles transmission upgrades.", "Mengganti upgrade transmisi.");
        put("Cycles vehicle liveries.", "Mengganti livery (stiker bodi) kendaraan.");
        put("Cycles vehicle spoiler mods.", "Mengganti mod spoiler kendaraan.");
        put("Dedicated precision builder HUD: Pick, Rotate, Near/Far, Freeze in mid-air, Snap to ground & Delete.",
            "HUD builder presisi: Pilih, Putar, Dekat/Jauh, Bekukan di udara, Tempel tanah & Hapus.");
        put("Deletes all Spooner-spawned entities.", "Menghapus semua objek yang dibuat oleh Spooner.");
        put("Deletes currently selected entity.", "Menghapus objek yang sedang dipilih.");
        put("Detach camera and explore freely using simplified Move/Look/Altitude/TP Touch Controls.",
            "Lepaskan kamera dan jelajahi bebas menggunakan kontrol sentuh Gerak/Lihat/Tinggi/TP.");
        put("Detaches the front bumper from your vehicle.", "Melepas bumper depan kendaraan Anda.");
        put("Detaches the rear bumper from your vehicle.", "Melepas bumper belakang kendaraan Anda.");
        put("Detonates nearby traffic vehicles around you.", "Meledakkan kendaraan lalu lintas di sekitar Anda.");
        put("Disables critical headshot damage.", "Menonaktifkan kerusakan kritis headshot.");
        put("Displays cosmetic wanted stars.", "Menampilkan bintang polisi palsu (kosmetik).");
        put("East LS LSC Garage.", "Bengkel LSC LS Timur.");
        put("East Vinewood Casino.", "Kasino Vinewood Timur.");
        put("Eastern seabed glowing hatch.", "Palka bercahaya di dasar laut timur.");
        put("Eliminates hostile enemies automatically.", "Melumpuhkan musuh sekitar secara otomatis.");
        put("Enable controller menu navigation and custom gamepad triggers.",
            "Aktifkan navigasi menu gamepad dan pemicu fungsi kustom.");
        put("Enables Xenon headlights.", "Mengaktifkan lampu depan Xenon.");
        put("Enables green Night Vision.", "Mengaktifkan Penglihatan Malam (hijau).");
        put("Enables heat-signature Thermal Vision.", "Mengaktifkan Penglihatan Termal (deteksi panas).");
        put("Enables or disables gravity on selected entity.",
            "Mengaktifkan atau menonaktifkan gravitasi pada objek terpilih.");
        put("Enables or disables physical collision.", "Mengaktifkan atau menonaktifkan tabrakan fisik.");
        put("Enables turbocharger tuning.", "Mengaktifkan tuning turbocharger.");
        put("Enlarges the radar minimap continuously.", "Memperbesar radar minimap terus-menerus.");
        put("Equips main and reserve parachutes immediately.", "Langsung melengkapi parasut utama dan cadangan.");
        put("Equips scuba breathing & prevents drowning underwater.",
            "Mengaktifkan scuba & mencegah tenggelam di bawah air.");
        put("Extreme skydiving altitude above Downtown.", "Ketinggian terjun payung ekstrem di atas pusat kota.");
        put("Fairground & Ferris Wheel.", "Taman Hiburan & Bianglala.");
        put("Fireproof flames on player & vehicle.", "Efek api kebal pada pemain & kendaraan.");
        put("Fires RPGs, Grenades, Flares, Fireworks, Snowballs, Railguns or Molotovs from any gun.",
            "Menembakkan RPG, Granat, Suar, Kembang Api, Bola Salju, Railgun atau Molotov dari senjata apa pun.");
        put("Fires an instant colorful burst of fireworks overhead.",
            "Meluncurkan semburan kembang api warna-warni di atas kepala.");
        put("Fires selected vehicle out of your weapon.", "Menembakkan kendaraan terpilih keluar dari senjata Anda.");
        put("Fly any vehicle with custom on-screen Touch Controls.",
            "Terbangkan kendaraan apa pun dengan Kontrol Sentuh di layar.");
        put("Fly straight toward where you look on foot.", "Terbang lurus ke arah pandangan saat berjalan kaki.");
        put("Forum Drive, Strawberry.", "Forum Drive, Strawberry.");
        put("Freezes nearby NPCs in place (unfreezes when turned off).",
            "Membekukan NPC sekitar di tempat (cair kembali saat dimatikan).");
        put("Freezes the in-game sun & time of day.", "Membekukan posisi matahari & jam game.");
        put("Gamepad button combo used to open or close the Trainer menu.",
            "Kombinasi tombol gamepad untuk membuka/menutup menu Trainer.");
        put("Hides minimap cleanly.", "Menyembunyikan minimap dengan rapi.");
        put("Hides or shows selected entity.", "Menyembunyikan atau menampilkan objek terpilih.");
        put("Hides your equipped weapon model.", "Menyembunyikan model senjata yang sedang dipegang.");
        put("Highest helipad in Los Santos.", "Helipad tertinggi di Los Santos.");
        put("Holds and sips coffee.", "Memegang dan meminum kopi.");
        put("Iconic Vinewood Hills sign.", "Papan nama ikonik Vinewood Hills.");
        put("Immediately stops explosion or vehicle camera shake.",
            "Langsung menghentikan guncangan kamera akibat ledakan atau tabrakan.");
        put("Disables all explosion, vehicle, weapon & script camera shake.",
            "Menonaktifkan semua guncangan kamera akibat ledakan, kendaraan, senjata & skrip.");
        put("Immune to drowning underwater.", "Kebal terhadap tenggelam di bawah air.");
        put("Immune to explosions & RPGs.", "Kebal terhadap ledakan & roket RPG.");
        put("Immune to fire & flames.", "Kebal terhadap api & kobaran api.");
        put("Immune to gunfire damage.", "Kebal terhadap tembakan peluru.");
        put("Immune to punches & melee attacks.", "Kebal terhadap pukulan & serangan jarak dekat.");
        put("Immune to vehicle crashes & falls.", "Kebal terhadap tabrakan kendaraan & jatuh.");
        put("Increases swimming speed.", "Meningkatkan kecepatan berenang.");
        put("Increases vehicle top speed multiplier.", "Meningkatkan batas kecepatan maksimum kendaraan.");
        put("Installs max Engine, Brakes, Transmission, Suspension, Armor, Turbo & Xenon.",
            "Memasang Mesin, Rem, Transmisi, Suspensi, Armor, Turbo & Xenon maksimal.");
        put("Instant unlimited recharge for Oppressor, Vigilante & Rocket Voltic.",
            "Isi ulang roket instan tak terbatas untuk Oppressor, Vigilante & Rocket Voltic.");
        put("Instantly eliminates hostile enemies around you.", "Langsung melumpuhkan semua musuh di sekitar Anda.");
        put("Jumps directly between quick category tabs.", "Berpindah langsung antar tab kategori cepat.");
        put("Kills player ped immediately.", "Mengakhiri nyawa karakter pemain seketika.");
        put("LSIA LSC Garage.", "Bengkel LSC Bandara LSIA.");
        put("Launches entity in Gravity Gun or snaps to ground in Forge Gun.",
            "Melontarkan objek di Senjata Gravitasi atau menempelkan ke tanah di Forge Gun.");
        put("Launches nearby traffic vehicles into the air.", "Melompatkan kendaraan sekitar ke udara.");
        put("Launches selected ped or animal out of your weapon.", "Menembakkan NPC atau hewan terpilih dari senjata Anda.");
        put("Lies down sunbathing.", "Berbaring berjemur.");
        put("Listen to GTA V radio on foot.", "Mendengarkan radio GTA V saat berjalan kaki.");
        put("Load North Yankton, Aircraft Carrier, Super Yacht & Interiors.",
            "Muat peta North Yankton, Kapal Induk, Kapal Pesiar & Interior.");
        put("Loads Aircraft Carrier IPL and teleports.", "Memuat IPL Kapal Induk dan langsung teleport.");
        put("Loads Cargo Ship IPL and teleports.", "Memuat IPL Kapal Kargo dan langsung teleport.");
        put("Loads North Yankton IPL and teleports.", "Memuat IPL North Yankton dan langsung teleport.");
        put("Loads Super Yacht IPL and teleports.", "Memuat IPL Kapal Pesiar Super dan langsung teleport.");
        put("Locks held Forge entity frozen in space.", "Membekukan objek Forge yang dipegang di udara.");
        put("Locks player position in place.", "Mengunci posisi pemain di tempat.");
        put("Looks through binoculars.", "Melihat melalui teropong.");
        put("Los Santos Customs, Ammu-Nation & Clothing Stores.", "Los Santos Customs, Ammu-Nation & Toko Pakaian.");
        put("Luxury Clothing Store.", "Toko Pakaian Mewah.");
        put("Makes citizens riot across Los Santos.", "Membuat warga melakukan kerusuhan di seluruh Los Santos.");
        put("Makes selected entity indestructible.", "Membuat objek terpilih tidak bisa dihancurkan.");
        put("Marks current vehicle as player-owned & releases mission lock so it saves cleanly in safehouse garages.",
            "Menandai kendaraan sebagai milik pemain & melepas kunci misi agar tersimpan aman di garasi.");
        put("Maze Bank Roof, Vinewood Sign, Pier, High Altitude & Underwater.",
            "Atap Maze Bank, Tanda Vinewood, Dermaga, Ketinggian & Bawah Laut.");
        put("Michael, Franklin, Trevor & Floyd safehouses.", "Rumah aman Michael, Franklin, Trevor & Floyd.");
        put("Moves selected entity in front of player.", "Memindahkan objek terpilih ke depan pemain.");
        put("Multiplies vehicle engine torque.", "Melipatgandakan torsi mesin kendaraan.");
        put("Navigate Trainer rows and adjust values with the Left Analog Stick as well as D-Pad.",
            "Navigasi baris Trainer dan atur nilai dengan Analog Kiri maupun D-Pad.");
        put("Navigate rows up and down or adjust option/slider values left and right.",
            "Navigasi baris atas/bawah atau atur nilai opsi/slider kiri/kanan.");
        put("Never run out of reserve ammunition.", "Peluru cadangan tidak pernah habis.");
        put("Normal, Always On, High Beams, or Off.", "Normal, Selalu Nyala, Lampu Jauh, atau Nonaktif.");
        put("Normal, Metallic, Pearl, Matte, Metal, or Chrome.", "Normal, Metalik, Mutiara, Doff, Logam, atau Krom.");
        put("Northern ocean seabed UFO wreck.", "Bangkai UFO di dasar laut utara.");
        put("Open interactive Move/Rotate/Grab/Clone/Lock/Drop/Delete Touch Pad for Spooner.",
            "Buka panel sentuh interaktif Geser/Putar/Ambil/Duplikat/Kunci/Lepas/Hapus untuk Spooner.");
        put("Open the floating touch pill-grid to toggle doors, hood, trunk & bumpers live.",
            "Buka panel sentuh mengambang untuk mengatur pintu, kap mesin, bagasi & bumper secara langsung.");
        put("Opens Cluckin' Bell interior and teleports.", "Membuka interior Cluckin' Bell dan teleport.");
        put("Opens Hospital interior and teleports.", "Membuka interior Rumah Sakit dan teleport.");
        put("Opens Jewelry Store interior and teleports.", "Membuka interior Toko Perhiasan dan teleport.");
        put("Opens Lifeinvader interior and teleports.", "Membuka interior Lifeinvader dan teleport.");
        put("Opens Morgue interior and teleports.", "Membuka interior Kamar Mayat dan teleport.");
        put("Opens all vehicle doors, hood & trunk.", "Membuka semua pintu, kap mesin & bagasi kendaraan.");
        put("Opens highlighted submenu, toggles switch, or executes action.",
            "Membuka submenu, mengubah sakelar, atau menjalankan aksi.");
        put("Opens or closes Front Left door.", "Membuka atau menutup pintu Depan Kiri.");
        put("Opens or closes Front Right door.", "Membuka atau menutup pintu Depan Kanan.");
        put("Opens or closes Rear Left door.", "Membuka atau menutup pintu Belakang Kiri.");
        put("Opens or closes Rear Right door.", "Membuka atau menutup pintu Belakang Kanan.");
        put("Opens or closes vehicle hood.", "Membuka atau menutup kap mesin.");
        put("Opens or closes vehicle trunk.", "Membuka atau menutup bagasi.");
        put("Pages up or down five rows at a time.", "Gulir cepat naik atau turun lima baris sekaligus.");
        put("Paleto Bay Custom Shop.", "Bengkel Modifikasi Paleto Bay.");
        put("Panoramic city overlook.", "Pemandangan panorama kota.");
        put("Pass through walls and fly using custom Touch Controls.",
            "Tembus dinding dan terbang dengan Kontrol Sentuh kustom.");
        put("Performs push-ups exercise.", "Melakukan olahraga push-up.");
        put("Performs sit-ups exercise.", "Melakukan olahraga sit-up.");
        put("Performs yoga pose.", "Melakukan pose yoga.");
        put("Physics telekinesis HUD: Grab, Pull, Push & Throw vehicles, peds & objects.",
            "HUD telekinesis fisika: Ambil, Tarik, Dorong & Lempar kendaraan, NPC & objek.");
        put("Picks up aimed entity or releases held entity.",
            "Mengambil objek yang dibidik atau melepaskan objek yang dipegang.");
        put("Pillbox Hill Weapons Store.", "Toko Senjata Pillbox Hill.");
        put("Pins or removes the selected feature from Favourites.",
            "Menyematkan atau menghapus fitur terpilih dari Favorit.");
        put("Places map waypoint at your current location.", "Memasang waypoint peta di lokasi Anda saat ini.");
        put("Places your vehicle upright on the ground.", "Membalikkan posisi kendaraan kembali tegak di tanah.");
        put("Play interactive world scenarios (Guitar, Pushups, Yoga, Smoke, Welding & more).",
            "Jalankan skenario dunia interaktif (Gitar, Push-up, Yoga, Merokok, Las & lainnya).");
        put("Play or stop classic Story Mode cutscenes.", "Putar atau hentikan cutscene klasik Mode Cerita.");
        put("Play protagonist ambient voice lines on command.", "Putar dialog suara karakter utama sesuai pilihan.");
        put("Plays Armenian 1 intro cutscene.", "Memutar cutscene intro Armenian 1.");
        put("Plays Michael intro cutscene.", "Memutar cutscene intro Michael.");
        put("Plays Prologue heist cutscene.", "Memutar cutscene perampokan Prolog.");
        put("Plays Trevor desert intro.", "Memutar cutscene intro Trevor di gurun.");
        put("Plays aggressive insult.", "Memutar dialog hinaan agresif.");
        put("Plays angry curse line.", "Memutar dialog umpatan marah.");
        put("Plays celebration cheer.", "Memutar sorakan perayaan.");
        put("Plays combat war cry.", "Memutar teriakan perang.");
        put("Plays friendly greeting.", "Memutar sapaan ramah.");
        put("Plays goodbye line.", "Memutar ucapan selamat tinggal.");
        put("Plays shocked reaction.", "Memutar reaksi terkejut.");
        put("Plays street musician guitar.", "Memainkan gitar musisi jalanan.");
        put("Plays thank you line.", "Memutar ucapan terima kasih.");
        put("Pops out the front windscreen.", "Melepas kaca depan kendaraan.");
        put("Prevents GTA V from reacting to controller buttons & sticks while the menu is open.",
            "Mencegah GTA V merespons tombol & analog gamepad saat menu terbuka.");
        put("Prevents tyres from bursting.", "Mencegah ban pecah.");
        put("Prevents wheel bend and adds heavy crash resistance.",
            "Mencegah roda bengkok dan menambah ketahanan tabrakan berat.");
        put("Pulls nearby vehicles toward your aim point when shooting.",
            "Menarik kendaraan sekitar ke arah bidikan saat menembak.");
        put("Raises or lowers convertible roof.", "Menaikkan atau menurunkan atap lipat kendaraan.");
        put("Rapidly regenerates player health.", "Memulihkan darah pemain dengan cepat.");
        put("Reduces tyre grip for smooth drifting.", "Mengurangi daya cengkeram ban agar drift lebih halus.");
        put("Repairs all broken vehicle windows.", "Memperbaiki semua kaca kendaraan yang pecah.");
        put("Repairs all detached doors, bumpers, windows & body damage.",
            "Memperbaiki semua pintu, bumper, kaca & bodi yang rusak/lepas.");
        put("Repairs all tyres on current vehicle.", "Memperbaiki semua ban kendaraan saat ini.");
        put("Resets all active trainer extra toggles & visual modes.",
            "Mereset semua fitur tambahan & mode visual trainer yang aktif.");
        put("Restores 100% health and full body armor.", "Memulihkan 100% darah dan armor penuh.");
        put("Restores default menu combo and all 8 function trigger slots.",
            "Mengembalikan kombinasi menu bawaan dan semua 8 slot pemicu fungsi.");
        put("Restores default outfit.", "Mengembalikan pakaian bawaan.");
        put("Returns to the previous menu or closes the overlay from root.",
            "Kembali ke menu sebelumnya atau menutup overlay dari menu utama.");
        put("Rockford Hills Mansion.", "Rumah Mewah Rockford Hills.");
        put("Rolls down all vehicle windows.", "Menurunkan semua kaca kendaraan.");
        put("Rolls up all vehicle windows.", "Menaikkan semua kaca kendaraan.");
        put("Rotate camera, heading, or vehicle orientation.", "Putar kamera, arah hadap, atau orientasi kendaraan.");
        put("Rotates pitch and yaw while positioning with Forge Gun.",
            "Memutar sudut atas/bawah & kiri/kanan saat menata objek dengan Forge Gun.");
        put("Route 68 LSC Garage.", "Bengkel LSC Route 68.");
        put("Sandy Shores Trailer.", "Trailer Sandy Shores.");
        put("Scales ambient pedestrian density (0.0x empty to 2.0x crowded).",
            "Mengatur kepadatan pejalan kaki (0.0x sepi hingga 2.0x ramai).");
        put("Scales ambient vehicle traffic (0.0x empty roads to 2.0x heavy).",
            "Mengatur kepadatan lalu lintas (0.0x kosong hingga 2.0x padat).");
        put("Selects entity in front of camera.", "Memilih objek di depan kamera.");
        put("Selects the entity directly in front of the camera.", "Memilih objek tepat di depan kamera.");
        put("Sets 4-side underglow neons.", "Mengatur 4 sisi lampu neon kolong.");
        put("Sets Xenon headlight color.", "Mengatur warna lampu depan Xenon.");
        put("Sets alloy rim color.", "Mengatur warna velg.");
        put("Sets custom burnout tyre smoke color.", "Mengatur warna asap ban kustom.");
        put("Sets custom license plate text.", "Mengatur teks plat nomor kustom.");
        put("Sets license plate style.", "Mengatur gaya plat nomor.");
        put("Sets metallic pearlescent sheen color.", "Mengatur warna kilau pearlescent metalik.");
        put("Sets primary paint color.", "Mengatur warna cat utama.");
        put("Sets secondary paint color.", "Mengatur warna cat sekunder.");
        put("Sets vehicle mud & dirt level (0 = spotless, 15 = muddy).",
            "Mengatur tingkat kotor & lumpur kendaraan (0 = bersih, 15 = berlumpur).");
        put("Sets vehicle window tint.", "Mengatur tingkat kegelapan kaca film.");
        put("Sets wheel category.", "Mengatur kategori velg.");
        put("Shoot any NPC to instantly take over their body & position.",
            "Tembak NPC mana pun untuk langsung mengambil alih tubuh & posisinya.");
        put("Shoot any dead ped to resurrect them.", "Tembak NPC yang mati untuk menghidupkannya kembali.");
        put("Shrinks player ped into mini scale.", "Mengecilkan ukuran karakter pemain menjadi mini.");
        put("Skips current radio track.", "Melewati lagu radio yang sedang diputar.");
        put("Skips current running cutscene immediately.", "Melewati cutscene yang sedang berjalan seketika.");
        put("Smashes all vehicle windows.", "Memecahkan semua kaca kendaraan.");
        put("Smokes a cigarette.", "Menghisap rokok.");
        put("Smooth analog elevation control.", "Kontrol ketinggian naik/turun secara halus.");
        put("Snaps cleanly down to ground elevation.", "Menempelkan posisi dengan rapi ke permukaan tanah.");
        put("Snaps selected entity onto ground.", "Menempelkan objek terpilih ke permukaan tanah.");
        put("Spawns & selects Chop the Rottweiler.", "Memunculkan & memilih anjing Chop.");
        put("Spawns & selects a SWAT ped.", "Memunculkan & memilih petugas SWAT.");
        put("Spawns & selects a UFO prop.", "Memunculkan & memilih objek UFO.");
        put("Spawns & selects a container.", "Memunculkan & memilih kontainer.");
        put("Spawns & selects a festive tree.", "Memunculkan & memilih pohon Natal.");
        put("Spawns & selects a gold vault safe.", "Memunculkan & memilih brankas emas.");
        put("Spawns & selects a stunt ramp.", "Memunculkan & memilih ramp stunt.");
        put("Spawns & selects a stunt track tube.", "Memunculkan & memilih tabung trek stunt.");
        put("Spawns & selects an alien ped.", "Memunculkan & memilih karakter Alien.");
        put("Spawns & selects an explosive barrel.", "Memunculkan & memilih barel peledak.");
        put("Spawns an exact clone of your vehicle nearby.",
            "Memunculkan duplikat persis kendaraan Anda di dekat sini.");
        put("Spawns particle effects wherever your bullets land.",
            "Memunculkan efek partikel di tempat peluru jatuh.");
        put("Spawns vehicles directly at the player's current position instead of 5m ahead (OFF by default).",
            "Memunculkan kendaraan tepat di posisi pemain, bukan 5m di depan (NONAKTIF secara bawaan).");
        put("Stands like armed security.", "Berdiri seperti penjaga keamanan bersenjata.");
        put("Strafe and move forward or backward smoothly.", "Bergerak maju, mundur, dan ke samping dengan halus.");
        put("Strawberry Strip Club.", "Klub Malam Strawberry.");
        put("Streetwear Clothing Store.", "Toko Pakaian Streetwear.");
        put("Surges current vehicle forward with instant nitrous speed.",
            "Mendorong kendaraan melaju kencang seketika dengan nitro.");
        put("Switch Trainer UI language (English / Bahasa Indonesia).",
            "Ganti bahasa tampilan Trainer (English / Bahasa Indonesia).");
        put("Switch between Near, Mid, Far & First-Person camera.",
            "Ganti kamera antara Dekat, Sedang, Jauh & Orang Pertama.");
        put("Takes photos with camera.", "Mengambil foto dengan kamera.");
        put("Teleports player or vehicle to current FreeCam spot.",
            "Teleport pemain atau kendaraan ke posisi FreeCam saat ini.");
        put("Temporarily hides the panel to inspect the game world.",
            "Menyembunyikan panel sementara untuk melihat layar game.");
        put("Tilts selected entity roll axis.", "Memiringkan sumbu putar objek terpilih.");
        put("Toggle individual Bullet, Fire, Explosion, Collision, Melee & Drown immunities.",
            "Atur kekebalan terpisah: Peluru, Api, Ledakan, Tabrakan, Pukulan & Tenggelam.");
        put("Toggles GTA V cinematic camera angle.", "Mengaktifkan sudut kamera sinematik GTA V.");
        put("Toggles emergency siren.", "Menyalakan atau mematikan sirene darurat.");
        put("Toggles freeze on selected entity.", "Membekukan atau mencairkan objek terpilih.");
        put("Toggles interior cabin light.", "Menyalakan atau mematikan lampu kabin dalam.");
        put("Toggles vehicle door lock state.", "Mengunci atau membuka kunci pintu kendaraan.");
        put("Translates entity with Left Stick and rotates with Right Stick.",
            "Geser objek dengan Analog Kiri dan putar dengan Analog Kanan.");
        put("Trigger instant or looped visual effects on your character & vehicle.",
            "Picu efek visual instan atau berulang pada karakter & kendaraan Anda.");
        put("Triggers alien plasma glow.", "Memicu cahaya plasma alien.");
        put("Triggers electrical arcs.", "Memicu percikan arus listrik.");
        put("Triggers firework starburst.", "Memicu ledakan bintang kembang api.");
        put("Triggers purple clown burst.", "Memicu semburan asap badut ungu.");
        put("Triggers ragdoll fall immediately.", "Membuat karakter langsung terjatuh ragdoll.");
        put("Triggers shower of cash bills.", "Memicu hujan uang kertas.");
        put("Triggers the car alarm siren & lights.", "Menyalakan sirene & lampu alarm mobil.");
        put("Turns off all city artificial lights.", "Mematikan seluruh lampu buatan di kota.");
        put("Turns the vehicle engine on or off.", "Menyalakan atau mematikan mesin kendaraan.");
        put("Vespucci Beach Apartment.", "Apartemen Pantai Vespucci.");
        put("Vinewood Hills Villa.", "Vila Vinewood Hills.");
        put("Warps player to selected entity.", "Teleport pemain ke lokasi objek terpilih.");
        put("Warps straight up 50 meters (rooftops / skydive).",
            "Teleport lurus ke atas 50 meter (atap gedung / terjun payung).");
        put("Welds with sparks.", "Mengelas dengan percikan api.");
        put("World actions, traffic/ped density, EMP blackout, riot, fireworks & meteors.",
            "Aksi dunia, kepadatan lalu lintas/warga, pemadaman EMP, kerusuhan, kembang api & meteor.");
        put("X clones the selected entity; Y toggles freeze lock.",
            "X menduplikasi objek terpilih; Y mengunci/membekukan objek.");
        put("Michael, Franklin, Trevor & Story variants.",
            "Michael, Franklin, Trevor & varian karakter Cerita.");
        put("GTA Online Freemode (Male & Female) and Multiplayer peds.",
            "Karakter GTA Online Freemode (Pria & Wanita) dan Multiplayer.");
        put("Playable dogs, wild animals, birds & sea creatures.",
            "Anjing, hewan liar, burung & satwa laut yang bisa dimainkan.");
        put("LSPD, Sheriff, NOOSE SWAT, FIB, Army, Fire & EMS.",
            "LSPD, Sheriff, NOOSE SWAT, FIB, Militer, Pemadam & Medis.");
        put("In-game story & GTA Online DLC characters (ig_*).",
            "Karakter cerita & DLC GTA Online dalam game (ig_*).");
        put("Families, Ballas, Vagos, Lost MC, Cartel & street gangs.",
            "Families, Ballas, Vagos, Lost MC, Kartel & geng jalanan.");
        put("Playable Story Mode heist crew specialists.",
            "Spesialis kru perampokan Mode Cerita.");
        put("Alien, Astronaut, Clown, Zombie, Juggernaut & unique peds.",
            "Alien, Astronot, Badut, Zombie, Juggernaut & karakter unik.");
        put("High-detail cutscene character models (cs_* / csb_*).",
            "Model karakter cutscene berdetail tinggi (cs_* / csb_*).");
        put("Street, beach, business & suburban male pedestrians.",
            "Pejalan kaki pria kota, pantai, bisnis & pinggiran.");
        put("Street, beach, business & suburban female pedestrians.",
            "Pejalan kaki wanita kota, pantai, bisnis & pinggiran.");
        put("Workers, pilots, guards, mechanics & service males.",
            "Pekerja, pilot, penjaga, mekanik & petugas pria.");
        put("Select hair / head variation (all Story & Online styles).",
            "Pilih variasi rambut / kepala (semua gaya Story & Online).");
        put("Select torso / arms variation (all Story & Online styles).",
            "Pilih variasi lengan / tubuh (semua gaya Story & Online).");
        put("Select legs / pants variation (all Story & Online styles).",
            "Pilih variasi celana (semua gaya Story & Online).");
        put("Select shoes variation (all Story & Online styles).",
            "Pilih variasi sepatu (semua gaya Story & Online).");
        put("Select tops / jacket variation (all Story & Online styles).",
            "Pilih variasi baju / jaket (semua gaya Story & Online).");
        put("Select hat / helmet variation (0 = none).",
            "Pilih variasi topi / helm (0 = lepas).");
        put("Select glasses variation (0 = none).",
            "Pilih variasi kacamata (0 = lepas).");
        put("Workers, bartenders, strippers, staff & service females.",
            "Pekerja, bartender, staf & petugas wanita.");
        // Weapon Selector & Add-On Weapons
        put("Select Weapon", "Pilih Senjata");
        put("My Add-On Weapons", "Senjata Add-On Saya");
        put("Manage Weapon List", "Kelola Daftar Senjata");
        put("Give by Weapon Code", "Berikan dengan Kode Senjata");
        put("Melee Weapons", "Senjata Jarak Dekat");
        put("Handguns", "Pistol");
        put("Submachine Guns", "Senapan Mesin Ringan (SMG)");
        put("Shotguns", "Shotgun");
        put("Assault Rifles", "Senapan Serbu");
        put("Light Machine Guns", "Senapan Mesin (LMG)");
        put("Sniper Rifles", "Senapan Sniper");
        put("Heavy Weapons", "Senjata Berat");
        put("Throwables", "Senjata Lempar");
        put("Miscellaneous", "Lainnya");
        put("Choose individual built-in GTA V weapons organized by category.",
            "Pilih senjata bawaan GTA V secara individual berdasarkan kategori.");
        put("Auto-detected and saved custom add-on weapons.",
            "Senjata Add-On yang terdeteksi otomatis & tersimpan.");
        put("Browse auto-detected and saved custom add-on weapons.",
            "Lihat senjata Add-On yang terdeteksi otomatis & tersimpan.");
        put("Enter any built-in or add-on weapon code (e.g. WEAPON_CARBINERIFLE or m4a1).",
            "Masukkan kode senjata bawaan atau add-on (mis. WEAPON_CARBINERIFLE atau m4a1).");
        put("Knives, bats, axes, knuckles & close-combat weapons.",
            "Pisau, tongkat, kapak, buku jari & senjata jarak dekat.");
        put("Pistols, revolvers, stun gun & sidearms.",
            "Pistol, revolver, stun gun & senjata sampingan.");
        put("Micro SMG, SMG Mk II, Combat PDW & machine pistols.",
            "Micro SMG, SMG Mk II, Combat PDW & pistol mesin.");
        put("Pump, sawed-off, assault, bullpup & combat shotguns.",
            "Pump, sawed-off, assault, bullpup & combat shotgun.");
        put("AK, Carbine, Special Carbine, Bullpup & Service rifles.",
            "AK, Carbine, Special Carbine, Bullpup & Service rifle.");
        put("MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper.",
            "MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper.");
        put("Sniper, Heavy Sniper Mk II, Marksman & Precision rifles.",
            "Sniper, Heavy Sniper Mk II, Marksman & Precision rifle.");
        put("RPG, Minigun, Railgun, Grenade & Homing launchers.",
            "RPG, Minigun, Railgun, peluncur granat & peluncur rudal.");
        put("Grenades, C4 Sticky Bombs, Molotovs, Mines & Flares.",
            "Granat, Bom Tempel C4, Molotov, Ranjau & Suar.");
        put("Jerry Cans, Fire Extinguisher, Parachute & gadgets.",
            "Jeriken bensin, pemadam api, parasut & peralatan.");
        put("MANAGE WEAPON LIST", "KELOLA DAFTAR SENJATA");
        put("RESCAN", "PINDAI ULANG");
        put("AUTO SCAN", "PINDAI OTOMATIS");
        put("+ SAVE ALL", "+ SIMPAN SEMUA");
        put("Scanning add-on cars...", "Memindai mobil add-on...");
        put("Add-on cars found", "Mobil add-on ditemukan");
        put("AUTO-DETECTED ADD-ON CARS", "MOBIL ADD-ON TERDETEKSI OTOMATIS");
        put("NOT MOUNTED IN GAME (CHECK DLCLIST)", "BELUM TER-MOUNT DI GAME (CEK DLCLIST)");
        put("SAVED CUSTOM CARS", "MOBIL KUSTOM TERSIMPAN");
        put("No add-on cars detected automatically. Install vehicle mods or use Manage Car List.",
            "Tidak ada mobil add-on terdeteksi otomatis. Pasang mod kendaraan atau gunakan Kelola Daftar Mobil.");
        put("No add-on cars detected automatically. Install vehicle mods or add manually below.",
            "Tidak ada mobil add-on terdeteksi otomatis. Pasang mod kendaraan atau tambahkan manual di bawah.");
        put("Tap a car to spawn using Spawn Settings.",
            "Ketuk mobil untuk memunculkan sesuai Pengaturan Spawn.");
        put("All detected cars already saved", "Semua mobil terdeteksi sudah tersimpan");
        put("Saved detected cars", "Mobil terdeteksi disimpan");
        put("Already in saved list", "Sudah ada di daftar tersimpan");
        put("cars", "mobil");
        put("BACK TO MY ADD-ON WEAPONS", "KEMBALI KE SENJATA ADD-ON");
        put("ADD CUSTOM WEAPON TO LIST", "TAMBAH SENJATA KUSTOM KE DAFTAR");
        put("Title (e.g. M4A1 Tactical)", "Nama (mis. M4A1 Tactical)");
        put("Weapon code (e.g. WEAPON_M4A1)", "Kode senjata (mis. WEAPON_M4A1)");
        put("AUTO-DETECTED ADD-ON WEAPONS", "SENJATA ADD-ON TERDETEKSI OTOMATIS");
        put("SAVED CUSTOM WEAPONS", "SENJATA KUSTOM TERSIMPAN");
        put("SAVED WEAPONS", "SENJATA TERSIMPAN");
        put("No saved weapons yet.", "Belum ada senjata tersimpan.");
        put("Scanning add-on weapons...", "Memindai senjata add-on...");
        put("No add-on weapons detected automatically. Install weapon mods or use Manage Weapon List.",
            "Tidak ada senjata add-on terdeteksi otomatis. Pasang mod senjata atau gunakan Kelola Daftar Senjata.");
        put("Add-on weapons found", "Senjata add-on ditemukan");
        put("Add or remove custom add-on weapons.", "Tambah atau hapus senjata add-on kustom.");
        put("Tap a weapon to equip it individually.", "Ketuk senjata untuk langsung digunakan.");
        put("Enter Title and Weapon Code", "Masukkan Nama dan Kode Senjata");
        put("Weapon given", "Senjata diberikan");
        put("Weapon unavailable", "Senjata tidak tersedia");
        put("Switch to a human character first", "Gunakan karakter manusia terlebih dahulu");
        put("Jerry Cans, Fire Extinguisher & Parachute.", "Jeriken Bensin, Alat Pemadam Api & Parasut.");
        put("Added", "Ditambahkan");
        put("Removed", "Dihapus");
        put("weapons", "senjata");

        // Teleport -> Save Position
        put("Save Position", "Simpan Posisi");
        put("Save and teleport back to your custom locations.",
            "Simpan dan teleport kembali ke lokasi kustom Anda.");
        put("SAVE CURRENT POSITION", "SIMPAN POSISI SAAT INI");
        put("Save Current Position", "Simpan Posisi Saat Ini");
        put("SAVED POSITIONS", "POSISI TERSIMPAN");
        put("positions", "posisi");
        put("Tap a saved position to teleport.", "Ketuk posisi tersimpan untuk teleport.");
        put("No saved positions yet. Tap Save Current Position above to save one.",
            "Belum ada posisi tersimpan. Ketuk Simpan Posisi Saat Ini di atas untuk menyimpan.");
        put("Position name (e.g. Secret Base)", "Nama posisi (mis. Markas Rahasia)");
        put("Enter a position name", "Masukkan nama posisi");
        put("Saved", "Tersimpan");
        put("Teleported to", "Teleport ke");
        put("Delete Position", "Hapus Posisi");
        put("Remove saved position", "Hapus posisi tersimpan");

        // Player -> Ignore By Pedestrian Only
        put("Ignore By Pedestrian Only", "Diabaikan Pejalan Kaki Saja");
        put("Only civilians and ambient pedestrians ignore the player.",
            "Hanya warga sipil dan pejalan kaki yang mengabaikan pemain.");

        // Full Wardrobe (12 components + component texture + 5 props + prop texture + Refresh button)
        put("Refresh Wardrobe Data", "Segarkan Data Wardrobe");
        put("Reloads all available clothing components, props & textures for the current character model.",
            "Memuat ulang semua komponen pakaian, aksesori & tekstur yang tersedia untuk model karakter saat ini.");
        put("Wardrobe data refreshed", "Data Wardrobe diperbarui");
        put("CLOTHING COMPONENTS", "KOMPONEN PAKAIAN");
        put("PROPS & ACCESSORIES", "PROPS & AKSESORI");
        put("OUTFIT ACTIONS", "AKSI PAKAIAN");
        put("Head / Face", "Kepala / Wajah");
        put("Mask / Beard", "Topeng / Jenggot");
        put("Hair", "Rambut");
        put("Bag / Parachute", "Tas / Parasut");
        put("Accessories / Neck", "Aksesori / Leher");
        put("Undershirt / Shirt", "Kaus Dalam / Kemeja");
        put("Body Armor / Vest", "Rompi Antipeluru");
        put("Decals / Badges", "Stiker / Lencana");
        put("Component Texture", "Tekstur Komponen");
        put("Hat / Helmet", "Topi / Helm");
        put("Ears / Earrings", "Telinga / Anting");
        put("Watch (Left Wrist)", "Jam Tangan (Kiri)");
        put("Bracelet (Right Wrist)", "Gelang (Kanan)");
        put("Prop Texture", "Tekstur Prop");
        put("Clear All Props", "Lepas Semua Prop");
        put("All props cleared", "Semua prop dilepas");
        put("Outfit Randomized", "Pakaian Diacak");
        put("Default Outfit Restored", "Pakaian Bawaan Dipulihkan");
        put("Model", "Model");
        put("Select head / face variation (all Story & Online styles).",
            "Pilih variasi kepala / wajah (semua gaya Story & Online).");
        put("Select mask / beard variation (all Story & Online styles).",
            "Pilih variasi topeng / jenggot (semua gaya Story & Online).");
        put("Select hair variation (all Story & Online styles).",
            "Pilih variasi rambut (semua gaya Story & Online).");
        put("Select bag / parachute variation (all Story & Online styles).",
            "Pilih variasi tas / parasut (semua gaya Story & Online).");
        put("Select scarf, tie, chain or neck accessory variation.",
            "Pilih variasi syal, dasi, kalung, atau aksesori leher.");
        put("Select undershirt / inner shirt variation.",
            "Pilih variasi kaus dalam / kemeja dalam.");
        put("Select body armor / tactical vest variation.",
            "Pilih variasi rompi antipeluru / rompi taktis.");
        put("Select clothing decals, crew emblems & badges.",
            "Pilih variasi stiker pakaian, emblem kru & lencana.");
        put("Select color / texture variation for the last adjusted clothing component.",
            "Pilih variasi warna / tekstur untuk komponen pakaian yang terakhir diubah.");
        put("Select earrings / earpiece variation (0 = none).",
            "Pilih variasi anting / earpiece (0 = lepas).");
        put("Select left-wrist watch variation (0 = none).",
            "Pilih variasi jam tangan pergelangan kiri (0 = lepas).");
        put("Select right-wrist bracelet variation (0 = none).",
            "Pilih variasi gelang pergelangan kanan (0 = lepas).");
        put("Select color / texture variation for the last adjusted prop.",
            "Pilih variasi warna / tekstur untuk prop yang terakhir diubah.");
        put("Applies safe random clothing variations.",
            "Menerapkan variasi pakaian acak secara aman.");
        put("Restores default outfit for current model.",
            "Mengembalikan pakaian bawaan untuk model saat ini.");
        put("Removes all hats, glasses, earrings, watches & bracelets.",
            "Melepas semua topi, kacamata, anting, jam tangan & gelang.");
        put("Randomized Ped Variation", "Variasi Ped Diacak");
        put("Drop Held Entity (Grav)", "Lepas Objek Dipegang (Grav)");
        put("Delete Held Entity (Forge)", "Hapus Objek Dipegang (Forge)");
        put("LB (Hold Obj)", "LB (Tahan Objek)");
        put("Releases held Gravity Gun entity gently without throwing.",
            "Melepaskan objek Gravity Gun perlahan tanpa melontarkannya.");
        put("Deletes held Forge Gun entity (free LB opens Weapon Wheel).",
            "Menghapus objek Forge Gun yang dipegang (LB bebas tetap membuka Roda Senjata).");
        put("Confirm", "Konfirmasi");
    }

    private static void put(String en, String id) {
        Indonesian.MAP.put(en, id);
    }

    private D4TLocale() {}

    public static void init(Context ctx) {
        if (ctx == null) return;
        String saved = null;
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            if (f.exists()) {
                try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                    String line = br.readLine();
                    if (line != null) saved = line.trim();
                }
            }
        } catch (Throwable ignored) {}
        if (saved == null || saved.isEmpty()) {
            try {
                SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
                saved = sp.getString(PREF_KEY, LANG_EN);
            } catch (Throwable ignored) {}
        }
        use(normalize(saved));
    }

    public static void syncFromDisk(Context ctx) {
        if (ctx == null) return;
        long now = System.currentTimeMillis();
        if (now - sLastFileCheck < 800L) return;
        sLastFileCheck = now;
        init(ctx);
    }

    public static String getLang() {
        return sLang;
    }

    public static boolean isIndonesian() {
        return LANG_ID.equals(sLang);
    }


    private static final String[] CODES = {LANG_EN,LANG_ID,LANG_ES,"pt","zh","vi"};
    private static final String[] NAMES = {"English","Bahasa Indonesia","Espa\u00f1ol","Portugu\u00eas (Brasil)",
            "\u7b80\u4f53\u4e2d\u6587","Ti\u1ebfng Vi\u1ec7t"};
    public static String[] languages() { return NAMES.clone(); }
    public static String languageCode(int index) { return index>=0 && index<CODES.length ? CODES[index] : LANG_EN; }
    private static String normalize(String s) {
        if(s!=null) {
            int cut=s.replace('_','-').indexOf('-');
            String tag=cut<0?s:s.substring(0,cut);
            for(String code:CODES) if(code.equalsIgnoreCase(tag)) return code;
        }
        return LANG_EN;
    }
    private static void use(String code) {
        if(code.equals(sLang)) return;
        if(LANG_EN.equals(code) || LANG_ID.equals(code) || LANG_ES.equals(code)) TrainerLanguages.release();
        sLang=code;
    }
    public static boolean isSpanish() { return LANG_ES.equals(sLang); }
    public static boolean isLocalized() { return !LANG_EN.equals(sLang); }
    public static int languageIndex() {
        String code=sLang;
        for(int i=0;i<CODES.length;i++) if(CODES[i]==code) return i;
        return 0;
    }
    private static Map<String,String> dictionary() {
        String lang=sLang;
        if(LANG_ES.equals(lang)) return Spanish.MAP;
        if(LANG_ID.equals(lang)) return Indonesian.MAP;
        return TrainerLanguages.get(lang);
    }
    public static String getDisplayName() { return NAMES[languageIndex()]; }

    public static void setLang(Context ctx, String lang) {
        String norm = normalize(lang);
        use(norm);
        if (ctx == null) return;
        try {
            SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
            sp.edit().putString(PREF_KEY, norm).apply();
        } catch (Throwable ignored) {}
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            try (FileOutputStream fos = new FileOutputStream(f)) {
                fos.write(norm.getBytes(StandardCharsets.UTF_8));
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Zero-allocation O(1) exact lookup — safe for hot onDraw paths.
     */
    public static String trExact(String en) {
        if (en == null || !isLocalized()) return en;
        String exact = dictionary().get(en);
        return exact != null ? exact : en;
    }

    public static String tr(String en) {
        if (en == null || !isLocalized() || en.isEmpty()) return en;
        String exact = dictionary().get(en);
        if (exact != null) return exact;
        String trimmed = en.trim();
        if (trimmed != en) {
            String tMatch = dictionary().get(trimmed);
            if (tMatch != null) return tMatch;
        }
        boolean hasLower = false;
        for (int i = 0, n = trimmed.length(); i < n; i++) {
            char c = trimmed.charAt(i);
            if (c >= 'a' && c <= 'z') {
                hasLower = true;
                break;
            }
        }
        if (hasLower) {
            String upper = trimmed.toUpperCase(Locale.US);
            String uMatch = dictionary().get(upper);
            if (uMatch != null) return uMatch;
        }
        return trDynamic(trimmed, en);
    }

    private static String trDynamic(String s, String orig) {
        if (isSpanish()) {
            if (s.startsWith("Custom Resolution adjusted to ")) return "Resolución ajustada a " + s.substring("Custom Resolution adjusted to ".length());
            if (s.startsWith("Folder cannot be created or is not writable: ")) return "No se puede crear la carpeta ni escribir en ella: " + s.substring("Folder cannot be created or is not writable: ".length());
            if (s.startsWith("Model not available on ")) return "Modelo no disponible en " + s.substring("Model not available on ".length());
            if (s.startsWith("Personal Vehicle error (")) return "Error del vehículo personal (" + s.substring("Personal Vehicle error (".length());
            if (s.startsWith("Spawning vehicle: ") || s.startsWith("Model unsupported on mobile (crash prevented): "))
                return trExact(s.substring(0, s.indexOf(':'))) + s.substring(s.indexOf(':'));
        }
        if (isIndonesian() || isSpanish()) {
        if (s.startsWith("Apply the ") && s.endsWith(" preset live without rebuilding views (WCAG AA verified).")) {
            String name = s.substring(10, s.length() - " preset live without rebuilding views (WCAG AA verified).".length());
            return (isSpanish() ? "Aplicar el tema " : "Terapkan tema ") + trExact(name) + (isSpanish() ? " sin recargar las vistas (WCAG AA)." : " secara langsung tanpa memuat ulang tampilan (WCAG AA).");
        }
        if (s.startsWith("Results for \"")) {
            return (isSpanish() ? "Resultados para " : "Hasil untuk ") + s.substring(12);
        }
        if (s.startsWith("Pinned to Favourites: ")) {
            return (isSpanish() ? "Fijado en favoritos: " : "Disematkan ke Favorit: ") + tr(s.substring(22));
        }
        if (s.startsWith("Color Studio \u00b7 ")) {
            return (isSpanish() ? "Estudio de color · " : "Studio Warna \u00b7 ") + tr(s.substring(15));
        }
        if (s.startsWith("Added: ")) return (isSpanish() ? "Añadido: " : "Ditambahkan: ") + s.substring(7);
        if (s.startsWith("Removed: ")) return (isSpanish() ? "Eliminado: " : "Dihapus: ") + s.substring(9);
        if (s.startsWith("MANAGE CAR LIST (")) return (isSpanish() ? "GESTIONAR COCHES (" : "KELOLA DAFTAR MOBIL (") + s.substring(17);
        if (s.startsWith("SAVED CARS (")) return (isSpanish() ? "COCHES GUARDADOS (" : "MOBIL TERSIMPAN (") + s.substring(12);
        if (s.startsWith("ACTIVE SQUAD (")) return (isSpanish() ? "ESCUADRÓN ACTIVO (" : "PASUKAN AKTIF (") + s.substring(14);
        if (s.startsWith("SPAWN (")) return (isSpanish() ? "CREAR (" : "SPAWN (") + s.substring(7);
        if (s.startsWith("INSPECT #")) return (isSpanish() ? "INSPECCIONAR #" : "INSPEKSI #") + s.substring(9);
        if (s.startsWith("Active: ")) return (isSpanish() ? "Activo: " : "Aktif: ") + s.substring(8);
        if (s.startsWith("Standby \u2022 ")) return (isSpanish() ? "En espera • " : "Siaga \u2022 ") + s.substring(10);
        if (s.startsWith("Custom model selected: ")) return (isSpanish() ? "Modelo personalizado elegido: " : "Model kustom dipilih: ") + s.substring(23);
        if (s.startsWith("Saved profile: ")) return (isSpanish() ? "Perfil guardado: " : "Profil disimpan: ") + s.substring(15);
        if (s.startsWith("Deleted profile: ")) return (isSpanish() ? "Perfil eliminado: " : "Profil dihapus: ") + s.substring(17);
        if (s.startsWith("Duplicated: ")) return (isSpanish() ? "Duplicado: " : "Diduplikasi: ") + s.substring(12);
        if (s.startsWith("Renamed profile to: ")) return (isSpanish() ? "Perfil renombrado a: " : "Nama profil diubah ke: ") + s.substring(20);
        if (s.startsWith("Overhead label set: ")) return (isSpanish() ? "Etiqueta superior: " : "Label atas diatur: ") + s.substring(20);
        if (s.startsWith("Updated #")) return (isSpanish() ? "Actualizado #" : "Diperbarui #") + s.substring(9);
        if (s.endsWith(" cars")) return s.substring(0, s.length() - 5) + (isSpanish() ? " coches" : " mobil");
        if (s.endsWith(" categories")) return s.substring(0, s.length() - 11) + (isSpanish() ? " categorías" : " kategori");
        if (s.endsWith(" vehicles")) return s.substring(0, s.length() - 9) + (isSpanish() ? " vehículos" : " kendaraan");
        } else {
            int mark=s.indexOf(": ");
            if(mark>0) {
                String title=dictionary().get(s.substring(0,mark));
                if(title!=null) return title+s.substring(mark);
            }
            int space=s.indexOf(' ');
            if(space>0 && Character.isDigit(s.charAt(0))) {
                String type=dictionary().get(s.substring(space+1));
                if(type!=null) return s.substring(0,space+1)+type;
            }
        }
        int lp = s.lastIndexOf(" (");
        if (lp > 1 && s.endsWith(")")) {
            String head = s.substring(0, lp);
            String trHead = dictionary().get(head);
            if (trHead != null) return trHead + s.substring(lp);
        }
        if (s.contains(" > ")) {
            String[] parts = s.split(" > ");
            StringBuilder sb = new StringBuilder(s.length() + 16);
            for (int i = 0; i < parts.length; i++) {
                if (i > 0) sb.append(" > ");
                String p = parts[i];
                String tp = dictionary().get(p);
                sb.append(tp != null ? tp : p);
            }
            return sb.toString();
        }
        return orig;
    }

    public static String[] trArray(String[] arr) {
        if (arr == null || !isLocalized()) return arr;
        String[] out = new String[arr.length];
        for (int i = 0; i < arr.length; i++) {
            out[i] = tr(arr[i]);
        }
        return out;
    }

    public static String fingerprintError(String details) {
        String message = tr("Unknown libgtav.so fingerprint — native bridge disabled");
        return details == null ? message : message + " (" + details + ")";
    }

    public static String pick(String en, String id) {
        return isIndonesian() ? id : tr(en);
    }
}
