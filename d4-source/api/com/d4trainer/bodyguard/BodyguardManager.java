package com.d4trainer.bodyguard;

public class BodyguardManager {
    public static synchronized BodyguardManager peekInstance() {
        return null;
    }

    public int getAliveCount() {
        return 0;
    }

    public int getPendingCount() {
        return 0;
    }
}
