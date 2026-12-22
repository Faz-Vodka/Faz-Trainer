.class Lcom/thegwchr/fuzzy/SaveManager$7;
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
.field final synthetic val$benchmarkRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$descriptionView:Landroid/widget/TextView;

.field final synthetic val$modsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$settingsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$settingsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$benchmarkRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$modsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$descriptionView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$settingsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$settingsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$benchmarkRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$benchmarkRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$modsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$modsRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$saveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$descriptionView:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManager$7;->val$descriptionView:Landroid/widget/TextView;

    const-string v1, "Manage save data locations, view live progress, choose which save loads, or start a new game."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
