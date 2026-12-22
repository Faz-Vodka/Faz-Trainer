
import java.io.File;
import java.nio.file.Files;
import brut.androlib.smali.SmaliDecoder;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;

public class BaksmaliRunner {
    public static void main(String[] args) throws Exception {
        File zip = new File(args[0]);
        File dex = new File(args[1]);
        File out = new File(args[2]);
        byte[] bytes = Files.readAllBytes(dex.toPath());
        DexBackedDexFile df = new DexBackedDexFile(bytes, 0);
        new SmaliDecoder(zip, false).decodeFile(df, out);
        System.out.println("SmaliDecoder succeeded -> " + out.getAbsolutePath());
    }
}
