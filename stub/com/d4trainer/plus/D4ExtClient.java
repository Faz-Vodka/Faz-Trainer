package com.d4trainer.plus;
public final class D4ExtClient {
    public interface ReplyCallback { void onReply(String res); }
    public static void execAsync(String cmd, boolean waitReply, ReplyCallback cb) {}
    public static boolean isOnlineSession() { return false; }
}
