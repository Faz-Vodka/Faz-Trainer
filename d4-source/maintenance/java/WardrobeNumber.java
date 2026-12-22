package com.d4trainer.plus;

public final class WardrobeNumber {
    private WardrobeNumber() {}
    // Numeric entry is absolute. Only the existing arrows may wrap.
    public static int parse(String text, int count) {
        if (text == null || count <= 0) return -1;
        try {
            int value = Integer.parseInt(text.trim());
            return value >= 0 && value < count ? value : -1;
        } catch (NumberFormatException invalid) {
            return -1;
        }
    }
}
