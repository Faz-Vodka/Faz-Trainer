.class public final synthetic Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ILjava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iput p2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$1:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iget v1, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$1:I

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;->f$2:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->lambda$manage$7(Landroid/app/Activity;ILjava/io/File;)V

    return-void
.end method
