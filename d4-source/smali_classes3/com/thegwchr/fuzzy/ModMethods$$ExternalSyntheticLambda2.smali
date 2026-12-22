.class public final synthetic Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/thegwchr/fuzzy/ModVault$Pack;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$1:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iput p3, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$1:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget v2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->lambda$detail$8(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;ILandroid/content/DialogInterface;I)V

    return-void
.end method
