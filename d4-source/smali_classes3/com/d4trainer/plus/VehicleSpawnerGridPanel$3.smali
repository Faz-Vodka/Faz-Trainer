.class Lcom/d4trainer/plus/VehicleSpawnerGridPanel$3;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildInlineSearchBar(Lc/v;Landroid/content/Context;Lg/a;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;


# direct methods
.method constructor <init>(Lc/v;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$3;->val$host:Lc/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$3;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->-$$Nest$smhideKeyboard(Lc/v;)V

    const/4 p1, 0x1

    return p1
.end method
