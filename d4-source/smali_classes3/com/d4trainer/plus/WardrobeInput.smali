.class public final Lcom/d4trainer/plus/WardrobeInput;
.super Ljava/lang/Object;

.method public static openWardrobeNumber(Lc/v;Le/d;)Z
    .locals 7

    iget-object v0, p1, Le/d;->z:Le/c;
    instance-of v0, v0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;
    if-nez v0, :ward
    return v0

    :ward
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;
    iget-object v1, p0, Lc/v;->c:Lf/a;
    invoke-virtual {v1}, Lf/a;->g()Lg/a;
    move-result-object v1
    iget-object v2, p1, Le/d;->b:Ljava/lang/String;
    iget-object v3, p1, Le/d;->q:Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->size()I
    move-result v3
    add-int/lit8 v3, v3, -0x1
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "0 \u2013 "
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    iget v4, p1, Le/d;->t:I
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v4
    new-instance v6, Lc/u;
    const/4 v5, 0x4
    invoke-direct {v6, p0, p1, v5}, Lc/u;-><init>(Lc/v;Ljava/lang/Object;I)V
    const/4 v5, 0x1
    invoke-static/range {v0 .. v6}, La/i;->i(Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLc/u;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {p0, v0, v5}, Lc/v;->v(Landroid/widget/LinearLayout;Z)V
    return v5
.end method

.method public static applyWardrobeNumber(Lc/v;Le/d;Ljava/lang/String;)V
    .locals 2

    iget-object v1, p1, Le/d;->q:Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->size()I
    move-result v1
    invoke-static {p2, v1}, Lcom/d4trainer/plus/WardrobeNumber;->parse(Ljava/lang/String;I)I
    move-result v0
    if-ltz v0, :invalid
    iget v1, p1, Le/d;->t:I
    if-eq v0, v1, :done
    const/4 v1, 0x1
    invoke-virtual {p1, v0, v1}, Le/d;->d(IZ)V
    iget-object v0, p0, Lc/v;->c:Lf/a;
    iget-object v1, p1, Le/d;->a:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lf/a;->l(Ljava/lang/String;)V
    iget-object v0, p0, Lc/v;->o:Lc/o;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :done
    return-void

    :invalid
    const-string v0, "Invalid number"
    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V
    return-void
.end method

