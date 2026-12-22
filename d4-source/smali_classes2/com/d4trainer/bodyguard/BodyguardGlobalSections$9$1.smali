.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->build(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

.field final synthetic val$nameInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 698
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;->val$nameInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 701
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;->this$0:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9$1;->val$nameInput:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->focusInput(Lc/v;Landroid/widget/EditText;)V

    .line 702
    return-void
.end method
