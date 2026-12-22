package com.d4trainer.plus;
import java.nio.file.*;
import java.util.zip.*;
import java.io.*;
public final class EngineChecks {
    public static void main(String[] args) throws Exception {
        String apk=args[0];
        if(!EngineCheck.inspect(apk,null,null).startsWith("MATCH ")) throw new AssertionError("release");
        Path path=Files.createTempFile(Path.of(args[1]),"engine-", ".zip");
        try {
            try(ZipOutputStream z=new ZipOutputStream(Files.newOutputStream(path))) {
                z.putNextEntry(new ZipEntry("stub")); z.closeEntry();
            }
            String split=path.toString();
            if(!EngineCheck.inspect(split,new String[]{apk},null).startsWith("MATCH ")) throw new AssertionError("split");
            if(!EngineCheck.inspect(split,null,null).startsWith("MISSING ")) throw new AssertionError("absent");
            try(ZipOutputStream z=new ZipOutputStream(Files.newOutputStream(path))) {
                z.putNextEntry(new ZipEntry("lib/arm64-v8a/libgtav.so")); z.write(9); z.closeEntry();
            }
            if(!EngineCheck.inspect(split,new String[]{apk},null).startsWith("MISMATCH ")) throw new AssertionError("unexpected binary");
            System.out.println("PASS packaged engine compatibility, split APK, missing and wrong library");
        } finally {Files.deleteIfExists(path);}
    }
}
