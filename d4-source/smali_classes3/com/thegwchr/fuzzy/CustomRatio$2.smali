.class Lcom/thegwchr/fuzzy/CustomRatio$2;
.super Ljava/lang/Object;
.source "CustomRatio.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/CustomRatio;->installAfterNativeCreate(Landroid/app/NativeActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/NativeActivity;


# direct methods
.method constructor <init>(Landroid/app/NativeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/CustomRatio$2;->val$activity:Landroid/app/NativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatio$2;->val$activity:Landroid/app/NativeActivity;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/app/NativeActivity;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatio$2;->val$activity:Landroid/app/NativeActivity;

    invoke-virtual {v0, p1}, Landroid/app/NativeActivity;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatio$2;->val$activity:Landroid/app/NativeActivity;

    invoke-virtual {v0, p1}, Landroid/app/NativeActivity;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public surfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/CustomRatio$2;->val$activity:Landroid/app/NativeActivity;

    invoke-virtual {v0, p1}, Landroid/app/NativeActivity;->surfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V

    return-void
.end method
