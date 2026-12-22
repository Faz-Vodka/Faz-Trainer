# D4 Trainer 2.6 · Build 40
Android 11 ke atas • ARM64

Kini kamu bisa memilih preset grafis tanpa kehilangan kendali atas resolusi dan FPS. Musik dan bahasa launcher juga bisa diatur terpisah dari game.

## Yang baru di 2.6

### Sembilan pilihan Graphics Preset
Buka Settings → Graphics → Graphics Preset.

- Custom menjadi pilihan awal untuk instalasi baru. Atur Graphics dan Texture Quality secara terpisah. Pilih Custom juga di baris Graphics untuk mengatur bayangan, rumput, pantulan, dan efek satu per satu.
- Auto memilih preset sebelum game dimulai berdasarkan kemampuan perangkat, RAM yang tersedia, ukuran layar, serta hasil benchmark dan informasi mod jika ada. Preset tidak berganti saat kamu bermain.
- Endurance dan Battery Saver mengutamakan daya tahan baterai. Performance mengurangi beban grafis. Balanced menyeimbangkan detail dan kelancaran.
- Clarity, Fidelity, dan Maximum menawarkan detail lebih tinggi untuk perangkat yang mampu menjalankannya.

Selain Custom, preset mengatur dan mengunci Graphics serta Texture Quality. Kembali ke Custom untuk memulihkan pilihan manualmu. Pilihan Auto dan Balanced dari versi lama tetap dikenali. Power Saver beralih ke Battery Saver.

**Contoh rekomendasi untuk layar 2400 × 1080**

| Preset | Resolusi | Tekstur |
| --- | --- | --- |
| Endurance | 800 × 360 | Normal |
| Battery Saver | 960 × 432 | Normal |
| Performance | 1200 × 540 | Normal |
| Balanced | 1332 × 600 | High |
| Clarity | 1600 × 720 | High |
| Fidelity | 2000 × 900 | Very High |
| Maximum | 2400 × 1080 | Very High |

Auto bisa memakai hasil benchmark yang sudah ada tanpa menjalankan tes baru. Auto hanya memilih Maximum jika hasil benchmark dan kemampuan perangkat mendukungnya. Kamu tetap bisa memilih Maximum sendiri.

### Resolusi dan FPS tetap bebas
- Resolution, Custom Resolution, dan Custom Ratio kini ada di bagian Graphics. Label Recommended mengikuti preset dan rasio layar. Contohnya, Battery Saver menyarankan 960 × 432 pada layar 2400 × 1080. Resolusi manual tetap berlaku saat berganti preset.
- Kalau perintah di `commandline.txt` mengesampingkan pilihanmu, launcher menampilkan peringatan. Periksa pengaturan tersebut jika tampilan game berbeda dari yang dipilih.
- Target FPS dan V-Sync tetap di Display. Pilih 30, 45, 60, 90, 120 FPS, atau Unlimited. Preset tidak mengubah pilihan ini.
- Low Memory Mode ada di bagian paling bawah Graphics dan tetap mati secara bawaan.

### Launcher, RAM, dan stabilitas
- Di bawah Mod Pool Limit, pilih bahasa launcher atau matikan Launcher Music. Suara game dan efek tombol tetap aktif. Tutup Settings untuk menerapkan bahasa.
- Launcher dan trainer masing-masing mendukung bahasa Inggris, Indonesia, Spanyol, Portugis Brasil, Mandarin sederhana, dan Vietnam. Beberapa dialog lama masih berbahasa Inggris.
- Launcher memakai ulang hasil benchmark. Saat RAM menipis, trainer lebih cepat mengembalikan memori yang menganggur tanpa memaksa pelepasan model aktif. Laporan crash kini mencatat sisa RAM dan ambang memori Android.

## Perbaikan yang ikut dibawa dari rangkaian 2.5.1

