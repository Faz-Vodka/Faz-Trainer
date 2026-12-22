.class public final synthetic Ld/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/d4trainer/overlay/ThemeTransferActivity;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;Landroid/net/Uri;I)V
    .locals 0

    iput p4, p0, Ld/j;->a:I

    iput-object p1, p0, Ld/j;->b:Lcom/d4trainer/overlay/ThemeTransferActivity;

    iput-object p2, p0, Ld/j;->c:Landroid/content/Context;

    iput-object p3, p0, Ld/j;->d:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Ld/j;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Ld/j;->d:Landroid/net/Uri;

    iget-object v1, p0, Ld/j;->b:Lcom/d4trainer/overlay/ThemeTransferActivity;

    iget-object p0, p0, Ld/j;->c:Landroid/content/Context;

    invoke-static {v1, p0, v0}, Lcom/d4trainer/overlay/ThemeTransferActivity;->c(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;Landroid/net/Uri;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Ld/j;->d:Landroid/net/Uri;

    iget-object v1, p0, Ld/j;->b:Lcom/d4trainer/overlay/ThemeTransferActivity;

    iget-object p0, p0, Ld/j;->c:Landroid/content/Context;

    invoke-static {v1, p0, v0}, Lcom/d4trainer/overlay/ThemeTransferActivity;->b(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;Landroid/net/Uri;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
