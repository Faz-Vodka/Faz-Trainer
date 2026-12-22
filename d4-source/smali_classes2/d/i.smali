.class public final synthetic Ld/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/d4trainer/overlay/ThemeTransferActivity;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Z

.field public final synthetic d:Lg/a;


# direct methods
.method public synthetic constructor <init>(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;ZLg/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld/i;->a:Lcom/d4trainer/overlay/ThemeTransferActivity;

    iput-object p2, p0, Ld/i;->b:Landroid/content/Context;

    iput-boolean p3, p0, Ld/i;->c:Z

    iput-object p4, p0, Ld/i;->d:Lg/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ld/i;->a:Lcom/d4trainer/overlay/ThemeTransferActivity;

    iget-object v1, p0, Ld/i;->b:Landroid/content/Context;

    iget-boolean v2, p0, Ld/i;->c:Z

    iget-object p0, p0, Ld/i;->d:Lg/a;

    invoke-static {v0, v1, v2, p0}, Lcom/d4trainer/overlay/ThemeTransferActivity;->d(Lcom/d4trainer/overlay/ThemeTransferActivity;Landroid/content/Context;ZLg/a;)V

    return-void
.end method
