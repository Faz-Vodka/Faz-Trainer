.class Lcom/thegwchr/fuzzy/ModMethods$1;
.super Ljava/lang/Object;
.source "ModMethods.java"

# interfaces
.implements Lcom/thegwchr/fuzzy/ModVault$Editor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/ModMethods;->editor(Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModVault$Editor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public extract(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$c:Landroid/content/Context;

    const/4 v1, 0x0

    iget-object v5, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/ModsRpf7;->extractRpfEntryToFile(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Missing nested RPF: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public patch(Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->fromFile(Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;

    move-result-object v0

    invoke-interface {v4, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$c:Landroid/content/Context;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchRpfEntries(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)I

    move-result p1

    return p1
.end method

.method public register(Ljava/io/File;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$c:Landroid/content/Context;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x1

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchUpdateRpfDlcList(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;ZLjava/io/File;Ljava/io/File;)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cannot register DLC in mods/update/update.rpf"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMethods$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-void
.end method
