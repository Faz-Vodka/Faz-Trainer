.class Lcom/thegwchr/fuzzy/SaveManager$4;
.super Ljava/lang/Object;
.source "SaveManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManager;->attachMenuEntry(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$orig:Ljava/lang/Runnable;

.field final synthetic val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManager$4;->val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManager$4;->val$orig:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$4;->val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$4;->val$orig:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$4;->val$orig:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
