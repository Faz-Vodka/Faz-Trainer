.class Lcom/d4trainer/plus/AnimAddOnPanel$7;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clipEt:Landroid/widget/EditText;

.field final synthetic val$dictEt:Landroid/widget/EditText;

.field final synthetic val$host:Lc/v;

.field final synthetic val$titleEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$titleEt:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$dictEt:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$clipEt:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$titleEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$titleEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smsanitizeField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$dictEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$dictEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    invoke-static {v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smsanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$clipEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$clipEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smsanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v1, v0}, Lcom/d4trainer/plus/AnimAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_4
    iget-object v2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    iget-object v2, v2, Lc/v;->c:Lf/a;

    invoke-static {v2}, Lcom/d4trainer/plus/AnimAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v2

    filled-new-array {p1, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/AnimAddOnPanel;->save(Lf/a;Ljava/util/List;)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$smclearDraftInputs()V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-object v1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$clipEt:Landroid/widget/EditText;

    invoke-static {v0, v1}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    iget-object v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    const-string v1, "Added: "

    const-string v2, "Ditambahkan: "

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$7;->val$host:Lc/v;

    const-string v0, "Enter Anim Dict and Clip Name"

    const-string v1, "Isi Anim Dict dan Nama Clip"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method
