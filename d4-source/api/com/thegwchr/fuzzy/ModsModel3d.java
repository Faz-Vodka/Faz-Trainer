package com.thegwchr.fuzzy;

final class ModsModel3d {
    static final class TextureImage {
        final String name;
        final int width;
        final int height;
        final byte[] rgba;

        TextureImage(String name, int width, int height, byte[] rgba) {
            this.name = name;
            this.width = width;
            this.height = height;
            this.rgba = rgba;
        }
    }
}
