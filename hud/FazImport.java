// SPDX-License-Identifier: GPL-3.0-only. FazTrainer 2026-12-23: copies the user's own Lossless.dll into app storage.
package com.d4trainer.overlay;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

public class FazImport extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null) return;
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        startActivityForResult(i, 1);
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        if (result == RESULT_OK && data != null && data.getData() != null) {
            File tmp = new File(getFilesDir(), "Lossless.dll.tmp");
            String msg = "Gagal menyalin";
            try (InputStream in = getContentResolver().openInputStream(data.getData())) {
                boolean pe = false;
                try (OutputStream out = new FileOutputStream(tmp)) {
                    byte[] b = new byte[65536];
                    int n, total = 0;
                    while ((n = in.read(b)) > 0) {
                        if (total == 0) pe = n > 1 && b[0] == 'M' && b[1] == 'Z';
                        out.write(b, 0, n);
                        total += n;
                    }
                }
                if (!pe) msg = "Itu bukan file DLL";
                else if (tmp.renameTo(new File(getFilesDir(), "Lossless.dll")))
                    msg = "Lossless.dll tersimpan. Tutup total game, lalu buka lagi.";
            } catch (Exception e) {
                msg = "Gagal: " + e.getMessage();
            }
            tmp.delete();
            Toast.makeText(this, msg, Toast.LENGTH_LONG).show();
        }
        finish();
    }
}
