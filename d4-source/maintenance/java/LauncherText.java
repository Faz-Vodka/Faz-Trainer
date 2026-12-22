package com.d4trainer.plus;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.view.ViewGroup;
import java.util.*;

public final class LauncherText {
    private LauncherText(){}
    private static final String[] CODES={"en","id","es","pt","zh","vi"};
    private static final String[] PROFILES={"CUSTOM","AUTO","ENDURANCE","BATTERY SAVER","PERFORMANCE","BALANCED","CLARITY","FIDELITY","MAXIMUM"};
    private static int language=-1;
    public static String[] codes(){return CODES.clone();}
    public static String[] names(){return new String[]{"English","Bahasa Indonesia","Español","Português (Brasil)","简体中文","Tiếng Việt"};}
    public static String[] music(){return new String[]{word("ON"),word("OFF")};}
    public static String[] presetNames(){
        String[] result=new String[PROFILES.length];
        for(int i=0;i<result.length;i++)result[i]=preset(i);
        return result;
    }
    public static String preset(int index){return word(PROFILES[index]);}
    private static int index(String code){
        if("in".equals(code))return 1;
        for(int i=0;i<CODES.length;i++)if(CODES[i].equals(code))return i;
        return 0;
    }
    static void init(SharedPreferences p){
        language=index(p.getString("launcherLanguage",Locale.getDefault().getLanguage()));
        if(!p.contains("launcherLanguage"))p.edit().putString("launcherLanguage",CODES[language]).apply();
    }
    public static void applyLanguage(Activity a){
        if(a.isFinishing()||a.isDestroyed()||a.isChangingConfigurations())return;
        SharedPreferences p=a.getSharedPreferences("launcher",0);
        if(index(p.getString("launcherLanguage","en"))!=language)a.recreate();
    }
    public static boolean play(Context c){return !"off".equals(c.getSharedPreferences("launcher",0).getString("launcherMusic",""));}
    public static String translate(String[] text,int device){
        int i=language<0?device:language==2?4:language==3?5:language==4?12:0;
        if(language==1||language==5)return word(text[0]);
        return text[i>=0&&i<text.length?i:0];
    }
    public static String word(String s){
        if(language<=0||s==null)return s;
        switch(s){
            case "LANGUAGE":return language==1?"BAHASA":language==2?"IDIOMA":language==3?"IDIOMA":language==4?"语言":"NGÔN NGỮ";
            case "LAUNCHER MUSIC":return language==1?"MUSIK LAUNCHER":language==2?"MÚSICA DEL INICIO":language==3?"MÚSICA DO MENU":language==4?"启动器音乐":"NHẠC TRÌNH KHỞI CHẠY";
            case "GRAPHICS PRESET":return language==1?"PRESET GRAFIS":language==2?"PERFIL GRÁFICO":language==3?"PERFIL GRÁFICO":language==4?"画质预设":"CẤU HÌNH ĐỒ HỌA";
            case "CUSTOM":return language==1?"KUSTOM":language==2?"PERSONALIZADO":language==3?"PERSONALIZADO":language==4?"自定义":"TÙY CHỈNH";
            case "AUTO":return language==1?"OTOMATIS":language==2?"AUTOMÁTICO":language==3?"AUTOMÁTICO":language==4?"自动":"TỰ ĐỘNG";
            case "ENDURANCE":return language==1?"DAYA TAHAN":language==2?"AUTONOMÍA":language==3?"AUTONOMIA":language==4?"长续航":"TIẾT KIỆM TỐI ĐA";
            case "BATTERY SAVER":return language==1?"HEMAT DAYA":language==2?"AHORRO DE BATERÍA":language==3?"ECONOMIA DE BATERIA":language==4?"省电":"TIẾT KIỆM PIN";
            case "PERFORMANCE":return language==1?"PERFORMA":language==2?"RENDIMIENTO":language==3?"DESEMPENHO":language==4?"性能":"HIỆU NĂNG";
            case "BALANCED":return language==1?"SEIMBANG":language==2?"EQUILIBRADO":language==3?"EQUILIBRADO":language==4?"均衡":"CÂN BẰNG";
            case "CLARITY":return language==1?"KETAJAMAN":language==2?"NITIDEZ":language==3?"NITIDEZ":language==4?"清晰":"SẮC NÉT";
            case "FIDELITY":return language==1?"DETAIL TINGGI":language==2?"FIDELIDAD":language==3?"FIDELIDADE":language==4?"高保真":"CHI TIẾT CAO";
            case "MAXIMUM":return language==1?"MAKSIMAL":language==2?"MÁXIMO":language==3?"MÁXIMO":language==4?"极致":"TỐI ĐA";
            case "Recommended":return language==1?"Disarankan":language==2?"Recomendada":language==3?"Recomendada":language==4?"推荐":"Đề xuất";
            case "LOWEST":return language==1?"TERENDAH":language==2?"MÍNIMO":language==3?"MÍNIMO":language==4?"最低":"THẤP NHẤT";
            case "LOW MEMORY MODE":return language==1?"MODE HEMAT RAM":language==2?"MODO DE MEMORIA BAJA":language==3?"MODO DE POUCA MEMÓRIA":language==4?"低内存模式":"CHẾ ĐỘ ÍT RAM";
            case "CUSTOM RESOLUTION":return language==1?"RESOLUSI KUSTOM":language==2?"RESOLUCIÓN PERSONALIZADA":language==3?"RESOLUÇÃO PERSONALIZADA":language==4?"自定义分辨率":"ĐỘ PHÂN GIẢI TÙY CHỈNH";
            case "NORMAL":return language==1?"NORMAL":language==2?"NORMAL":language==3?"NORMAL":language==4?"普通":"BÌNH THƯỜNG";
            case "HIGH":return language==1?"TINGGI":language==2?"ALTA":language==3?"ALTA":language==4?"高":"CAO";
            case "VERY HIGH":return language==1?"SANGAT TINGGI":language==2?"MUY ALTA":language==3?"MUITO ALTA":language==4?"非常高":"RẤT CAO";
            case "DEFAULT":return language==1?"BAWAAN":language==2?"PREDETERMINADO":language==3?"PADRÃO":language==4?"默认":"MẶC ĐỊNH";
            case "ON":return language==1?"AKTIF":language==2?"SÍ":language==3?"SIM":language==4?"开":"BẬT";
            case "OFF":return language==1?"NONAKTIF":language==2?"NO":language==3?"NÃO":language==4?"关":"TẮT";
            case "Choose Custom to edit graphics and textures. Presets leave FPS and V-Sync unchanged.":return language==1?"Pilih Kustom untuk mengatur grafis dan tekstur. Preset tidak mengubah FPS atau V-Sync.":language==2?"Elige Personalizado para editar gráficos y texturas. No se modifican los FPS ni V-Sync.":language==3?"Escolha Personalizado para editar gráficos e texturas. FPS e V-Sync não mudam.":language==4?"选择自定义可编辑图形和纹理。预设不改变帧率或垂直同步。":"Chọn Tùy chỉnh để sửa đồ họa và kết cấu. FPS và V-Sync được giữ nguyên.";
            case "Close Settings to apply the launcher language. Game and trainer languages stay unchanged.":return language==1?"Tutup Pengaturan untuk menerapkan bahasa launcher. Bahasa game dan trainer tetap.":language==2?"Cierra Ajustes para aplicar el idioma del iniciador. El juego y el trainer no cambian.":language==3?"Feche as configurações para aplicar o idioma do menu. O jogo e o trainer não mudam.":language==4?"关闭设置后应用启动器语言，不影响游戏和修改器。":"Đóng cài đặt để áp dụng ngôn ngữ trình khởi chạy. Trò chơi và trainer không đổi.";
            case "Play music in the launcher. Game audio and button sounds are independent.":return language==1?"Musik di launcher saja. Audio game dan suara tombol tidak terpengaruh.":language==2?"Solo música del inicio. No afecta al juego ni a los botones.":language==3?"Apenas música do menu. Não afeta o jogo nem os botões.":language==4?"仅控制启动器音乐，不影响游戏和按键音。":"Chỉ bật nhạc trình khởi chạy. Âm thanh trò chơi và nút không đổi.";
            case "Recommended follows the preset. Manual resolutions stay selected when switching presets.":return language==1?"Disarankan mengikuti preset. Resolusi manual tetap dipakai saat mengganti preset.":language==2?"Recomendada sigue el perfil. Se conserva la resolución manual al cambiar de perfil.":language==3?"Recomendada segue o perfil. A resolução manual é mantida ao trocar de perfil.":language==4?"推荐分辨率跟随预设。手动分辨率在更换预设后保留。":"Đề xuất theo cấu hình. Độ phân giải thủ công được giữ khi đổi cấu hình.";
            case "Higher textures use more RAM. Select the Custom preset to edit this setting.":return language==1?"Tekstur lebih tinggi memakai lebih banyak RAM. Pilih preset Kustom untuk mengubahnya.":language==2?"Mayor calidad usa más RAM. Elige Personalizado para cambiarla.":language==3?"Maior qualidade usa mais RAM. Escolha Personalizado para editar.":language==4?"高质量纹理占用更多内存。选择自定义预设来更改。":"Kết cấu cao dùng nhiều RAM hơn. Chọn Tùy chỉnh để thay đổi.";
            case "An explicit launch command overrides this setting.":return language==1?"Perintah peluncuran manual mengesampingkan setelan ini.":language==2?"Un comando de inicio tiene prioridad.":language==3?"Um comando de inicialização tem prioridade.":language==4?"启动命令优先于此设置。":"Lệnh khởi chạy được ưu tiên.";
            case "Game data location":return language==1?"Lokasi data game":language==5?"Vị trí dữ liệu trò chơi":s;
            case "Application data":return language==1?"Data aplikasi":language==5?"Dữ liệu ứng dụng":s;
            case "Specify your extracted game data location":return language==1?"Pilih lokasi data game yang sudah diekstrak":language==5?"Chọn thư mục dữ liệu đã giải nén":s;
            case "Game data is unavailable or incomplete. Select a game data location.":return language==1?"Data game tidak ada atau belum lengkap. Pilih lokasi data game.":language==5?"Dữ liệu trò chơi bị thiếu. Hãy chọn thư mục dữ liệu.":s;
            case "STORY":return language==1?"CERITA":language==5?"CỐT TRUYỆN":s;
            case "SETTINGS":return language==1?"PENGATURAN":language==5?"CÀI ĐẶT":s;
            case "Settings":return language==1?"Pengaturan":language==5?"Cài đặt":s;
            case "RESOLUTION":return language==1?"RESOLUSI":language==5?"ĐỘ PHÂN GIẢI":s;
            case "NATIVE":return language==1?"ASLI":language==5?"GỐC":s;
            case "TARGET FPS":return language==1?"TARGET FPS":language==5?"FPS MỤC TIÊU":s;
            case "GRAPHICS":return language==1?"GRAFIS":language==5?"ĐỒ HỌA":s;
            case "SHADOW QUALITY":return language==1?"KUALITAS BAYANGAN":language==5?"CHẤT LƯỢNG BÓNG":s;
            case "SOFT SHADOWS":return language==1?"BAYANGAN LEMBUT":language==5?"BÓNG MỀM":s;
            case "HIGH RESOLUTION SHADOWS":return language==1?"BAYANGAN RESOLUSI TINGGI":language==5?"BÓNG ĐỘ PHÂN GIẢI CAO":s;
            case "LONG SHADOWS":return language==1?"BAYANGAN PANJANG":language==5?"BÓNG DÀI":s;
            case "EXTENDED SHADOW DISTANCE":return language==1?"JARAK BAYANGAN TAMBAHAN":language==5?"KHOẢNG CÁCH BÓNG MỞ RỘNG":s;
            case "REFLECTION QUALITY":return language==1?"KUALITAS PANTULAN":language==5?"CHẤT LƯỢNG PHẢN CHIẾU":s;
            case "AMBIENT OCCLUSION":return language==1?"BAYANGAN AMBIEN":language==5?"ĐỔ BÓNG MÔI TRƯỜNG":s;
            case "GRASS QUALITY":return language==1?"KUALITAS RUMPUT":language==5?"CHẤT LƯỢNG CỎ":s;
            case "PARTICLES QUALITY":return language==1?"KUALITAS PARTIKEL":language==5?"CHẤT LƯỢNG HẠT":s;
            case "WATER QUALITY":return language==1?"KUALITAS AIR":language==5?"CHẤT LƯỢNG NƯỚC":s;
            case "POST FX":return language==1?"EFEK PASCA-PROSES":language==5?"HẬU KỲ":s;
            case "MOTION BLUR":return language==1?"EFEK BURAM GERAK":language==5?"LÀM MỜ CHUYỂN ĐỘNG":s;
            case "FOG VOLUMES":return language==1?"KABUT VOLUMETRIK":language==5?"SƯƠNG MÙ THỂ TÍCH":s;
            case "ANISOTROPIC FILTERING":return language==1?"FILTER ANISOTROPIK":language==5?"LỌC DỊ HƯỚNG":s;
            case "DRAW DISTANCE":return language==1?"JARAK PANDANG":language==5?"TẦM NHÌN":s;
            case "PIN THREADS TO CORES":return language==1?"IKAT THREAD KE INTI CPU":language==5?"GHIM LUỒNG VÀO LÕI CPU":s;
            case "VULKAN DRIVER":return language==1?"DRIVER VULKAN":language==5?"TRÌNH ĐIỀU KHIỂN VULKAN":s;
            case "SYSTEM":return language==1?"SISTEM":language==5?"HỆ THỐNG":s;
            case "Import driver (.zip)":return language==1?"Impor driver (.zip)":language==5?"Nhập trình điều khiển (.zip)":s;
            case "DISTANCE SCALING":return language==1?"SKALA JARAK":language==5?"TỶ LỆ KHOẢNG CÁCH":s;
            case "EXTENDED DISTANCE SCALING":return language==1?"SKALA JARAK TAMBAHAN":language==5?"TỶ LỆ KHOẢNG CÁCH MỞ RỘNG":s;
            case "POPULATION DENSITY":return language==1?"KEPADATAN POPULASI":language==5?"MẬT ĐỘ DÂN CƯ":s;
            case "POPULATION VARIETY":return language==1?"VARIASI POPULASI":language==5?"ĐA DẠNG DÂN CƯ":s;
            case "Benchmark Runs":return language==1?"Hasil Uji Performa":language==5?"Kết quả đo hiệu năng":s;
            case "DISPLAY":return language==1?"TAMPILAN":language==5?"HIỂN THỊ":s;
            case "TOOLS":return language==1?"ALAT":language==5?"CÔNG CỤ":s;
            case "PAST RUNS":return language==1?"HASIL SEBELUMNYA":language==5?"CÁC LẦN CHẠY TRƯỚC":s;
            case "No benchmark runs yet.":return language==1?"Belum ada hasil uji.":language==5?"Chưa có kết quả.":s;
            case "BENCHMARK RESULTS":return language==1?"HASIL UJI PERFORMA":language==5?"KẾT QUẢ ĐO HIỆU NĂNG":s;
            case "Remove a driver":return language==1?"Hapus driver":language==5?"Xóa trình điều khiển":s;
            case "LOW":return language==1?"RENDAH":language==5?"THẤP":s;
            case "UNLIMITED":return language==1?"TANPA BATAS":language==5?"KHÔNG GIỚI HẠN":s;
            case "Applied the next time the game starts.":return language==1?"Diterapkan saat game dimulai ulang.":language==5?"Áp dụng khi mở lại trò chơi.":s;
            case "PLAY":return language==1?"MAIN":language==5?"CHƠI":s;
            case "Command line":return language==1?"Baris perintah":language==5?"Dòng lệnh":s;
            case "Clear cache":return language==1?"Hapus cache":language==5?"Xóa bộ nhớ đệm":s;
            case "Password":return language==1?"Kata sandi":language==5?"Mật khẩu":s;
            case "SIGN IN":return language==1?"MASUK":language==5?"ĐĂNG NHẬP":s;
            case "Create account":return language==1?"Buat akun":language==5?"Tạo tài khoản":s;
            case "Friends":return language==1?"Teman":language==5?"Bạn bè":s;
            case "Account":return language==1?"Akun":language==5?"Tài khoản":s;
            case "Sign out":return language==1?"Keluar akun":language==5?"Đăng xuất":s;
            case "Game ready.":return language==1?"Game siap.":language==5?"Trò chơi đã sẵn sàng.":s;
            case "Shader cache: %s":return language==1?"Cache shader %s":language==5?"Bộ nhớ đệm shader %s":s;
            case "empty":return language==1?"kosong":language==5?"trống":s;
            case "Run benchmark":return language==1?"Mulai uji performa":language==5?"Đo hiệu năng":s;
            case "Run":return language==1?"Mulai":language==5?"Chạy":s;
            case "Saved":return language==1?"Tersimpan":language==5?"Đã lưu":s;
            case "Clear shader cache":return language==1?"Hapus cache shader":language==5?"Xóa bộ nhớ đệm shader":s;
            case "Clear":return language==1?"Hapus":language==5?"Xóa":s;
            case "Select":return language==1?"Pilih":language==5?"Chọn":s;
            case "Back":return language==1?"Kembali":language==5?"Quay lại":s;
            case "Close":return language==1?"Tutup":language==5?"Đóng":s;
            case "Save":return language==1?"Simpan":language==5?"Lưu":s;
            case "Cancel":return language==1?"Batal":language==5?"Hủy":s;
            case "TEXTURE QUALITY":return language==1?"KUALITAS TEKSTUR":language==5?"CHẤT LƯỢNG KẾT CẤU":s;
            case "Game data version":return language==1?"Versi data game":language==5?"Phiên bản dữ liệu":s;
            case "Mod pool limit":return language==1?"Batas pool mod":language==5?"Giới hạn bộ nhớ mod":s;
            case "Standard":return language==1?"Standar":language==5?"Tiêu chuẩn":s;
            case "High (8GB+ RAM)":return language==1?"Tinggi (RAM 8GB+)":language==5?"Cao (RAM 8GB+)":s;
            case "Extreme (12GB+ RAM)":return language==1?"Ekstrem (RAM 12GB+)":language==5?"Cực cao (RAM 12GB+)":s;
            case "Use this folder":return language==1?"Gunakan folder ini":language==5?"Dùng thư mục này":s;
            case "Choose storage":return language==1?"Pilih penyimpanan":language==5?"Chọn bộ nhớ":s;
            case "Internal storage":return language==1?"Penyimpanan internal":language==5?"Bộ nhớ trong":s;
            case "Choose a frame rate or Unlimited. Changing presets keeps your choice.":return language==1?"Pilih target FPS atau Tanpa Batas. Pilihan tetap saat preset berubah.":language==2?"Elige los FPS o Sin límite. Cambiar de perfil conserva tu elección.":language==3?"Escolha o FPS ou Sem limite. A escolha é mantida ao trocar o perfil.":language==4?"选择帧率或无限制。切换预设会保留你的选择。":"Chọn FPS hoặc Không giới hạn. Đổi cấu hình vẫn giữ lựa chọn.";
            case "Reclaim idle memory independently of graphics quality. Off by default.":return language==1?"Lepaskan memori menganggur tanpa mengubah kualitas grafis. Bawaan nonaktif.":language==2?"Libera memoria sin cambiar la calidad gráfica. Desactivado por defecto.":language==3?"Libera memória sem alterar a qualidade gráfica. Desativado por padrão.":language==4?"释放闲置内存，不影响画质。默认关闭。":"Giải phóng bộ nhớ nhàn rỗi mà không đổi đồ họa. Mặc định tắt.";
            case "Standard uses the original pools. High and Extreme reserve more room for mods and may use more RAM.":return language==1?"Standar memakai kapasitas bawaan. Tinggi dan Ekstrem menyediakan lebih banyak ruang untuk mod dan bisa memakai lebih banyak RAM.":language==2?"Estándar usa la capacidad original. Alto y Extremo pueden usar más RAM para mods.":language==3?"Padrão mantém a capacidade original. Alto e Extremo podem usar mais RAM para mods.":language==4?"标准使用原始容量。高和极高可为模组提供更多空间，也可能消耗更多内存。":"Tiêu chuẩn dùng dung lượng gốc. Mức cao và cực cao cho phép nhiều mod hơn và có thể dùng nhiều RAM hơn.";
            case "AGGRESSIVE":return language==1?"AGRESIF":language==2?"AGRESIVO":language==3?"AGRESSIVO":language==4?"激进":"MẠNH";
            default:return s;
        }
    }
    private static int overrides;
    public static void inspectCommands(String raw){
        overrides=0;
        if(raw==null||raw.isEmpty())return;
        String cli=raw.indexOf('#')<0?raw:raw.replaceAll("(?m)#.*$","");
        if(has(cli,"-androidQuality")||has(cli,"-androidGfx")||has(cli,"-globalLOD"))overrides|=1;
        if(has(cli,"-textureQuality"))overrides|=2;
        if(has(cli,"-width")||has(cli,"-height"))overrides|=4;
        if(has(cli,"-androidFpsTarget"))overrides|=8;
        if(has(cli,"-androidNoVSync"))overrides|=16;
    }
    private static boolean has(String cli,String key){return CustomGraphicsHelper.hasCliFlag(cli,key);}
    public static String help(String key){
        int flag="quality".equals(key)||"graphicsPreset".equals(key)?1:"textureQuality".equals(key)?2:
            "resolution".equals(key)?4:"fpsTarget".equals(key)?8:"vsync".equals(key)?16:0;
        if((overrides&flag)!=0)return word("An explicit launch command overrides this setting.");
        switch(key){
            case "graphicsPreset":case "quality":return word("Choose Custom to edit graphics and textures. Presets leave FPS and V-Sync unchanged.");
            case "launcherLanguage":return word("Close Settings to apply the launcher language. Game and trainer languages stay unchanged.");
            case "launcherMusic":return word("Play music in the launcher. Game audio and button sounds are independent.");
            case "resolution":return word("Recommended follows the preset. Manual resolutions stay selected when switching presets.");
            case "textureQuality":return word("Higher textures use more RAM. Select the Custom preset to edit this setting.");
            case "fpsTarget":return word("Choose a frame rate or Unlimited. Changing presets keeps your choice.");
            case "lowMemoryMode":return word("Reclaim idle memory independently of graphics quality. Off by default.");
            case "modPoolLimit":return word("Standard uses the original pools. High and Extreme reserve more room for mods and may use more RAM.");
            default:return null;
        }
    }
    // Move existing rows once, then mirror their visual order for controller traversal.
    public static void arrange(ViewGroup panel,List<View> rows,Map<View,String> keys,View details){
        View resolution=null,vsync=null,low=null,quality=null,texture=null,preset=null;
        for(View v:rows){
            String k=keys.get(v);
            if("resolution".equals(k)&&resolution==null)resolution=v;
            if("vsync".equals(k))vsync=v;
            if("lowMemoryMode".equals(k))low=v;
            if("quality".equals(k))quality=v;
            if("textureQuality".equals(k))texture=v;
            if("graphicsPreset".equals(k))preset=v;
        }
        int start=panel.indexOfChild(resolution),end=panel.indexOfChild(vsync);
        if(start<0||end<=start||quality==null||texture==null||low==null||preset==null)return;
        for(int n=end-start;n>0;n--){
            View v=panel.getChildAt(start);
            panel.removeViewAt(start);
            panel.addView(v,panel.indexOfChild(quality));
        }
        panel.removeView(details);
        panel.removeView(low);
        panel.addView(details,panel.indexOfChild(texture)+1);
        panel.addView(low,panel.indexOfChild(details)+1);
        Set<View> pending=new HashSet<>(rows);
        ArrayList<View> ordered=new ArrayList<>(rows.size());
        collect(panel,pending,ordered);
        for(View v:rows)if(pending.contains(v))ordered.add(v);
        rows.clear();rows.addAll(ordered);
    }
    private static void collect(ViewGroup group,Set<View> pending,List<View> out){
        for(int i=0;i<group.getChildCount();i++){
            View v=group.getChildAt(i);
            if(pending.remove(v))out.add(v);
            else if(v instanceof ViewGroup)collect((ViewGroup)v,pending,out);
        }
    }
}