### Mod dan file game
- Direct Installation mencadangkan file yang diganti. Separated memakai salinan di game/mods dan mempertahankan update.rpf yang sudah kamu ubah. Saat mod terakhir dilepas, arsip lama dipulihkan atau salinan otomatis dibersihkan.
- Mod rambut, pakaian, dan lainnya bisa berbagi arsip jika mengubah entri berbeda. Pemasangan yang saling menimpa akan dihentikan.
- Pendaftaran DLC dan pembacaan folder mods kini mengenali lebih banyak susunan folder, termasuk perbedaan huruf besar dan kecil. Pemasang OIV membaca arsip mod yang sedang aktif saat mengubah arsip di dalam RPF.
- Dukungan ZIP bertingkat, DLC tambahan, folder game kustom, dan penanganan error Unsafe mod path serta ATOMIC_MOVE diperbaiki.
- Separated mendukung hingga 256 paket. Batas instalasi naik menjadi 4.096 file per kelompok dan hingga 16.384 entri untuk ZIP yang dikenali langsung. Skrip PC yang memerlukan Script Hook V atau .NET belum didukung.

### Kontrol, kendaraan, dan Object Spooner
- Perbaikan sentuhan yang meleset pada tombol A, menu, dan kontrol game, termasuk setelah berpindah aplikasi.
- Geser speedometer dan bar NOS secara terpisah lewat Custom Position. Buka Vehicle Options → Speedometers atau Nitrous → Custom Position, lalu geser atau ketuk posisi tujuan dan simpan. Kamu juga bisa membatalkan atau mengatur ulang letaknya. Tampilan RPM dan NOS lebih konsisten.
- Perbaikan lampu neon bawah, Rainbow Neon saat berganti kendaraan, serta pesan native bridge disabled pada Vehicle Spawner di instalasi yang kompatibel. Memilih warna tetap atau Off menghentikan Rainbow dan warna mobil sebelumnya dipulihkan saat berpindah kendaraan.
- Wardrobe mengutamakan pilihan terakhir saat kamu cepat berganti item. Object Spooner bisa menyimpan 50 adegan berisi hingga 64 objek, karakter, atau kendaraan per adegan, terpisah dari teleportasi. Buka Manage Saved Files untuk memuat atau menghapus adegan dari kartu. Simpanan lama masih ada di Legacy Spooner files.

### Grafis, performa, dan pembaruan
- Lowest mempertahankan kepadatan lalu lintas normal. Pilihan tekstur Normal, High, dan Very High tersedia secara manual di semua kelas RAM. Grafik manual tetap menyediakan Lowest, Low, Default, Ultra, dan Custom. Skala resolusi tambahan mulai sekitar 33% tersedia jika ukuran layar memadai.
- Pemindaian mod, pembaruan HUD, dan pengelolaan memori lebih ringan. Launcher memeriksa update.rpf, mpHeist4, dan kelengkapan mod Dismemberment sebelum bermain.
- Pada data game 1.61.1 dan 1.73.0, trainer menyesuaikan pembersihan memori dengan beban. Profil High dan Extreme menghindari alokasi slot arsip tambahan jika tidak terdeteksi mod atau DLC kustom. Speedometer hanya meminta data kendaraan saat diperlukan.
- Pesan diagnostik membantu mengenali masalah model karakter dan Community Stats. Pembaru bawaan memeriksa versi, kompatibilitas Android, tanda tangan, dan kelengkapan APK. Aktivasi online dihapus sejak 2.5.1 build 37.

## Cara memperbarui
Cadangkan save dan mod. Pasang APK resmi 2.6 langsung di atas 2.5.1 dengan tanda tangan yang sama. Tidak perlu menghapus data. Nomor build tetap 40, jadi periksa tulisan 2.6 setelah memasang. Game tetap bisa dimainkan offline tanpa aktivasi.

Performa bergantung pada perangkat dan kombinasi mod. Jika RAM terbatas, coba Battery Saver dan Mod Pool Limit Standard.

Kode sumber D4 Trainer 2.6 tersedia dengan lisensi GPL-3.0-only. Pemain cukup mengunduh APK.
