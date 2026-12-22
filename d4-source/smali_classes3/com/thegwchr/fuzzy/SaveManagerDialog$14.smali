.class Lcom/thegwchr/fuzzy/SaveManagerDialog$14;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SaveManagerDialog;->buildSaveCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$info:Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$info:Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$info:Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;->val$onRefresh:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->-$$Nest$smconfirmDeleteSave(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V

    return-void
.end method
