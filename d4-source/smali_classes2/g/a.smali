.class public final Lg/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:I

.field public C:I

.field public D:I

.field public E:I

.field public F:I

.field public G:I

.field public H:I

.field public a:Ljava/lang/String;

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Midnight Cyan"

    iput-object v0, p0, Lg/a;->a:Ljava/lang/String;

    const v0, -0xff1ede6

    iput v0, p0, Lg/a;->b:I

    const v3, -0xfebe4d8

    iput v3, p0, Lg/a;->c:I

    const v1, -0xa0703

    iput v1, p0, Lg/a;->d:I

    const/4 v2, 0x0

    iput v2, p0, Lg/a;->e:I

    const v3, -0x13eee9e0

    iput v3, p0, Lg/a;->f:I

    const v3, -0xd0904

    iput v3, p0, Lg/a;->g:I

    const v3, -0x14f1ede6

    iput v3, p0, Lg/a;->h:I

    const v3, -0xb0804

    iput v3, p0, Lg/a;->i:I

    const v3, -0x655946

    iput v3, p0, Lg/a;->j:I

    const v3, -0xde3d5c2

    iput v3, p0, Lg/a;->k:I

    iput v3, p0, Lg/a;->l:I

    const/4 v3, -0x1

    iput v3, p0, Lg/a;->m:I

    const v3, -0xa55701

    iput v3, p0, Lg/a;->n:I

    const v4, -0xc02974

    iput v4, p0, Lg/a;->o:I

    const v4, -0xd4cbbc

    iput v4, p0, Lg/a;->p:I

    const v4, 0x38ffffff

    iput v4, p0, Lg/a;->q:I

    iput v0, p0, Lg/a;->r:I

    iput v0, p0, Lg/a;->s:I

    const v0, -0x473d2c

    iput v0, p0, Lg/a;->t:I

    const v4, -0x14f1ede6

    iput v4, p0, Lg/a;->u:I

    iput v0, p0, Lg/a;->v:I

    const/16 v0, 0x10

    iput v0, p0, Lg/a;->w:I

    const/4 v0, 0x3

    iput v0, p0, Lg/a;->G:I

    const/16 v0, 0x5c

    iput v0, p0, Lg/a;->x:I

    const/16 v4, 0x64

    iput v4, p0, Lg/a;->y:I

    iput-boolean v2, p0, Lg/a;->z:Z

    const/16 v2, 0x34

    iput v2, p0, Lg/a;->A:I

    const/4 v2, 0x2

    iput v2, p0, Lg/a;->H:I

    const v4, -0x23f1ece3

    iput v4, p0, Lg/a;->B:I

    iput v1, p0, Lg/a;->C:I

    iput v3, p0, Lg/a;->D:I

    iput v0, p0, Lg/a;->E:I

    iput v2, p0, Lg/a;->F:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->applyObsidianDefaults(Lg/a;)V

    return-void
.end method

