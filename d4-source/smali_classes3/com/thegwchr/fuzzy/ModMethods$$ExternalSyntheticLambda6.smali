.class public final synthetic Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/thegwchr/fuzzy/GtaFrontend$Row;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ILcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    iput p2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$1:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$2:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    iget v1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$1:I

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;->f$2:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->lambda$methodRow$0(Landroid/app/Activity;ILcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/DialogInterface;I)V

    return-void
.end method
