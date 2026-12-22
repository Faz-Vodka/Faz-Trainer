.class Lcom/d4trainer/plus/TouchControlHud$6;
.super Ljava/lang/Object;
.source "TouchControlHud.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/TouchControlHud;->buildTopBar()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeedIdx(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$sfgetSPEED_PRESETS()[F

    move-result-object v1

    array-length v1, v1

    rem-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputspeedIdx(Lcom/d4trainer/plus/TouchControlHud;I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$sfgetSPEED_PRESETS()[F

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeedIdx(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v1

    aget v0, v0, v1

    invoke-static {p1, v0}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fputspeed(Lcom/d4trainer/plus/TouchControlHud;F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeedChip(Lcom/d4trainer/plus/TouchControlHud;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeedChip(Lcom/d4trainer/plus/TouchControlHud;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$sfgetSPEED_LABELS()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {v1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeedIdx(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v1

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result v0

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v1

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmy(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v2

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmz(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v3

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetlx(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v4

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetly(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v5

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$6;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetspeed(Lcom/d4trainer/plus/TouchControlHud;)F

    move-result v6

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    return-void
.end method