.method public static a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .locals 1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "#%08X"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lg/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V
    .locals 1

    const-string v0, "  \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_0

    const-string p1, ",\n"

    goto :goto_0

    :cond_0
    const-string p1, "\n"

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "  \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\": \""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_6

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5c

    if-eq v1, v2, :cond_4

    const/16 v3, 0x22

    if-ne v1, v3, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    const-string v1, "\\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    const/16 v2, 0xd

    if-ne v1, v2, :cond_3

    const-string v1, "\\r"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    const/16 v2, 0x20

    if-lt v1, v2, :cond_5

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static d()Ljava/util/List;
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->augmentThemePresets(Ljava/util/ArrayList;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static e(III)I
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static g()Lg/a;
    .locals 1

    new-instance v0, Lg/a;

    invoke-direct {v0}, Lg/a;-><init>()V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->applyObsidianDefaults(Lg/a;)V

    invoke-virtual {v0}, Lg/a;->m()V

    return-object v0
.end method

.method public static h(Ljava/lang/String;)Lg/a;
    .locals 11

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_c

    :cond_1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    move v4, v3

    :cond_2
    :goto_0
    const/4 v5, 0x0

    if-ge v4, v2, :cond_d

    invoke-static {p0, v4, v2}, Lg/a;->n(Ljava/lang/String;II)I

    move-result v4

    if-lt v4, v2, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x22

    if-eq v6, v7, :cond_5

    :cond_4
    :goto_1
    move-object v1, v0

    goto/16 :goto_4

    :cond_5
    new-array v6, v3, [I

    invoke-static {p0, v4, v2, v6}, Lg/a;->l(Ljava/lang/String;II[I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6

    goto :goto_1

    :cond_6
    aget v8, v6, v5

    invoke-static {p0, v8, v2}, Lg/a;->n(Ljava/lang/String;II)I

    move-result v8

    if-ge v8, v2, :cond_4

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x3a

    if-eq v9, v10, :cond_7

    goto :goto_1

    :cond_7
    add-int/lit8 v8, v8, 0x1

    invoke-static {p0, v8, v2}, Lg/a;->n(Ljava/lang/String;II)I

    move-result v8

    if-lt v8, v2, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x2c

    if-ne v9, v7, :cond_a

    invoke-static {p0, v8, v2, v6}, Lg/a;->l(Ljava/lang/String;II[I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_9

    goto :goto_1

    :cond_9
    aget v6, v6, v5

    goto :goto_3

    :cond_a
    move v6, v8

    :goto_2
    if-ge v6, v2, :cond_b

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-eq v7, v10, :cond_b

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v7

    if-nez v7, :cond_b

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_b
    invoke-virtual {p0, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_c

    goto :goto_1

    :cond_c
    :goto_3
    invoke-interface {v1, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0, v6, v2}, Lg/a;->n(Ljava/lang/String;II)I

    move-result v4

    if-ge v4, v2, :cond_2

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v10, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_d
    :goto_4
    if-eqz v1, :cond_1a

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    goto/16 :goto_c

    :cond_e
    const-string p0, "schemaVersion"

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v2, -0x1

    invoke-static {v2, p0}, Lg/a;->k(ILjava/lang/String;)I

    move-result p0

    if-eq p0, v3, :cond_f

    goto/16 :goto_c

    :cond_f
    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object p0

    const-string v0, "presetName"

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5

    :cond_10
    const-string v0, "Imported"

    :goto_5
    iput-object v0, p0, Lg/a;->a:Ljava/lang/String;

    const-string v0, "headerStartColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->b:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->b:I

    const-string v0, "headerEndColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->c:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->c:I

    const-string v0, "headerTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->d:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->d:I

    const-string v0, "headerOutlineColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->e:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->e:I

    const-string v0, "submenuBarBgColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->f:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->f:I

    const-string v0, "submenuBarTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->g:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->g:I

    const-string v0, "panelBgColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->h:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->h:I

    const-string v0, "optionTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->i:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->i:I

    const-string v0, "disabledTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->j:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->j:I

    const-string v0, "selectedStartColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->k:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->k:I

    const-string v0, "selectedEndColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->l:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->l:I

    const-string v0, "selectedTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->m:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->m:I

    const-string v0, "accentColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->n:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->n:I

    const-string v0, "toggleOnColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->o:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->o:I

    const-string v0, "toggleOffColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->p:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->p:I

    const-string v0, "dividerColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->q:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->q:I

    const-string v0, "footerStartColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->r:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->r:I

    const-string v0, "footerEndColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->s:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->s:I

    const-string v0, "footerTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->t:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->t:I

    const-string v0, "descriptionBgColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->u:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->u:I

    const-string v0, "descriptionTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->v:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->v:I

    const-string v0, "cornerRadiusDp"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->w:I

    invoke-static {v2, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->w:I

    const-string v0, "buttonStyle"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x3

    if-nez v0, :cond_11

    goto :goto_7

    :cond_11
    invoke-static {v2}, Le/k;->b(I)[I

    move-result-object v4

    array-length v6, v4

    move v7, v5

    :goto_6
    if-ge v7, v6, :cond_13

    aget v8, v4, v7

    invoke-static {v8}, Lc/s;->b(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_12

    move v2, v8

    goto :goto_7

    :cond_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_13
    :goto_7
    iput v2, p0, Lg/a;->G:I

    const-string v0, "backgroundOpacityPct"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->x:I

    invoke-static {v2, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->x:I

    const-string v0, "uiScalePct"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->y:I

    invoke-static {v2, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->y:I

    const-string v0, "gradientsEnabled"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-boolean v2, p0, Lg/a;->z:Z

    if-nez v0, :cond_14

    goto :goto_8

    :cond_14
    const-string v4, "true"

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_9

    :cond_15
    const-string v3, "false"

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    move v3, v5

    goto :goto_9

    :cond_16
    :goto_8
    move v3, v2

    :goto_9
    iput-boolean v3, p0, Lg/a;->z:Z

    const-string v0, "toggleSizeDp"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->A:I

    invoke-static {v2, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->A:I

    const-string v0, "toggleShape"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x2

    if-nez v0, :cond_17

    goto :goto_b

    :cond_17
    const/4 v3, 0x4

    invoke-static {v3}, Le/k;->b(I)[I

    move-result-object v3

    array-length v4, v3

    :goto_a
    if-ge v5, v4, :cond_19

    aget v6, v3, v5

    invoke-static {v6}, Lc/s;->c(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_18

    move v2, v6

    goto :goto_b

    :cond_18
    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_19
    :goto_b
    iput v2, p0, Lg/a;->H:I

    const-string v0, "toggleBgColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->B:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->B:I

    const-string v0, "toggleTextColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->C:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->C:I

    const-string v0, "toggleBorderColor"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->D:I

    invoke-static {v2, v0}, Lg/a;->j(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->D:I

    const-string v0, "toggleOpacityPct"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v2, p0, Lg/a;->E:I

    invoke-static {v2, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->E:I

    const-string v0, "toggleBorderWidthDp"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v1, p0, Lg/a;->F:I

    invoke-static {v1, v0}, Lg/a;->k(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lg/a;->F:I

    invoke-virtual {p0}, Lg/a;->m()V

    return-object p0

    :cond_1a
    :goto_c
    return-object v0
.end method

.method public static j(ILjava/lang/String;)I
    .locals 0

    invoke-static {p1}, La/i;->B(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :cond_0
    return p0
.end method

.method public static k(ILjava/lang/String;)I
    .locals 0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return p0
.end method

.method public static l(Ljava/lang/String;II[I)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, 0x1

    :goto_0
    if-ge p1, p2, :cond_8

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-ne v2, v3, :cond_0

    const/4 p0, 0x0

    aput v1, p3, p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v4, 0x5c

    if-ne v2, v4, :cond_7

    if-lt v1, p2, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v3, :cond_6

    if-eq v1, v4, :cond_6

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x6e

    if-ne v1, v2, :cond_3

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const/16 v2, 0x72

    if-ne v1, v2, :cond_4

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const/16 v2, 0x74

    if-ne v1, v2, :cond_5

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_7
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move p1, v1

    goto :goto_0

    :cond_8
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static n(Ljava/lang/String;II)I
    .locals 1

    :goto_0
    if-ge p1, p2, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return p1
.end method


# virtual methods
.method public final f()Lg/a;
    .locals 2

    new-instance v0, Lg/a;

    invoke-direct {v0}, Lg/a;-><init>()V

    iget-object v1, p0, Lg/a;->a:Ljava/lang/String;

    iput-object v1, v0, Lg/a;->a:Ljava/lang/String;

    iget v1, p0, Lg/a;->b:I

    iput v1, v0, Lg/a;->b:I

    iget v1, p0, Lg/a;->c:I

    iput v1, v0, Lg/a;->c:I

    iget v1, p0, Lg/a;->d:I

    iput v1, v0, Lg/a;->d:I

    iget v1, p0, Lg/a;->e:I

    iput v1, v0, Lg/a;->e:I

    iget v1, p0, Lg/a;->f:I

    iput v1, v0, Lg/a;->f:I

    iget v1, p0, Lg/a;->g:I

    iput v1, v0, Lg/a;->g:I

    iget v1, p0, Lg/a;->h:I

    iput v1, v0, Lg/a;->h:I

    iget v1, p0, Lg/a;->i:I

    iput v1, v0, Lg/a;->i:I

    iget v1, p0, Lg/a;->j:I

    iput v1, v0, Lg/a;->j:I

    iget v1, p0, Lg/a;->k:I

    iput v1, v0, Lg/a;->k:I

    iget v1, p0, Lg/a;->l:I

    iput v1, v0, Lg/a;->l:I

    iget v1, p0, Lg/a;->m:I

    iput v1, v0, Lg/a;->m:I

    iget v1, p0, Lg/a;->n:I

    iput v1, v0, Lg/a;->n:I

    iget v1, p0, Lg/a;->o:I

    iput v1, v0, Lg/a;->o:I

    iget v1, p0, Lg/a;->p:I

    iput v1, v0, Lg/a;->p:I

    iget v1, p0, Lg/a;->q:I

    iput v1, v0, Lg/a;->q:I

    iget v1, p0, Lg/a;->r:I

    iput v1, v0, Lg/a;->r:I

    iget v1, p0, Lg/a;->s:I

    iput v1, v0, Lg/a;->s:I

    iget v1, p0, Lg/a;->t:I

    iput v1, v0, Lg/a;->t:I

    iget v1, p0, Lg/a;->u:I

    iput v1, v0, Lg/a;->u:I

    iget v1, p0, Lg/a;->v:I

    iput v1, v0, Lg/a;->v:I

    iget v1, p0, Lg/a;->w:I

    iput v1, v0, Lg/a;->w:I

    iget v1, p0, Lg/a;->G:I

    iput v1, v0, Lg/a;->G:I

    iget v1, p0, Lg/a;->x:I

    iput v1, v0, Lg/a;->x:I

    iget v1, p0, Lg/a;->y:I

    iput v1, v0, Lg/a;->y:I

    iget-boolean v1, p0, Lg/a;->z:Z

    iput-boolean v1, v0, Lg/a;->z:Z

    iget v1, p0, Lg/a;->A:I

    iput v1, v0, Lg/a;->A:I

    iget v1, p0, Lg/a;->H:I

    iput v1, v0, Lg/a;->H:I

    iget v1, p0, Lg/a;->B:I

    iput v1, v0, Lg/a;->B:I

    iget v1, p0, Lg/a;->C:I

    iput v1, v0, Lg/a;->C:I

    iget v1, p0, Lg/a;->D:I

    iput v1, v0, Lg/a;->D:I

    iget v1, p0, Lg/a;->E:I

    iput v1, v0, Lg/a;->E:I

    iget p0, p0, Lg/a;->F:I

    iput p0, v0, Lg/a;->F:I

    return-object v0
.end method

.method public final i()Z
    .locals 4

    iget p0, p0, Lg/a;->h:I

    invoke-static {p0}, La/i;->n(I)I

    move-result p0

    invoke-static {p0}, La/i;->I(I)D

    move-result-wide v0

    const-wide v2, 0x3fdccccccccccccdL    # 0.45

    cmpl-double p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final m()V
    .locals 6

    iget-object v0, p0, Lg/a;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "Custom"

    iput-object v0, p0, Lg/a;->a:Ljava/lang/String;

    :cond_1
    iget v0, p0, Lg/a;->d:I

    const/high16 v1, -0x1000000

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->d:I

    iget v0, p0, Lg/a;->g:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->g:I

    iget v0, p0, Lg/a;->i:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->i:I

    iget v0, p0, Lg/a;->m:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->m:I

    iget v0, p0, Lg/a;->t:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->t:I

    iget v0, p0, Lg/a;->v:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->v:I

    iget v0, p0, Lg/a;->C:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->C:I

    iget v0, p0, Lg/a;->j:I

    or-int/2addr v0, v1

    iput v0, p0, Lg/a;->j:I

    iget v0, p0, Lg/a;->x:I

    const/16 v1, 0x37

    const/16 v2, 0x64

    invoke-static {v0, v1, v2}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->x:I

    int-to-float v0, v0

    const v1, 0x40233333    # 2.55f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v3, 0x8c

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v3, p0, Lg/a;->h:I

    invoke-static {v3, v0}, La/i;->N(II)I

    move-result v3

    iput v3, p0, Lg/a;->h:I

    iget v3, p0, Lg/a;->u:I

    add-int/lit8 v0, v0, 0xc

    const/16 v4, 0xff

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, La/i;->N(II)I

    move-result v0

    iput v0, p0, Lg/a;->u:I

    iget v0, p0, Lg/a;->w:I

    const/4 v3, 0x0

    const/16 v4, 0x18

    invoke-static {v0, v3, v4}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->w:I

    iget v0, p0, Lg/a;->y:I

    const/16 v4, 0x46

    const/16 v5, 0x96

    invoke-static {v0, v4, v5}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->y:I

    iget v0, p0, Lg/a;->A:I

    const/16 v4, 0x28

    const/16 v5, 0x48

    invoke-static {v0, v4, v5}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->A:I

    iget v0, p0, Lg/a;->E:I

    invoke-static {v0, v4, v2}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->E:I

    iget v0, p0, Lg/a;->F:I

    const/4 v2, 0x4

    invoke-static {v0, v3, v2}, Lg/a;->e(III)I

    move-result v0

    iput v0, p0, Lg/a;->F:I

    iget v0, p0, Lg/a;->B:I

    iget v2, p0, Lg/a;->E:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, La/i;->N(II)I

    move-result v0

    iput v0, p0, Lg/a;->B:I

    iget v0, p0, Lg/a;->G:I

    if-nez v0, :cond_2

    const/4 v0, 0x3

    iput v0, p0, Lg/a;->G:I

    :cond_2
    iget v0, p0, Lg/a;->H:I

    if-nez v0, :cond_3

    const/4 v0, 0x2

    iput v0, p0, Lg/a;->H:I

    :cond_3
    return-void
.end method

.method public final o()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lg/a;->m()V

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "{\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "schemaVersion"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "presetName"

    iget-object v3, p0, Lg/a;->a:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lg/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "headerStartColor"

    iget v3, p0, Lg/a;->b:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "headerEndColor"

    iget v3, p0, Lg/a;->c:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "headerTextColor"

    iget v3, p0, Lg/a;->d:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "headerOutlineColor"

    iget v3, p0, Lg/a;->e:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "submenuBarBgColor"

    iget v3, p0, Lg/a;->f:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "submenuBarTextColor"

    iget v3, p0, Lg/a;->g:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "panelBgColor"

    iget v3, p0, Lg/a;->h:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "optionTextColor"

    iget v3, p0, Lg/a;->i:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "disabledTextColor"

    iget v3, p0, Lg/a;->j:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "selectedStartColor"

    iget v3, p0, Lg/a;->k:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "selectedEndColor"

    iget v3, p0, Lg/a;->l:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "selectedTextColor"

    iget v3, p0, Lg/a;->m:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "accentColor"

    iget v3, p0, Lg/a;->n:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "toggleOnColor"

    iget v3, p0, Lg/a;->o:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "toggleOffColor"

    iget v3, p0, Lg/a;->p:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "dividerColor"

    iget v3, p0, Lg/a;->q:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "footerStartColor"

    iget v3, p0, Lg/a;->r:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "footerEndColor"

    iget v3, p0, Lg/a;->s:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "footerTextColor"

    iget v3, p0, Lg/a;->t:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "descriptionBgColor"

    iget v3, p0, Lg/a;->u:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "descriptionTextColor"

    iget v3, p0, Lg/a;->v:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "cornerRadiusDp"

    iget v3, p0, Lg/a;->w:I

    invoke-static {v0, v1, v3, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    iget v1, p0, Lg/a;->G:I

    invoke-static {v1}, Lc/s;->b(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "buttonStyle"

    invoke-static {v0, v3, v1}, Lg/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "backgroundOpacityPct"

    iget v3, p0, Lg/a;->x:I

    invoke-static {v0, v1, v3, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "uiScalePct"

    iget v3, p0, Lg/a;->y:I

    invoke-static {v0, v1, v3, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    iget-boolean v1, p0, Lg/a;->z:Z

    const-string v3, "  \""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "gradientsEnabled"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "toggleSizeDp"

    iget v3, p0, Lg/a;->A:I

    invoke-static {v0, v1, v3, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    iget v1, p0, Lg/a;->H:I

    invoke-static {v1}, Lc/s;->c(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "toggleShape"

    invoke-static {v0, v3, v1}, Lg/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "toggleBgColor"

    iget v3, p0, Lg/a;->B:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "toggleTextColor"

    iget v3, p0, Lg/a;->C:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "toggleBorderColor"

    iget v3, p0, Lg/a;->D:I

    invoke-static {v0, v1, v3}, Lg/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string v1, "toggleOpacityPct"

    iget v3, p0, Lg/a;->E:I

    invoke-static {v0, v1, v3, v2}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    iget p0, p0, Lg/a;->F:I

    const/4 v1, 0x0

    const-string v2, "toggleBorderWidthDp"

    invoke-static {v0, v2, p0, v1}, Lg/a;->b(Ljava/lang/StringBuilder;Ljava/lang/String;IZ)V

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
