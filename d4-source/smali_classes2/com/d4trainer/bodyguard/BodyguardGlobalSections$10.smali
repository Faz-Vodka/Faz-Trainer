.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;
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

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;


# direct methods
.method constructor <init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfile;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 807
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 810
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$host:Lc/v;

    invoke-virtual {p1}, Lc/v;->o()V

    .line 811
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->-$$Nest$sfputrenamingProfileId(Ljava/lang/String;)V

    .line 812
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->clearAllInputFocus()V

    .line 813
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$profile:Lcom/d4trainer/bodyguard/BodyguardProfile;

    invoke-virtual {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->loadProfile(Lcom/d4trainer/bodyguard/BodyguardProfile;)La/c;

    move-result-object p1

    .line 814
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$host:Lc/v;

    iget-object p1, p1, La/c;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lc/v;->w(Ljava/lang/String;)V

    .line 815
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {p1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->onRequestFullRebuild()V

    .line 816
    return-void
.end method
