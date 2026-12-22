package com.d4trainer.plus;
// Compile-only signatures of the host's existing resource adapter. Never package this file.
public final class Rpf7Tfit2Loader {
 public static native byte[] readFromContext(android.content.Context c);
 public static native byte[] readFromFile(java.io.File f);
 public static native byte[] readAesKeyFromContext(android.content.Context c);
 public static native boolean decryptAes256EcbInPlace(byte[] b,int offset,int size,byte[] key);
}
