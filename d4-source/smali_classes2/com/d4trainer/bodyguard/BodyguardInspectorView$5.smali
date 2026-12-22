.class Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardInspectorView;->render(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardEntry;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$slotModelInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lc/v;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;->val$slotModelInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 198
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;->val$slotModelInput:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->focusInput(Lc/v;Landroid/widget/EditText;)V

    .line 199
    return-void
.end method
