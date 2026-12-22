.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildInlineSearchBar(Lc/v;Landroid/content/Context;Lg/a;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clearBtn:Landroid/widget/TextView;

.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;->val$clearBtn:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfgetsSuppressWatcher()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;->val$clearBtn:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x8

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smcancelPendingFilter()V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5$1;-><init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfputsPendingFilter(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfgetsHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$sfgetsPendingFilter()Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
