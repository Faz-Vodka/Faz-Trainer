.class public final Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;
.super Ljava/lang/Object;
.source "TrainerDesignTokens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TrainerDesignTokens;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ThemeSpec"
.end annotation


# instance fields
.field public final accentPrimary:I

.field public final accentSecondary:I

.field public final border:I

.field public final cardSurface:I

.field public final name:Ljava/lang/String;

.field public final orbBg:I

.field public final orbBorder:I

.field public final orbText:I

.field public final panelBg:I

.field public final textMuted:I

.field public final textPrimary:I

.field public final toggleOff:I

.field public final toggleOn:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIIIIIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->name:Ljava/lang/String;

    iput p2, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    iput p3, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->cardSurface:I

    iput p4, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    iput p5, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentSecondary:I

    iput p6, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    iput p7, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    iput p8, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->border:I

    iput p9, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOn:I

    iput p10, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOff:I

    iput p11, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->orbBg:I

    iput p12, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->orbText:I

    iput p13, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->orbBorder:I

    return-void
.end method
