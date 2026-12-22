.class Lcom/d4trainer/plus/LauncherUiTheme$12;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->refreshDataVersionBadge(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$badge:Landroid/widget/TextView;

.field final synthetic val$col:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$badge:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$text:Ljava/lang/String;

    iput p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$col:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$badge:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$badge:Landroid/widget/TextView;

    iget v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$12;->val$col:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
