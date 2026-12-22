.class Lcom/d4trainer/plus/D4TMenuRegistrar$6;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Lc/v;

.field final synthetic val$origSpnCb:Le/c;

.field final synthetic val$pair:[Ljava/lang/String;


# direct methods
.method constructor <init>(Le/c;Lc/v;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$origSpnCb:Le/c;

    iput-object p2, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$host:Lc/v;

    iput-object p3, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$pair:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Le/d;)V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$origSpnCb:Le/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$origSpnCb:Le/c;

    invoke-interface {v0, p1}, Le/c;->b(Le/d;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$pair:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-boolean p1, p1, Le/d;->r:Z

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/d4trainer/plus/D4TMenuRegistrar$6;->val$host:Lc/v;

    invoke-static {p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpoonerSettingsToNative(Lc/v;)V

    return-void
.end method
