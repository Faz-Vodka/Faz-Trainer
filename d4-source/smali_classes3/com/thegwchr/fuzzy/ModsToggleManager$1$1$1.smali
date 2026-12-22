.class Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$1;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"

# interfaces
.implements Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;)V
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModsToggleManager$1$1$1;->this$1:Lcom/thegwchr/fuzzy/ModsToggleManager$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLog(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsEngine;->get()Lcom/thegwchr/fuzzy/ModsEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
