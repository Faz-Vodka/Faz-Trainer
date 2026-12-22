.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->populateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$host:Lc/v;

.field final synthetic val$listBox:Landroid/widget/LinearLayout;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$nameInput:Landroid/widget/EditText;

.field final synthetic val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

.field final synthetic val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardProfile;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 873
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$ctx:Landroid/content/Context;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$theme:Lg/a;

    iput-object p7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput-object p8, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$listBox:Landroid/widget/LinearLayout;

    iput-object p9, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$nameInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 876
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 877
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$sfgetrenamingProfileId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$sfputrenamingProfileId(Ljava/lang/String;)V

    .line 878
    :cond_0
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 879
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->delete(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 880
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$host:Lc/v;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleted profile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/v;->w(Ljava/lang/String;)V

    .line 881
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$host:Lc/v;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$theme:Lg/a;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$store:Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$listBox:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$nameInput:Landroid/widget/EditText;

    iget-object v8, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$smpopulateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 883
    :cond_1
    return-void
.end method
