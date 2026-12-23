#!/usr/bin/env bash
# FazTrainer branding (GPL-3.0-only modification, 2026-12-22). Run by build.sh after apktool decode.
set -euo pipefail
cd "$(dirname "$0")"
# Visible title. Folder names such as "D4Trainer/Mods" and copyright lines are left alone.
find work/app -name '*.smali' -exec sed -i -E '/const-string/{/contributors|Copyright/!s/D4 (TRAINER|Trainer)/F/g}' {} +
# Badge: D4 -> "f" (logo). Title text stays "F" (VodFa).
find work/app -name 'TrainerUiStyle*.smali' -exec sed -i -E 's/(const-string(\/jumbo)? [vp][0-9]+, )"D"/\1"f"/; s/(const-string(\/jumbo)? [vp][0-9]+, )"4"/\1""/' {} +
echo "Branding: $(grep -rl '"F"' work/app --include='*.smali' | wc -l) file diganti"
# Route monogram drawing through the neon renderer.
find work/app -name 'TrainerUiStyle*.smali' -exec sed -i -E 's#invoke-virtual(/range)? (\{[^}]*\}), Landroid/graphics/Canvas;->drawText\(Ljava/lang/String;FFLandroid/graphics/Paint;\)V#invoke-static\1 \2, Lcom/d4trainer/overlay/FazNeon;->draw(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V#' {} +
grep -rq 'FazNeon;->draw' work/app --include='TrainerUiStyle*.smali' && echo "Logo neon tersambung"
# Floating button: draw only the yellow V.
find work/app -name 'TrainerUiStyle.smali' -exec sed -i '/^\.method public static drawModernFloatingOrb(/,/^\.end method/ s#^\(    \.locals [0-9]*\)\(\r\?\)$#\1\n\n    invoke-static/range {p0 .. p1}, Lcom/d4trainer/overlay/FazNeon;->orb(Landroid/view/View;Landroid/graphics/Canvas;)V\n\n    return-void#' {} +
grep -rq 'FazNeon;->orb' work/app && echo "Logo V tersambung" || { echo "Logo V gagal disambung"; exit 1; }
