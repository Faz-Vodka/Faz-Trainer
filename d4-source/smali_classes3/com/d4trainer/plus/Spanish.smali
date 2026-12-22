.class final Lcom/d4trainer/plus/Spanish;
.super Ljava/lang/Object;
.source "Spanish.java"


# static fields
.field static final MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0xc00

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section0()V

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Position"

    const-string v2, "Posici\u00f3n personalizada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drag to position. Tap Save to apply."

    const-string v2, "Arrastra y pulsa Guardar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drag the indicator anywhere on the screen."

    const-string v2, "Arrastra el indicador a la posici\u00f3n deseada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE CURRENT SCENE"

    const-string v2, "GUARDAR ESCENA ACTUAL"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED SCENES"

    const-string v2, "ESCENAS GUARDADAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a scene to load it."

    const-string v2, "Toca una escena para cargarla."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save a scene to get started."

    const-string v2, "Guarda una escena para empezar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scene name"

    const-string v2, "Nombre de la escena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save scene"

    const-string v2, "Guardar escena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete scene?"

    const-string v2, "\u00bfEliminar escena?"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Spooner objects to save"

    const-string v2, "No hay objetos para guardar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loading scene"

    const-string v2, "Cargando escena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scene loaded"

    const-string v2, "Escena cargada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Could not load scene"

    const-string v2, "No se pudo cargar la escena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Could not save scene"

    const-string v2, "No se pudo guardar la escena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Objects"

    const-string v2, "Objetos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Legacy Spooner files"

    const-string v2, "Archivos anteriores de Spooner"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Limit reached"

    const-string v2, "L\u00edmite alcanzado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter a name"

    const-string v2, "Escribe un nombre"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wait for the previous operation to finish."

    const-string v2, "Espera a que termine la operaci\u00f3n anterior."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Overlay unavailable"

    const-string v2, "Panel no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Position active"

    const-string v2, "Posici\u00f3n personalizada activa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section1()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section2()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section3()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section4()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section5()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section6()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section7()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section8()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section9()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section10()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section11()V

    invoke-static {}, Lcom/d4trainer/plus/Spanish;->section12()V

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TRIGGER SLOT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ATAJO "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Input"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Botones del atajo "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Function"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Funci\u00f3n del atajo "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Gamepad input combo that triggers Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " during gameplay."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Combinaci\u00f3n de botones que activa el atajo "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " durante el juego."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trainer function executed when Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " input is pressed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Funci\u00f3n que se ejecuta al pulsar el atajo "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_0
    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static section0()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Settings"

    const-string v2, "Ajustes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SETTINGS"

    const-string v2, "AJUSTES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Benchmark Runs"

    const-string v2, "Pruebas de rendimiento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mods"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MODS"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Story Mode"

    const-string v2, "Modo Historia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "STORY MODE"

    const-string v2, "MODO HISTORIA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play"

    const-string v2, "Jugar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PLAY"

    const-string v2, "JUGAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play Story"

    const-string v2, "Jugar historia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tools"

    const-string v2, "Herramientas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TOOLS"

    const-string v2, "HERRAMIENTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Language"

    const-string v2, "Idioma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LANGUAGE"

    const-string v2, "IDIOMA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "English"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Indonesian"

    const-string v2, "Indonesio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bahasa Indonesia"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GAME LOCATION"

    const-string v2, "UBICACI\u00d3N DEL JUEGO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Game Location"

    const-string v2, "Ubicaci\u00f3n del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DISPLAY"

    const-string v2, "PANTALLA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Display"

    const-string v2, "Pantalla"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RESOLUTION"

    const-string v2, "RESOLUCI\u00d3N"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Resolution"

    const-string v2, "Resoluci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CUSTOM RESOLUTION"

    const-string v2, "RESOLUCI\u00d3N PERSONALIZADA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Resolution"

    const-string v2, "Resoluci\u00f3n personalizada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CUSTOM RATIO"

    const-string v2, "PROPORCI\u00d3N PERSONALIZADA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Ratio"

    const-string v2, "Proporci\u00f3n personalizada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VSYNC"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TARGET FPS"

    const-string v2, "FPS OBJETIVO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAPHICS"

    const-string v2, "GR\u00c1FICOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "QUALITY"

    const-string v2, "CALIDAD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DEFAULT"

    const-string v2, "PREDETERMINADO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Default"

    const-string v2, "Predeterminado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NATIVE"

    const-string v2, "NATIVA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ON"

    const-string v2, "S\u00cd"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OFF"

    const-string v2, "NO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "On"

    const-string v2, "S\u00ed"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Off"

    const-string v2, "No"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOW"

    const-string v2, "BAJO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Low"

    const-string v2, "Bajo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NORMAL"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Normal"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HIGH"

    const-string v2, "ALTO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High"

    const-string v3, "Alto"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VERY HIGH"

    const-string v3, "MUY ALTO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ULTRA"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CUSTOM"

    const-string v3, "PERSONALIZADO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom"

    const-string v3, "Personalizado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SHADOWS"

    const-string v3, "SOMBRAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TEXTURES"

    const-string v3, "TEXTURAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SHADER QUALITY"

    const-string v3, "CALIDAD DE SOMBREADO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REFLECTIONS"

    const-string v3, "REFLEJOS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WATER"

    const-string v3, "AGUA"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PARTICLES"

    const-string v3, "PART\u00cdCULAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRASS"

    const-string v3, "HIERBA"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "POST FX"

    const-string v3, "POSPROCESADO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AMBIENT OCCLUSION"

    const-string v3, "OCLUSI\u00d3N AMBIENTAL"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TESSELLATION"

    const-string v3, "TESELACI\u00d3N"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DISTANCE SCALING"

    const-string v3, "DISTANCIA DE DIBUJADO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "POPULATION DENSITY"

    const-string v3, "DENSIDAD DE POBLACI\u00d3N"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "POPULATION VARIETY"

    const-string v3, "VARIEDAD DE POBLACI\u00d3N"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUDIO"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CONTROLS"

    const-string v3, "CONTROLES"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ADVANCED"

    const-string v3, "AVANZADO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DIAGNOSTICS"

    const-string v3, "DIAGN\u00d3STICO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VULKAN DRIVER"

    const-string v3, "CONTROLADOR VULKAN"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLEAR SHADER CACHE"

    const-string v3, "BORRAR CACH\u00c9 DE SHADERS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GAME DATA VERSION"

    const-string v3, "VERSI\u00d3N DE DATOS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Game data version"

    const-string v3, "Versi\u00f3n de datos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-detects GTA V data build (1.61.1 or 1.73.0). Override manually only if custom mods interfere with detection."

    const-string v3, "Detecta los datos de GTA V (1.61.1 o 1.73.0). C\u00e1mbialos solo si alg\u00fan mod impide la detecci\u00f3n."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model still loading, try Refresh again"

    const-string v3, "El modelo se est\u00e1 cargando. Pulsa Actualizar de nuevo."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RESET DEFAULTS"

    const-string v3, "RESTABLECER VALORES"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset to Default"

    const-string v3, "Restablecer valores"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set Width & Length"

    const-string v3, "Ajustar ancho y alto"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SET WIDTH & LENGTH"

    const-string v3, "AJUSTAR ANCHO Y ALTO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Width"

    const-string v3, "Ancho del men\u00fa"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Length"

    const-string v3, "Alto del men\u00fa"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset Width & Length"

    const-string v3, "Restablecer tama\u00f1o"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjust Trainer menu width and length using arrows or direct numeric input."

    const-string v3, "Ajusta el ancho y el alto del men\u00fa con las flechas o escribe un n\u00famero."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Use arrows (-/+5%) or tap value to type exact width (20% - 100%)."

    const-string v3, "Usa las flechas (\u00b15 %) o toca el valor para indicar el ancho (20\u2013100 %)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Use arrows (-/+5%) or tap value to type exact length (20% - 100%)."

    const-string v3, "Usa las flechas (\u00b15 %) o toca el valor para indicar el alto (20\u2013100 %)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restore automatic menu width and height for the current screen."

    const-string v3, "Restaura el tama\u00f1o autom\u00e1tico del men\u00fa para esta pantalla."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Width & length reset to default"

    const-string v3, "Tama\u00f1o predeterminado restaurado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "14dp minimalist rounded default (0dp for sharp classic corners; up to 24dp)."

    const-string v3, "Redondeo de 14 dp por defecto. Usa 0 dp para esquinas rectas o hasta 24 dp."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WIDTH"

    const-string v3, "ANCHO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HEIGHT"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lock aspect ratio"

    const-string v2, "Fijar proporci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "APPLY"

    const-string v2, "APLICAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Apply"

    const-string v2, "Aplicar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CANCEL"

    const-string v2, "CANCELAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cancel"

    const-string v2, "Cancelar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLOSE"

    const-string v2, "CERRAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Close"

    const-string v2, "Cerrar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RESET"

    const-string v2, "RESTABLECER"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset"

    const-string v2, "Restablecer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE"

    const-string v2, "GUARDAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save"

    const-string v2, "Guardar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DELETE"

    const-string v2, "ELIMINAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete"

    const-string v2, "Eliminar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "BACK"

    const-string v2, "ATR\u00c1S"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Back"

    const-string v2, "Atr\u00e1s"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SELECT"

    const-string v2, "ELEGIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select"

    const-string v2, "Elegir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REFRESH"

    const-string v2, "ACTUALIZAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refresh"

    const-string v2, "Actualizar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RUN"

    const-string v2, "IR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RUN\u2026"

    const-string v2, "INICIAR\u2026"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OK"

    const-string v2, "Aceptar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ADD"

    const-string v2, "A\u00d1ADIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Screen Aspect Ratio"

    const-string v2, "Relaci\u00f3n de aspecto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Choose a preset or enter a custom width:height ratio (e.g. 16:9)."

    const-string v2, "Elige un ajuste o escribe una proporci\u00f3n de ancho y alto (p. ej., 16:9)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto (Device Native)"

    const-string v2, "Auto (nativa)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom W : H"

    const-string v2, "Ancho : Alto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invalid ratio (use positive numbers like 16:9)"

    const-string v2, "Proporci\u00f3n no v\u00e1lida. Usa n\u00fameros positivos, como 16:9."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "INSTALL"

    const-string v2, "INSTALAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ADDED MODS"

    const-string v2, "MODS A\u00d1ADIDOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MORE"

    const-string v2, "M\u00c1S"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Game folder"

    const-string v2, "Carpeta del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE DATA"

    const-string v2, "PARTIDAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save Manager"

    const-string v2, "Gestor de partidas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE MANAGER"

    const-string v2, "GESTOR DE PARTIDAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage save locations, select save to load, or start new game"

    const-string v2, "Gestiona carpetas, elige una partida o inicia una nueva"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save Location"

    const-string v2, "Ubicaci\u00f3n de partidas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Change Folder"

    const-string v2, "Cambiar carpeta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Use Default"

    const-string v2, "Usar predeterminada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Start New Game"

    const-string v2, "Nueva partida"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restore Backup"

    const-string v2, "Restaurar copia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Load This Save"

    const-string v2, "Cargar partida"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ACTIVE / NEXT TO LOAD"

    const-string v2, "ACTIVA / PR\u00d3XIMA CARGA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTOSAVE"

    const-string v2, "AUTOGUARDADO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slot"

    const-string v2, "Ranura"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No save files found in this folder."

    const-string v2, "No hay partidas en esta carpeta."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Start a new game or switch to a folder containing SGTA5 save files."

    const-string v2, "Inicia una partida o elige una carpeta con archivos SGTA5."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Start New Game?"

    const-string v2, "\u00bfIniciar partida nueva?"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Active saves will be safely backed up before clearing slots so GTA V starts a fresh Prologue."

    const-string v2, "Se har\u00e1 una copia de las partidas activas antes de borrar las ranuras para volver al pr\u00f3logo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected save will load on next launch."

    const-string v2, "La partida se cargar\u00e1 al iniciar el juego."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Backed up saves and prepared New Game."

    const-string v2, "Copia completada. Nueva partida lista."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No backups available yet."

    const-string v2, "A\u00fan no hay copias disponibles."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restore this backup?"

    const-string v2, "\u00bfRestaurar esta copia?"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Backup restored successfully."

    const-string v2, "Copia restaurada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter Save Folder Path"

    const-string v2, "Ruta de la carpeta de partidas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Progress"

    const-string v2, "Progreso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Verified"

    const-string v2, "Verificado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Checksum Warning"

    const-string v2, "Aviso de integridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All"

    const-string v2, "Todo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu"

    const-string v2, "Men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "\u2605 Favs"

    const-string v2, "\u2605 Favoritos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Favs"

    const-string v2, "Favs."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Favourites"

    const-string v2, "Favoritos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Active"

    const-string v2, "Activos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Active Cheats"

    const-string v2, "Trucos activos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Recent"

    const-string v2, "Reciente"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Recents"

    const-string v2, "Recientes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disable All Active Cheats"

    const-string v2, "Desactivar todos los trucos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turn off every currently active cheat toggle at once."

    const-string v2, "Desactiva todos los trucos activos a la vez."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No active cheats right now"

    const-string v2, "No hay trucos activos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All active cheats disabled"

    const-string v2, "Trucos desactivados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap to expand"

    const-string v2, "Toca para ampliar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search"

    const-string v2, "Buscar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Android Addition"

    const-string v2, "Extras de Android"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player"

    const-string v2, "Jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle"

    const-string v2, "Veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport"

    const-string v2, "Teletransporte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapons"

    const-string v2, "Armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather"

    const-string v2, "Clima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time"

    const-string v2, "Tiempo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World"

    const-string v2, "Mundo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spooner"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Misc"

    const-string v2, "Varios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Main"

    const-string v2, "Inicio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Main Menu"

    const-string v2, "Men\u00fa principal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Exit Game"

    const-string v2, "Salir del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Main > Exit Game"

    const-string v2, "Inicio > Salir del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "main > Exit Game"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Close game & trainer cleanly (no crash log)"

    const-string v2, "Cierra el juego y el trainer sin generar un informe de error"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search features..."

    const-string v2, "Buscar funciones..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No options available"

    const-string v2, "No hay opciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap to edit"

    const-string v2, "Toca para editar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section1()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Fix"

    const-string v2, "Correcci\u00f3n autom\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLASSIC NAV (DRAG)"

    const-string v2, "NAVEGACI\u00d3N CL\u00c1SICA (ARRASTRA)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opacity >= 55% enforced"

    const-string v2, "Opacidad m\u00ednima del 55 %"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Text kept 100% opaque"

    const-string v2, "Texto siempre opaco"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "UNVERIFIED"

    const-string v2, "SIN VERIFICAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOCKED"

    const-string v2, "BLOQUEADO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 TRAINER"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player Options"

    const-string v2, "Opciones del jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Options"

    const-string v2, "Opciones de veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Options"

    const-string v2, "Teletransporte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon Options"

    const-string v2, "Opciones de armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather Options"

    const-string v2, "Opciones de clima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time Options"

    const-string v2, "Opciones de tiempo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World Options"

    const-string v2, "Opciones del mundo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Object Spooner"

    const-string v2, "Editor de objetos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Misc Options"

    const-string v2, "Otras opciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Players"

    const-string v2, "Jugadores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model Changer"

    const-string v2, "Cambiar modelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bodyguard"

    const-string v2, "Guardaespaldas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wardrobe"

    const-string v2, "Vestuario"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Animations"

    const-string v2, "Animaciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Spawner"

    const-string v2, "Crear veh\u00edculos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Settings"

    const-string v2, "Ajustes de creaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 Customs"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 CUSTOMS"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Nitrous"

    const-string v2, "Nitro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NITROUS"

    const-string v2, "NITRO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "EXTRA NITRO & BOOSTS"

    const-string v2, "NITRO Y TURBOS EXTRA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Weapons"

    const-string v2, "Armas de veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto Drive"

    const-string v2, "Conducci\u00f3n autom\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PV Options"

    const-string v2, "Veh\u00edculo personal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slam It"

    const-string v2, "Bajar suspensi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Multipliers"

    const-string v2, "Multiplicadores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Multi-Platform Neons"

    const-string v2, "Neones multiplataforma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speedometers"

    const-string v2, "Veloc\u00edmetros"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HUD Options"

    const-string v2, "Opciones del HUD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Landmarks & Interiors"

    const-string v2, "Lugares e interiores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Landmarks"

    const-string v2, "Lugares"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Coordinates"

    const-string v2, "Coordenadas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clock (System Time)"

    const-string v2, "Reloj del sistema"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spooner Settings"

    const-string v2, "Ajustes de Spooner"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Themes"

    const-string v2, "Temas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Colours"

    const-string v2, "Colores del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Position"

    const-string v2, "Posici\u00f3n del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Navigation & Layout"

    const-string v2, "Navegaci\u00f3n y dise\u00f1o"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opacity (Local)"

    const-string v2, "Opacidad local"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Button Appearance"

    const-string v2, "Aspecto del bot\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4T Toggle Appearance"

    const-string v2, "Aspecto del bot\u00f3n D4T"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Theme Import / Export"

    const-string v2, "Importar o exportar tema"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "About D4 TRAINER"

    const-string v2, "Acerca de D4 TRAINER"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Build Settings"

    const-string v2, "Ajustes de versi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "My Add On Cars"

    const-string v2, "Mis coches a\u00f1adidos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage Car List"

    const-string v2, "Gestionar coches"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Categories"

    const-string v2, "Categor\u00edas de veh\u00edculos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Doors"

    const-string v2, "Puertas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VEHICLE DOORS"

    const-string v2, "PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Damage Proofs"

    const-string v2, "Protecciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speech Player"

    const-string v2, "Reproducir di\u00e1logos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scenario Actions"

    const-string v2, "Acciones de escenario"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Particle FX (TriggerFX)"

    const-string v2, "Part\u00edculas (TriggerFX)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wardrobe Plus"

    const-string v2, "Vestuario Plus"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected Entity Properties"

    const-string v2, "Propiedades de la entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouses"

    const-string v2, "Refugios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shops & Custom Garages"

    const-string v2, "Tiendas y talleres"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Landmarks, Sky & Underwater"

    const-string v2, "Lugares, cielo y mar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "IPL / Interior Teleports"

    const-string v2, "Interiores e IPL"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cutscene Player"

    const-string v2, "Reproducir cinem\u00e1ticas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad Controls Guide"

    const-string v2, "Gu\u00eda del mando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Story Protagonists"

    const-string v2, "Protagonistas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GTA Online / Multiplayer"

    const-string v2, "GTA Online / Multijugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Animals"

    const-string v2, "Animales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Police, Emergency & Military"

    const-string v2, "Polic\u00eda, emergencias y ej\u00e9rcito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Story & Mission Characters"

    const-string v2, "Personajes de historia y misiones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gangs & Cartels"

    const-string v2, "Bandas y c\u00e1rteles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Heist Crew"

    const-string v2, "Equipo de golpes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Special & Unique"

    const-string v2, "Especiales y \u00fanicos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cutscene Characters"

    const-string v2, "Personajes de cinem\u00e1ticas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ambient Males"

    const-string v2, "Hombres de la calle"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ambient Females"

    const-string v2, "Mujeres de la calle"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scenario & Worker Males"

    const-string v2, "Trabajadores y figurantes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scenario & Worker Females"

    const-string v2, "Trabajadoras y figurantes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO UPGRADE"

    const-string v2, "MEJORA AUTOM\u00c1TICA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Acceleration"

    const-string v2, "Aceleraci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Accent & Submenu Arrow"

    const-string v2, "Acento y flecha de submen\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Active Capabilities"

    const-string v2, "Funciones activas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Alien"

    const-string v2, "Extraterrestre"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Alpha Level"

    const-string v2, "Nivel alfa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Altruist Camp"

    const-string v2, "Campamento altruista"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Apply Teleport"

    const-string v2, "Teletransportar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Armour"

    const-string v2, "Blindaje"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Army Marine"

    const-string v2, "Infante de marina"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Clean"

    const-string v2, "Limpieza autom\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Flip"

    const-string v2, "Enderezar autom\u00e1ticamente"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Fix WCAG AA Contrast"

    const-string v2, "Ajustar contraste WCAG AA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Repair"

    const-string v2, "Reparaci\u00f3n autom\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Sit In Vehicle"

    const-string v2, "Entrar al crear"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Background Opacity"

    const-string v2, "Opacidad del fondo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Binoculars"

    const-string v2, "Prism\u00e1ticos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bolingbroke Penitentiary"

    const-string v2, "Penitenciar\u00eda de Bolingbroke"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Border Color"

    const-string v2, "Color del borde"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Border Thickness"

    const-string v2, "Grosor del borde"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bring Personal Vehicle Here"

    const-string v2, "Traer veh\u00edculo personal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bullet Time"

    const-string v2, "Tiempo bala"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burn Mode"

    const-string v2, "Modo incendio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Button Fill Color"

    const-string v2, "Relleno del bot\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Button Opacity"

    const-string v2, "Opacidad del bot\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Button Shape"

    const-string v2, "Forma del bot\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Button Size"

    const-string v2, "Tama\u00f1o del bot\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Centre Header Title"

    const-string v2, "Centrar t\u00edtulo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Child Locks"

    const-string v2, "Seguro infantil"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Chimp"

    const-string v2, "Chimpanc\u00e9"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Chop (Dog)"

    const-string v2, "Chop (perro)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Classic Navigation Pad"

    const-string v2, "Panel de navegaci\u00f3n cl\u00e1sico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear Area"

    const-string v2, "Despejar zona"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clock Display"

    const-string v2, "Mostrar reloj"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Collision"

    const-string v2, "Colisi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Corner Radius"

    const-string v2, "Radio de esquina"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cruise Control"

    const-string v2, "Control de crucero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Damage & Defense"

    const-string v2, "Da\u00f1o y defensa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dance / Party"

    const-string v2, "Bailar / Fiesta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Decreased Ped Population"

    const-string v2, "Menos peatones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Decreased Vehicle Population"

    const-string v2, "Menos veh\u00edculos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Default Components"

    const-string v2, "Componentes iniciales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Del Perro Pier"

    const-string v2, "Muelle de Del Perro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete Old Vehicle"

    const-string v2, "Eliminar veh\u00edculo anterior"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete Vehicle"

    const-string v2, "Eliminar veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Display FPS & RAM (Android)"

    const-string v2, "Mostrar FPS y RAM (Android)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Display XYZH Coords"

    const-string v2, "Mostrar coordenadas XYZH"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Door Locks"

    const-string v2, "Bloqueo de puertas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Downforce Multiplier"

    const-string v2, "Carga aerodin\u00e1mica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drive On Water"

    const-string v2, "Conducir sobre el agua"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Engine"

    const-string v2, "Motor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Entity Removal Gun"

    const-string v2, "Pistola de eliminaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Experimental features (not verified on a device)"

    const-string v2, "Funciones experimentales sin probar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Explosive Ammo"

    const-string v2, "Munici\u00f3n explosiva"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Explosive Melee"

    const-string v2, "Golpes explosivos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Export Theme JSON"

    const-string v2, "Exportar tema JSON"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FIB Building Roof"

    const-string v2, "Azotea del FIB"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FPS/RAM Position"

    const-string v2, "Posici\u00f3n de FPS/RAM"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fix & Wash"

    const-string v2, "Reparar y lavar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flaming Bullets"

    const-string v2, "Balas incendiarias"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fly Mode"

    const-string v2, "Modo vuelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Footer Bar"

    const-string v2, "Barra inferior"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Forcefield"

    const-string v2, "Campo de fuerza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fort Zancudo"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Forward"

    const-string v2, "Adelante"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin (Story)"

    const-string v2, "Franklin (historia)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin\'s House (Hills)"

    const-string v2, "Casa de Franklin (Hills)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin\'s House (Strawberry)"

    const-string v2, "Casa de Franklin (Strawberry)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FreeCam (No-Clip)"

    const-string v2, "C\u00e1mara libre (sin colisi\u00f3n)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze Entity When Moving"

    const-string v2, "Inmovilizar al mover"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze Vehicle"

    const-string v2, "Inmovilizar veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze Wanted Level"

    const-string v2, "Fijar nivel de b\u00fasqueda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Galileo Observatory"

    const-string v2, "Observatorio Galileo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give All Weapons"

    const-string v2, "Dar todas las armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give Max Ammo"

    const-string v2, "Munici\u00f3n al m\u00e1ximo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Global Search [Android]"

    const-string v2, "B\u00fasqueda global [Android]"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Glue to Ground"

    const-string v2, "Pegar al suelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Go To Waypoint"

    const-string v2, "Ir al marcador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gradients"

    const-string v2, "Degradados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gravity Level"

    const-string v2, "Gravedad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Guard Stand"

    const-string v2, "Hacer guardia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Haptic Feedback"

    const-string v2, "Vibraci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Header Banner (End)"

    const-string v2, "Cabecera (fin)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Header Banner (Start)"

    const-string v2, "Cabecera (inicio)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Header Title Text"

    const-string v2, "Texto del t\u00edtulo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hide Game HUD"

    const-string v2, "Ocultar HUD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Horizontal Margin"

    const-string v2, "Margen horizontal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hour"

    const-string v2, "Hora"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Humane Labs"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hydraulics"

    const-string v2, "Suspensi\u00f3n hidr\u00e1ulica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Idle Fade (Single Shot)"

    const-string v2, "Atenuar en reposo (una vez)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ignored By Everyone"

    const-string v2, "Todos te ignoran"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Import Theme JSON"

    const-string v2, "Importar tema JSON"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Increased Mass"

    const-string v2, "Mayor masa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Ammo In Clip"

    const-string v2, "Cargador infinito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Native Boost"

    const-string v2, "Turbo nativo infinito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Parachutes"

    const-string v2, "Paraca\u00eddas infinitos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Input Model"

    const-string v2, "Introducir modelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invincibility"

    const-string v2, "Invencibilidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section10()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open the floating touch pill-grid to toggle doors, hood, trunk & bumpers live."

    const-string v2, "Abre el panel t\u00e1ctil de puertas, cap\u00f3, maletero y parachoques."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens Cluckin\' Bell interior and teleports."

    const-string v2, "Entra en Cluckin\' Bell."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens Hospital interior and teleports."

    const-string v2, "Entra en el hospital."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens Jewelry Store interior and teleports."

    const-string v2, "Entra en la joyer\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens Lifeinvader interior and teleports."

    const-string v2, "Entra en Lifeinvader."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens Morgue interior and teleports."

    const-string v2, "Entra en la morgue."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens all vehicle doors, hood & trunk."

    const-string v2, "Abre todas las puertas, el cap\u00f3 y el maletero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens highlighted submenu, toggles switch, or executes action."

    const-string v2, "Abre el submen\u00fa, cambia la opci\u00f3n o ejecuta la acci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes Front Left door."

    const-string v2, "Abre o cierra la puerta delantera izquierda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes Front Right door."

    const-string v2, "Abre o cierra la puerta delantera derecha."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes Rear Left door."

    const-string v2, "Abre o cierra la puerta trasera izquierda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes Rear Right door."

    const-string v2, "Abre o cierra la puerta trasera derecha."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes vehicle hood."

    const-string v2, "Abre o cierra el cap\u00f3."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opens or closes vehicle trunk."

    const-string v2, "Abre o cierra el maletero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pages up or down five rows at a time."

    const-string v2, "Avanza o retrocede cinco filas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Paleto Bay Custom Shop."

    const-string v2, "Taller de Paleto Bay."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Panoramic city overlook."

    const-string v2, "Vista panor\u00e1mica de la ciudad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pass through walls and fly using custom Touch Controls."

    const-string v2, "Atraviesa paredes y vuela con controles t\u00e1ctiles."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Performs push-ups exercise."

    const-string v2, "Haz flexiones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Performs sit-ups exercise."

    const-string v2, "Haz abdominales."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Performs yoga pose."

    const-string v2, "Haz yoga."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Physics telekinesis HUD: Grab, Pull, Push & Throw vehicles, peds & objects."

    const-string v2, "Usa telequinesis para agarrar, atraer, empujar y lanzar entidades."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Picks up aimed entity or releases held entity."

    const-string v2, "Agarra la entidad apuntada o suelta la que sujetas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pillbox Hill Weapons Store."

    const-string v2, "Armer\u00eda de Pillbox Hill."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pins or removes the selected feature from Favourites."

    const-string v2, "A\u00f1ade o quita la funci\u00f3n de favoritos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Places map waypoint at your current location."

    const-string v2, "Marca tu ubicaci\u00f3n en el mapa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Places your vehicle upright on the ground."

    const-string v2, "Endereza el veh\u00edculo en el suelo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play interactive world scenarios (Guitar, Pushups, Yoga, Smoke, Welding & more)."

    const-string v2, "Realiza acciones como tocar guitarra, hacer ejercicio, fumar o soldar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play or stop classic Story Mode cutscenes."

    const-string v2, "Reproduce o det\u00e9n escenas del modo Historia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play protagonist ambient voice lines on command."

    const-string v2, "Reproduce frases del protagonista."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays Armenian 1 intro cutscene."

    const-string v2, "Reproduce la introducci\u00f3n de Armenian 1."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays Michael intro cutscene."

    const-string v2, "Reproduce la introducci\u00f3n de Michael."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays Prologue heist cutscene."

    const-string v2, "Reproduce el golpe del pr\u00f3logo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays Trevor desert intro."

    const-string v2, "Reproduce la introducci\u00f3n de Trevor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays aggressive insult."

    const-string v2, "Lanza un insulto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays angry curse line."

    const-string v2, "Maldice con enfado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays celebration cheer."

    const-string v2, "Celebra en voz alta."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays combat war cry."

    const-string v2, "Grita en combate."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays friendly greeting."

    const-string v2, "Saluda amistosamente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays goodbye line."

    const-string v2, "Se despide."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays shocked reaction."

    const-string v2, "Reacciona con sorpresa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays street musician guitar."

    const-string v2, "Toca la guitarra en la calle."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays thank you line."

    const-string v2, "Da las gracias."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pops out the front windscreen."

    const-string v2, "Quita el parabrisas delantero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents GTA V from reacting to controller buttons & sticks while the menu is open."

    const-string v2, "Impide que el juego responda al mando con el men\u00fa abierto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents tyres from bursting."

    const-string v2, "Evita pinchazos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents wheel bend and adds heavy crash resistance."

    const-string v2, "Evita deformaciones de ruedas y resiste los choques."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pulls nearby vehicles toward your aim point when shooting."

    const-string v2, "Atrae veh\u00edculos hacia la mira al disparar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Raises or lowers convertible roof."

    const-string v2, "Sube o baja la capota."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rapidly regenerates player health."

    const-string v2, "Recupera salud r\u00e1pidamente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reduces tyre grip for smooth drifting."

    const-string v2, "Reduce el agarre para derrapar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repairs all broken vehicle windows."

    const-string v2, "Repara las ventanas rotas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repairs all detached doors, bumpers, windows & body damage."

    const-string v2, "Restaura puertas, parachoques, cristales y carrocer\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repairs all tyres on current vehicle."

    const-string v2, "Repara todos los neum\u00e1ticos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Resets all active trainer extra toggles & visual modes."

    const-string v2, "Restablece todos los extras y modos visuales."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores 100% health and full body armor."

    const-string v2, "Recupera toda la salud y el blindaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores default menu combo and all 8 function trigger slots."

    const-string v2, "Restaura el atajo del men\u00fa y los ocho atajos de funciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores default outfit."

    const-string v2, "Restaura el atuendo inicial."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Returns to the previous menu or closes the overlay from root."

    const-string v2, "Vuelve atr\u00e1s o cierra el panel desde el men\u00fa principal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rockford Hills Mansion."

    const-string v2, "Mansi\u00f3n de Rockford Hills."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rolls down all vehicle windows."

    const-string v2, "Baja todas las ventanas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rolls up all vehicle windows."

    const-string v2, "Sube todas las ventanas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rotate camera, heading, or vehicle orientation."

    const-string v2, "Gira la c\u00e1mara, el rumbo o el veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rotates pitch and yaw while positioning with Forge Gun."

    const-string v2, "Ajusta la inclinaci\u00f3n y el giro con Forge."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Route 68 LSC Garage."

    const-string v2, "Taller LSC de la ruta 68."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sandy Shores Trailer."

    const-string v2, "Caravana de Sandy Shores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scales ambient pedestrian density (0.0x empty to 2.0x crowded)."

    const-string v2, "Ajusta la densidad de peatones de 0\u00d7 a 2\u00d7."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scales ambient vehicle traffic (0.0x empty roads to 2.0x heavy)."

    const-string v2, "Ajusta la densidad de tr\u00e1fico de 0\u00d7 a 2\u00d7."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selects entity in front of camera."

    const-string v2, "Elige la entidad frente a la c\u00e1mara."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selects the entity directly in front of the camera."

    const-string v2, "Selecciona la entidad justo delante de la c\u00e1mara."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets 4-side underglow neons."

    const-string v2, "Configura los cuatro neones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets Xenon headlight color."

    const-string v2, "Elige el color del xen\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets alloy rim color."

    const-string v2, "Elige el color de las llantas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets custom burnout tyre smoke color."

    const-string v2, "Elige el color del humo de los neum\u00e1ticos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets custom license plate text."

    const-string v2, "Personaliza el texto de la matr\u00edcula."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets license plate style."

    const-string v2, "Elige el estilo de matr\u00edcula."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets metallic pearlescent sheen color."

    const-string v2, "Ajusta el brillo perlado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets primary paint color."

    const-string v2, "Elige la pintura principal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets secondary paint color."

    const-string v2, "Elige la pintura secundaria."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets vehicle mud & dirt level (0 = spotless, 15 = muddy)."

    const-string v2, "Ajusta la suciedad de 0 (limpio) a 15 (barro)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets vehicle window tint."

    const-string v2, "Elige el tintado de ventanas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets wheel category."

    const-string v2, "Elige el tipo de rueda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoot any NPC to instantly take over their body & position."

    const-string v2, "Dispara a un personaje para tomar su cuerpo y posici\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoot any dead ped to resurrect them."

    const-string v2, "Dispara a un personaje muerto para revivirlo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shrinks player ped into mini scale."

    const-string v2, "Reduce el tama\u00f1o del jugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Skips current radio track."

    const-string v2, "Salta la canci\u00f3n actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Skips current running cutscene immediately."

    const-string v2, "Omite la cinem\u00e1tica actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smashes all vehicle windows."

    const-string v2, "Rompe todas las ventanas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smokes a cigarette."

    const-string v2, "Fuma un cigarrillo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smooth analog elevation control."

    const-string v2, "Ajusta la altura con la palanca."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snaps cleanly down to ground elevation."

    const-string v2, "Baja hasta el nivel del suelo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snaps selected entity onto ground."

    const-string v2, "Coloca la entidad en el suelo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects Chop the Rottweiler."

    const-string v2, "Crea y selecciona a Chop."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a SWAT ped."

    const-string v2, "Crea y selecciona un agente SWAT."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a UFO prop."

    const-string v2, "Crea y selecciona un OVNI."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a container."

    const-string v2, "Crea y selecciona un contenedor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a festive tree."

    const-string v2, "Crea y selecciona un \u00e1rbol navide\u00f1o."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a gold vault safe."

    const-string v2, "Crea y selecciona una caja fuerte de oro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a stunt ramp."

    const-string v2, "Crea y selecciona una rampa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects a stunt track tube."

    const-string v2, "Crea y selecciona un tubo acrob\u00e1tico."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects an alien ped."

    const-string v2, "Crea y selecciona un alien\u00edgena."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns & selects an explosive barrel."

    const-string v2, "Crea y selecciona un barril explosivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns an exact clone of your vehicle nearby."

    const-string v2, "Crea una copia exacta de tu veh\u00edculo cerca."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns particle effects wherever your bullets land."

    const-string v2, "Genera part\u00edculas donde impactan las balas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns vehicles directly at the player\'s current position instead of 5m ahead (OFF by default)."

    const-string v2, "Crea veh\u00edculos en tu posici\u00f3n en vez de 5 m por delante (desactivado por defecto)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stands like armed security."

    const-string v2, "Adopta la postura de guardia armado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Strafe and move forward or backward smoothly."

    const-string v2, "Despl\u00e1zate con suavidad en todas las direcciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Strawberry Strip Club."

    const-string v2, "Club de striptease de Strawberry."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Streetwear Clothing Store."

    const-string v2, "Tienda de ropa urbana."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Surges current vehicle forward with instant nitrous speed."

    const-string v2, "Acelera al instante con nitro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch Trainer UI language (English / Bahasa Indonesia)."

    const-string v2, "Cambia el idioma del entrenador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch between Near, Mid, Far & First-Person camera."

    const-string v2, "Alterna entre vista cercana, media, lejana y en primera persona."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Takes photos with camera."

    const-string v2, "Hace fotos con la c\u00e1mara."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleports player or vehicle to current FreeCam spot."

    const-string v2, "Teletransporta al jugador o veh\u00edculo a la c\u00e1mara libre."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Temporarily hides the panel to inspect the game world."

    const-string v2, "Oculta el panel temporalmente para ver el entorno."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tilts selected entity roll axis."

    const-string v2, "Inclina la entidad sobre su eje longitudinal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle individual Bullet, Fire, Explosion, Collision, Melee & Drown immunities."

    const-string v2, "Configura inmunidad a balas, fuego, explosiones, choques, golpes y ahogamiento."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles GTA V cinematic camera angle."

    const-string v2, "Alterna la c\u00e1mara cinematogr\u00e1fica de GTA V."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles emergency siren."

    const-string v2, "Activa o desactiva la sirena de emergencia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles freeze on selected entity."

    const-string v2, "Inmoviliza o libera la entidad seleccionada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles interior cabin light."

    const-string v2, "Enciende o apaga la luz interior."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles vehicle door lock state."

    const-string v2, "Bloquea o desbloquea las puertas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Translates entity with Left Stick and rotates with Right Stick."

    const-string v2, "Mueve con la palanca izquierda y gira con la derecha."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trigger instant or looped visual effects on your character & vehicle."

    const-string v2, "Aplica efectos visuales puntuales o continuos al personaje y al veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers alien plasma glow."

    const-string v2, "Activa el brillo de plasma alien\u00edgena."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers electrical arcs."

    const-string v2, "Crea arcos el\u00e9ctricos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers firework starburst."

    const-string v2, "Lanza fuegos artificiales en forma de estrella."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers purple clown burst."

    const-string v2, "Genera una explosi\u00f3n morada de payaso."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers ragdoll fall immediately."

    const-string v2, "Provoca una ca\u00edda inmediata."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers shower of cash bills."

    const-string v2, "Genera una lluvia de billetes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers the car alarm siren & lights."

    const-string v2, "Activa la sirena y las luces de la alarma."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turns off all city artificial lights."

    const-string v2, "Apaga las luces de la ciudad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turns the vehicle engine on or off."

    const-string v2, "Enciende o apaga el motor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vespucci Beach Apartment."

    const-string v2, "Apartamento en Vespucci Beach."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vinewood Hills Villa."

    const-string v2, "Villa en Vinewood Hills."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warps player to selected entity."

    const-string v2, "Te lleva a la entidad seleccionada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warps straight up 50 meters (rooftops / skydive)."

    const-string v2, "Sube 50 metros en vertical para llegar a tejados o saltar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Welds with sparks."

    const-string v2, "Suelda con chispas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World actions, traffic/ped density, EMP blackout, riot, fireworks & meteors."

    const-string v2, "Tr\u00e1fico, peatones, apag\u00f3n, disturbios, fuegos artificiales y meteoritos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "X clones the selected entity; Y toggles freeze lock."

    const-string v2, "X clona la entidad e Y alterna el bloqueo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael, Franklin, Trevor & Story variants."

    const-string v2, "Michael, Franklin, Trevor y variantes del modo Historia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GTA Online Freemode (Male & Female) and Multiplayer peds."

    const-string v2, "Personajes de modo libre de GTA Online y multijugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Playable dogs, wild animals, birds & sea creatures."

    const-string v2, "Perros, animales salvajes, aves y criaturas marinas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LSPD, Sheriff, NOOSE SWAT, FIB, Army, Fire & EMS."

    const-string v2, "LSPD, sheriff, NOOSE SWAT, FIB, ej\u00e9rcito, bomberos y emergencias."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "In-game story & GTA Online DLC characters (ig_*)."

    const-string v2, "Personajes de la historia y de los DLC de GTA Online (ig_*)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Families, Ballas, Vagos, Lost MC, Cartel & street gangs."

    const-string v2, "Families, Ballas, Vagos, Lost MC, c\u00e1rtel y bandas callejeras."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Playable Story Mode heist crew specialists."

    const-string v2, "Especialistas en golpes del modo Historia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Alien, Astronaut, Clown, Zombie, Juggernaut & unique peds."

    const-string v2, "Alien\u00edgena, astronauta, payaso, zombi, juggernaut y otros."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High-detail cutscene character models (cs_* / csb_*)."

    const-string v2, "Modelos detallados de escenas (cs_* / csb_*)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Street, beach, business & suburban male pedestrians."

    const-string v2, "Hombres de la calle, playa, oficinas y afueras."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Street, beach, business & suburban female pedestrians."

    const-string v2, "Mujeres de la calle, playa, oficinas y afueras."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Workers, pilots, guards, mechanics & service males."

    const-string v2, "Trabajadores, pilotos, guardias, mec\u00e1nicos y empleados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select hair / head variation (all Story & Online styles)."

    const-string v2, "Elige pelo o cabeza de Historia y Online."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select torso / arms variation (all Story & Online styles)."

    const-string v2, "Elige torso o brazos de Historia y Online."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select legs / pants variation (all Story & Online styles)."

    const-string v2, "Elige piernas o pantalones de Historia y Online."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select shoes variation (all Story & Online styles)."

    const-string v2, "Elige calzado de Historia y Online."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select tops / jacket variation (all Story & Online styles)."

    const-string v2, "Elige prenda superior o chaqueta de Historia y Online."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select hat / helmet variation (0 = none)."

    const-string v2, "Elige sombrero o casco (0 = ninguno)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select glasses variation (0 = none)."

    const-string v2, "Elige gafas (0 = ninguna)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Workers, bartenders, strippers, staff & service females."

    const-string v2, "Trabajadoras, camareras, bailarinas y empleadas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select Weapon"

    const-string v2, "Elegir arma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "My Add-On Weapons"

    const-string v2, "Mis armas adicionales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage Weapon List"

    const-string v2, "Gestionar armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give by Weapon Code"

    const-string v2, "Obtener por c\u00f3digo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Melee Weapons"

    const-string v2, "Armas cuerpo a cuerpo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Handguns"

    const-string v2, "Pistolas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Submachine Guns"

    const-string v2, "Subfusiles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shotguns"

    const-string v2, "Escopetas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Assault Rifles"

    const-string v2, "Fusiles de asalto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Light Machine Guns"

    const-string v2, "Ametralladoras ligeras"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sniper Rifles"

    const-string v2, "Fusiles de francotirador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Heavy Weapons"

    const-string v2, "Armas pesadas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Throwables"

    const-string v2, "Arrojadizas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Miscellaneous"

    const-string v2, "Varios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Choose individual built-in GTA V weapons organized by category."

    const-string v2, "Elige armas de GTA V por categor\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-detected and saved custom add-on weapons."

    const-string v2, "Armas adicionales detectadas y guardadas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Browse auto-detected and saved custom add-on weapons."

    const-string v2, "Explora las armas adicionales detectadas y guardadas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter any built-in or add-on weapon code (e.g. WEAPON_CARBINERIFLE or m4a1)."

    const-string v2, "Introduce un c\u00f3digo de arma original o adicional (p. ej. WEAPON_CARBINERIFLE o m4a1)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Knives, bats, axes, knuckles & close-combat weapons."

    const-string v2, "Cuchillos, bates, hachas, pu\u00f1os y armas de contacto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pistols, revolvers, stun gun & sidearms."

    const-string v2, "Pistolas, rev\u00f3lveres y armas el\u00e9ctricas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section11()V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Micro SMG, SMG Mk II, Combat PDW & machine pistols."

    const-string v2, "Micro SMG, SMG Mk II, PDW de combate y pistolas autom\u00e1ticas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pump, sawed-off, assault, bullpup & combat shotguns."

    const-string v2, "Escopetas de corredera, recortadas, de asalto, bullpup y de combate."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AK, Carbine, Special Carbine, Bullpup & Service rifles."

    const-string v2, "AK, carabinas, carabinas especiales, bullpup y fusiles de servicio."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper."

    const-string v2, "MG, MG de combate, MG de combate Mk II y Gusenberg Sweeper."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sniper, Heavy Sniper Mk II, Marksman & Precision rifles."

    const-string v2, "Fusiles de francotirador, pesado Mk II, de tirador y de precisi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RPG, Minigun, Railgun, Grenade & Homing launchers."

    const-string v2, "RPG, minigun, ca\u00f1\u00f3n de riel, lanzagranadas y lanzamisiles."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grenades, C4 Sticky Bombs, Molotovs, Mines & Flares."

    const-string v2, "Granadas, bombas adhesivas C4, molotov, minas y bengalas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jerry Cans, Fire Extinguisher, Parachute & gadgets."

    const-string v2, "Bidones, extintor, paraca\u00eddas y dispositivos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MANAGE WEAPON LIST"

    const-string v2, "GESTIONAR ARMAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RESCAN"

    const-string v2, "VOLVER A BUSCAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO SCAN"

    const-string v2, "B\u00daSQUEDA AUTO."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "+ SAVE ALL"

    const-string v2, "+ GUARDAR TODO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scanning add-on cars..."

    const-string v2, "Buscando coches adicionales..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add-on cars found"

    const-string v2, "Coches adicionales encontrados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO-DETECTED ADD-ON CARS"

    const-string v2, "COCHES ADICIONALES DETECTADOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NOT MOUNTED IN GAME (CHECK DLCLIST)"

    const-string v2, "SIN MONTAR EN EL JUEGO (REVISA DLCLIST)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED CUSTOM CARS"

    const-string v2, "COCHES GUARDADOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No add-on cars detected automatically. Install vehicle mods or use Manage Car List."

    const-string v3, "No se detectaron coches. Instala mods de veh\u00edculos o usa Gestionar coches."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No add-on cars detected automatically. Install vehicle mods or add manually below."

    const-string v3, "No se detectaron coches. Instala mods o a\u00f1\u00e1delos abajo."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a car to spawn using Spawn Settings."

    const-string v3, "Toca un coche para crearlo con tus ajustes."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All detected cars already saved"

    const-string v3, "Ya se guardaron todos los coches detectados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saved detected cars"

    const-string v3, "Coches detectados guardados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Already in saved list"

    const-string v3, "Ya est\u00e1 en la lista"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "cars"

    const-string v3, "coches"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "BACK TO MY ADD-ON WEAPONS"

    const-string v3, "VOLVER A MIS ARMAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ADD CUSTOM WEAPON TO LIST"

    const-string v3, "A\u00d1ADIR ARMA A LA LISTA"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Title (e.g. M4A1 Tactical)"

    const-string v3, "T\u00edtulo (p. ej. M4A1 Tactical)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon code (e.g. WEAPON_M4A1)"

    const-string v3, "C\u00f3digo de arma (p. ej. WEAPON_M4A1)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO-DETECTED ADD-ON WEAPONS"

    const-string v3, "ARMAS ADICIONALES DETECTADAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED CUSTOM WEAPONS"

    const-string v3, "ARMAS PERSONALIZADAS GUARDADAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED WEAPONS"

    const-string v3, "ARMAS GUARDADAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No saved weapons yet."

    const-string v3, "A\u00fan no hay armas guardadas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scanning add-on weapons..."

    const-string v3, "Buscando armas adicionales..."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No add-on weapons detected automatically. Install weapon mods or use Manage Weapon List."

    const-string v3, "No se detectaron armas. Instala mods de armas o usa Gestionar armas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add-on weapons found"

    const-string v3, "Armas adicionales encontradas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add or remove custom add-on weapons."

    const-string v3, "A\u00f1ade o elimina armas personalizadas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a weapon to equip it individually."

    const-string v3, "Toca un arma para equiparla."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter Title and Weapon Code"

    const-string v3, "Introduce el t\u00edtulo y el c\u00f3digo de arma"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon given"

    const-string v3, "Arma entregada"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon unavailable"

    const-string v3, "Arma no disponible"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch to a human character first"

    const-string v3, "Cambia primero a un personaje humano"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jerry Cans, Fire Extinguisher & Parachute."

    const-string v3, "Bidones, extintor y paraca\u00eddas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Added"

    const-string v3, "A\u00f1adido"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Removed"

    const-string v3, "Eliminado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "weapons"

    const-string v3, "armas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save Position"

    const-string v3, "Guardar posici\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save and teleport back to your custom locations."

    const-string v3, "Guarda tus ubicaciones y vuelve a ellas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE CURRENT POSITION"

    const-string v3, "GUARDAR POSICI\u00d3N ACTUAL"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save Current Position"

    const-string v3, "Guardar posici\u00f3n actual"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED POSITIONS"

    const-string v3, "POSICIONES GUARDADAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "positions"

    const-string v3, "posiciones"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a saved position to teleport."

    const-string v3, "Toca una posici\u00f3n para ir all\u00ed."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No saved positions yet. Tap Save Current Position above to save one."

    const-string v3, "A\u00fan no hay posiciones. Toca Guardar posici\u00f3n actual."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Position name (e.g. Secret Base)"

    const-string v3, "Nombre de posici\u00f3n (p. ej. Base secreta)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter a position name"

    const-string v3, "Introduce el nombre de la posici\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saved"

    const-string v3, "Guardado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported to"

    const-string v3, "Te has trasladado a"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete Position"

    const-string v3, "Eliminar posici\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Remove saved position"

    const-string v3, "Borrar posici\u00f3n guardada"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ignore By Pedestrian Only"

    const-string v3, "Solo los peatones te ignoran"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Only civilians and ambient pedestrians ignore the player."

    const-string v3, "Solo los civiles y transe\u00fantes ignoran al jugador."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refresh Wardrobe Data"

    const-string v3, "Actualizar vestuario"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reloads all available clothing components, props & textures for the current character model."

    const-string v3, "Recarga las prendas, accesorios y texturas del modelo actual."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wardrobe data refreshed"

    const-string v3, "Vestuario actualizado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLOTHING COMPONENTS"

    const-string v3, "PRENDAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PROPS & ACCESSORIES"

    const-string v3, "ACCESORIOS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OUTFIT ACTIONS"

    const-string v3, "ACCIONES DE ATUENDO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Head / Face"

    const-string v3, "Cabeza / Cara"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mask / Beard"

    const-string v3, "M\u00e1scara / Barba"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hair"

    const-string v3, "Pelo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bag / Parachute"

    const-string v3, "Bolsa / Paraca\u00eddas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Accessories / Neck"

    const-string v3, "Accesorios de cuello"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Undershirt / Shirt"

    const-string v3, "Camiseta / Camisa"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Body Armor / Vest"

    const-string v3, "Armadura / Chaleco"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Decals / Badges"

    const-string v3, "Adhesivos / Insignias"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Component Texture"

    const-string v3, "Textura de prenda"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hat / Helmet"

    const-string v3, "Sombrero / Casco"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ears / Earrings"

    const-string v3, "Orejas / Pendientes"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Watch (Left Wrist)"

    const-string v3, "Reloj (izquierda)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bracelet (Right Wrist)"

    const-string v3, "Pulsera (derecha)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prop Texture"

    const-string v3, "Textura de accesorio"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear All Props"

    const-string v3, "Quitar accesorios"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All props cleared"

    const-string v3, "Accesorios eliminados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Outfit Randomized"

    const-string v3, "Atuendo aleatorio aplicado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Default Outfit Restored"

    const-string v3, "Atuendo original restaurado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model"

    const-string v3, "Modelo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select head / face variation (all Story & Online styles)."

    const-string v3, "Elige cabeza o cara de Historia y Online."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select mask / beard variation (all Story & Online styles)."

    const-string v3, "Elige m\u00e1scara o barba de Historia y Online."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select hair variation (all Story & Online styles)."

    const-string v3, "Elige peinado de Historia y Online."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select bag / parachute variation (all Story & Online styles)."

    const-string v3, "Elige bolsa o paraca\u00eddas de Historia y Online."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select scarf, tie, chain or neck accessory variation."

    const-string v3, "Elige bufanda, corbata, cadena o collar."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select undershirt / inner shirt variation."

    const-string v3, "Elige camiseta interior o camisa."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select body armor / tactical vest variation."

    const-string v3, "Elige armadura o chaleco t\u00e1ctico."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select clothing decals, crew emblems & badges."

    const-string v3, "Elige adhesivos, emblemas e insignias."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select color / texture variation for the last adjusted clothing component."

    const-string v3, "Elige el color o la textura de la \u00faltima prenda ajustada."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select earrings / earpiece variation (0 = none)."

    const-string v3, "Elige pendientes o auricular (0 = ninguno)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select left-wrist watch variation (0 = none)."

    const-string v3, "Elige reloj izquierdo (0 = ninguno)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select right-wrist bracelet variation (0 = none)."

    const-string v3, "Elige pulsera derecha (0 = ninguna)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select color / texture variation for the last adjusted prop."

    const-string v3, "Elige el color o la textura del \u00faltimo accesorio ajustado."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Applies safe random clothing variations."

    const-string v3, "Aplica prendas aleatorias v\u00e1lidas."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores default outfit for current model."

    const-string v3, "Restaura el atuendo original del modelo actual."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Removes all hats, glasses, earrings, watches & bracelets."

    const-string v3, "Quita sombreros, gafas, pendientes, relojes y pulseras."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Randomized Ped Variation"

    const-string v3, "Apariencia aleatoria"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drop Held Entity (Grav)"

    const-string v3, "Soltar entidad (Grav)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete Held Entity (Forge)"

    const-string v3, "Eliminar entidad (Forge)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LB (Hold Obj)"

    const-string v3, "LB (sujetar)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Releases held Gravity Gun entity gently without throwing."

    const-string v3, "Suelta la entidad con suavidad sin lanzarla."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deletes held Forge Gun entity (free LB opens Weapon Wheel)."

    const-string v3, "Elimina la entidad de Forge (LB libre abre la rueda de armas)."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Confirm"

    const-string v3, "Confirmar"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search all vehicles..."

    const-string v3, "Buscar en todos los veh\u00edculos..."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, " classes"

    const-string v3, " clases"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, " vehicles"

    const-string v3, " veh\u00edculos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No matching vehicles found. Try another search term."

    const-string v3, "Sin resultados. Prueba otro t\u00e9rmino."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a vehicle to spawn."

    const-string v3, "Toca un veh\u00edculo para crearlo."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn, Mods & Handling"

    const-string v3, "Crear, modificar y ajustar"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn & Categories"

    const-string v3, "Crear y categor\u00edas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Browse by category"

    const-string v3, "Ver por categor\u00eda"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle catalog"

    const-string v3, "Cat\u00e1logo de veh\u00edculos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add-On vehicles"

    const-string v3, "Veh\u00edculos adicionales"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage add-on list"

    const-string v3, "Gestionar lista"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stats, God Mode & Skins"

    const-string v3, "Estad\u00edsticas, invencibilidad y aspecto"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Waypoint, IPL & Saved"

    const-string v3, "Destino, IPL y guardados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapons, Ammo & Mods"

    const-string v4, "Armas, munici\u00f3n y mods"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather, Snow & Gravity"

    const-string v4, "Clima, nieve y gravedad"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clock & Time Scale"

    const-string v4, "Reloj y velocidad del tiempo"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Peds, Vehicles & Props"

    const-string v4, "Personajes, veh\u00edculos y objetos"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HUD, Radio & Utilities"

    const-string v4, "HUD, radio y utilidades"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Themes, Layout & Controls"

    const-string v4, "Temas, dise\u00f1o y controles"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "8 Modern Themes"

    const-string v4, "8 temas modernos"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "God Mode, Wanted, Skins"

    const-string v4, "Invencibilidad, b\u00fasqueda y aspecto"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn, Add-On, Nitro"

    const-string v4, "Crear, extras y nitro"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Waypoint, IPL, Saved"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give Weapon, Ammo"

    const-string v3, "Armas y munici\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather, Snow, Wind"

    const-string v3, "Clima, nieve y viento"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clock, Freeze, Sync"

    const-string v3, "Reloj, pausa y sincron\u00eda"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Traffic, Peds, Gravity"

    const-string v3, "Tr\u00e1fico, peatones y gravedad"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ped, Vehicle, Object"

    const-string v3, "Personaje, veh\u00edculo y objeto"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HUD, Radio, Tools"

    const-string v3, "HUD, radio y \u00fatiles"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Themes, Layout, Gamepad"

    const-string v3, "Temas, dise\u00f1o y mando"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "History"

    const-string v3, "Historial"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Try another keyword (e.g. god, nitro, weapon)"

    const-string v3, "Prueba otra palabra (p. ej. god, nitro, weapon)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap to apply theme"

    const-string v3, "Toca para aplicar el tema"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search in "

    const-string v3, "Buscar en "

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Results for "

    const-string v3, "Resultados para "

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search Add-On Vehicle..."

    const-string v3, "Buscar veh\u00edculo adicional..."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search Add-On Weapon..."

    const-string v3, "Buscar arma adicional..."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Add-On Vehicles Installed"

    const-string v3, "No hay veh\u00edculos adicionales instalados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Add-On Weapons Installed"

    const-string v3, "No hay armas adicionales instaladas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No matching Add-On Vehicles"

    const-string v3, "No se encontraron veh\u00edculos adicionales"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No matching Add-On Weapons"

    const-string v3, "No se encontraron armas adicionales"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Inspecting active mods & dlcpacks folders."

    const-string v3, "Revisando carpetas activas de mods y dlcpacks."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Not Mounted"

    const-string v3, "Sin montar"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model not available on"

    const-string v3, "Modelo no disponible en"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saved Add-On"

    const-string v3, "Complemento guardado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rescan"

    const-string v3, "Buscar de nuevo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVED CARS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ALL FILES ACCESS REQUIRED"

    const-string v2, "SE REQUIERE ACCESO A TODOS LOS ARCHIVOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grant Permission"

    const-string v2, "Dar permiso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All Files Access permission is required for shared external folders."

    const-string v2, "Se requiere acceso a todos los archivos para las carpetas compartidas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "sandbox_userdata is reserved for Sandbox 100% mode and cannot be used for Story saves."

    const-string v2, "sandbox_userdata se reserva para Sandbox 100% y no admite partidas del modo Historia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open Android Settings > Apps > Special app access > All files access to grant permission."

    const-string v2, "En Android, ve a Ajustes > Aplicaciones > Acceso especial > Acceso a todos los archivos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Ratio is active \u2014 it will adjust/override Custom Resolution."

    const-string v2, "La proporci\u00f3n personalizada ajusta la resoluci\u00f3n personalizada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "commandline.txt contains -width/-height \u2014 it overrides Custom Resolution."

    const-string v2, "Los par\u00e1metros -width/-height de commandline.txt anulan la resoluci\u00f3n personalizada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Ratio is active & commandline.txt sets -width/-height \u2014 both override Custom Resolution."

    const-string v2, "La proporci\u00f3n personalizada y -width/-height en commandline.txt anulan la resoluci\u00f3n personalizada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch Trainer UI language."

    const-string v2, "Cambia el idioma del entrenador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top-Down View ON"

    const-string v2, "Vista cenital activada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top-Down View OFF"

    const-string v2, "Vista cenital desactivada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top-Down View unavailable"

    const-string v2, "Vista cenital no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle spawn busy"

    const-string v2, "Ya se est\u00e1 creando un veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle spawn unavailable"

    const-string v2, "No se puede crear el veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No driver seat available"

    const-string v2, "No hay asiento de conductor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invalid number"

    const-string v2, "N\u00famero no v\u00e1lido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Variation unavailable"

    const-string v2, "Variaci\u00f3n no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle initialization failed"

    const-string v2, "No se pudo inicializar el veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unknown libgtav.so fingerprint \u2014 native bridge disabled"

    const-string v2, "Huella de libgtav.so desconocida \u2014 puente nativo desactivado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disabled in Online / GWSC session (single-player offline only)"

    const-string v2, "Desactivado en Online / GWSC (solo para un jugador sin conexi\u00f3n)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disabled in Online / GWSC session (single-player only)"

    const-string v2, "Desactivado en Online / GWSC (solo para un jugador)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disabled in Online session (SP-only)"

    const-string v2, "Desactivado en l\u00ednea (solo para un jugador)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4Ext waiting for game script thread"

    const-string v2, "D4Ext espera al hilo de scripts del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4Ext execution error"

    const-string v2, "Error de ejecuci\u00f3n de D4Ext"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section12()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unknown game build fingerprint \u2014 offsets disabled safely"

    const-string v2, "Huella del juego desconocida \u2014 desplazamientos desactivados por seguridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pending fingerprint..."

    const-string v2, "Verificando huella..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search: "

    const-string v2, "Buscar: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Range: "

    const-string v2, "Rango: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Locked: "

    const-string v2, "Bloqueado: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Focus toggle failed: "

    const-string v2, "Error al cambiar el enfoque: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "EXIT GAME"

    const-string v2, "SALIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Join Channel"

    const-string v2, "Unirse al canal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Get the latest D4 Project news and updates"

    const-string v2, "\u00daltimas noticias y novedades de D4 Project"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Overlay active (Single-player)"

    const-string v2, "Panel activo (un jugador)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Personal vehicle saved"

    const-string v2, "Veh\u00edculo personal guardado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported into Personal Vehicle"

    const-string v2, "Te has trasladado a tu veh\u00edculo personal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Personal Vehicle delivered nearby"

    const-string v2, "Veh\u00edculo personal entregado cerca"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No saved Personal Vehicle found (use Remember Vehicle first)"

    const-string v2, "Sin veh\u00edculo personal guardado. Usa Recordar veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saved vehicle model is unavailable"

    const-string v2, "Modelo guardado no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cannot access Personal Vehicle right now"

    const-string v2, "Veh\u00edculo personal no disponible ahora"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawning vehicle: "

    const-string v2, "Creando veh\u00edculo: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom Resolution adjusted to "

    const-string v2, "Resoluci\u00f3n ajustada a "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Folder cannot be created or is not writable: "

    const-string v2, "No se puede crear la carpeta ni escribir en ella: "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Animation Add-On"

    const-string v2, "Animaciones Add-On"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage Animation List"

    const-string v2, "Gestionar animaciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-detect & play custom add-on animation packs (.ycd)."

    const-string v2, "Detecta y reproduce paquetes de animaciones add-on (.ycd)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Animation Style"

    const-string v2, "Modo de animaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Controls playback mode for clip animations (Full Body Loop / Upper Body Walk / Play Once)."

    const-string v2, "Controla c\u00f3mo se reproducen las animaciones (bucle completo, parte superior o una vez)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loop (Full Body)"

    const-string v2, "Bucle (cuerpo completo)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Upper Body (Walk)"

    const-string v2, "Parte superior (caminar)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play Once"

    const-string v2, "Reproducir una vez"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Animation stopped"

    const-string v2, "Animaci\u00f3n detenida"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add-on animation not mounted in game (check dlclist.xml / mods)"

    const-string v2, "Animaci\u00f3n add-on no montada en el juego (revisa dlclist.xml / mods)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player unavailable"

    const-string v2, "Jugador no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scanning add-on animations..."

    const-string v2, "Escaneando animaciones add-on..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add or remove custom add-on animations."

    const-string v2, "A\u00f1ade o elimina animaciones add-on personalizadas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "animations"

    const-string v2, "animaciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DANCE & PARTY"

    const-string v2, "BAILE Y FIESTA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "EMOTES & GESTURES"

    const-string v2, "GESTOS Y EMOTES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FITNESS & SPORTS"

    const-string v2, "DEPORTE Y FITNESS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CHILL & LIFESTYLE"

    const-string v2, "RELAX Y ESTILO DE VIDA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WORK & ROLEPLAY"

    const-string v2, "TRABAJO Y ROLEPLAY"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ACTION & DRAMATIC"

    const-string v2, "ACCI\u00d3N Y DRAMA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Club Dance 1"

    const-string v2, "Baile de club 1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Club Dance 2"

    const-string v2, "Baile de club 2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Silly Dance"

    const-string v2, "Baile divertido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DJ Mix"

    const-string v2, "Mezcla de DJ"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Air Guitar"

    const-string v2, "Guitarra invisible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Air Synth"

    const-string v2, "Teclado invisible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cheering"

    const-string v2, "Animar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clap & Watch"

    const-string v2, "Aplaudir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Salute"

    const-string v2, "Saludo militar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wave Hello"

    const-string v2, "Saludar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Thumbs Up"

    const-string v2, "Pulgar arriba"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Peace Sign"

    const-string v2, "Se\u00f1al de paz"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Facepalm"

    const-string v2, "Mano en la cara"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slow Clap"

    const-string v2, "Aplauso lento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jazz Hands"

    const-string v2, "Manos de jazz"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Way"

    const-string v2, "Negar con la cabeza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Knuckle Crunch"

    const-string v2, "Crujir nudillos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Middle Finger"

    const-string v2, "Peineta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Chicken Taunt"

    const-string v2, "Burla de pollo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blow Kiss"

    const-string v2, "Lanzar beso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bro Love"

    const-string v2, "Saludo de colega"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freakout"

    const-string v2, "Ataque de p\u00e1nico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flex Muscles"

    const-string v2, "Sacar m\u00fasculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jog in Place"

    const-string v2, "Trotar en el sitio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stretching"

    const-string v2, "Estiramientos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shadow Boxing"

    const-string v2, "Boxeo de sombra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Karate Chops"

    const-string v2, "Golpes de k\u00e1rate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drink Beer"

    const-string v2, "Beber cerveza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smoke Joint"

    const-string v2, "Fumar porro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Text on Phone"

    const-string v2, "Escribir en el m\u00f3vil"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Record Video"

    const-string v2, "Grabar v\u00eddeo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunbathe (Back)"

    const-string v2, "Tomar el sol (espalda)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sit on Ground"

    const-string v2, "Sentarse en el suelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sit Relaxed"

    const-string v2, "Sentarse relajado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lean Wall"

    const-string v2, "Apoyarse"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cross Arms"

    const-string v2, "Cruzar los brazos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Street Hangout"

    const-string v2, "Pasar el rato"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Posing Idle"

    const-string v2, "Posar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fishing"

    const-string v2, "Pescar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sleep / Slumped"

    const-string v2, "Dormir / tirado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sit Drunk"

    const-string v2, "Sentarse borracho"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cop Idle"

    const-string v2, "Postura de polic\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flashlight Patrol"

    const-string v2, "Patrulla con linterna"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Check Map"

    const-string v2, "Mirar el mapa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hold Clipboard"

    const-string v2, "Sostener portapapeles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hammering"

    const-string v2, "Martillar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jackhammer Drill"

    const-string v2, "Taladro neum\u00e1tico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Leaf Blower"

    const-string v2, "Soplador de hojas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sweep Broom"

    const-string v2, "Barrer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clean Window"

    const-string v2, "Limpiar ventana"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Car Mechanic"

    const-string v2, "Mec\u00e1nico de coches"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Medic Kneel"

    const-string v2, "M\u00e9dico arrodillado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CPR / Tend Medic"

    const-string v2, "Reanimaci\u00f3n RCP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hands Up"

    const-string v2, "Manos arriba"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Surrender Kneel"

    const-string v2, "Rendirse de rodillas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scared Cower"

    const-string v2, "Encogerse de miedo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Think / Ponder"

    const-string v2, "Pensar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fake Death"

    const-string v2, "Fingir muerte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Inspect Ground"

    const-string v2, "Inspeccionar el suelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section2()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invincibility (Looped)"

    const-string v2, "Invencibilidad continua"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invisibility"

    const-string v2, "Invisibilidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Keep Engine & Lights On"

    const-string v2, "Mantener motor y luces"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Kill Engine"

    const-string v2, "Apagar motor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Label Color (D4T)"

    const-string v2, "Color del texto (D4T)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Landscape Side"

    const-string v2, "Lado horizontal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lester\'s House"

    const-string v2, "Casa de Lester"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos International Airport"

    const-string v2, "Aeropuerto de Los Santos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage Entity Database"

    const-string v2, "Gestionar entidades"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Manage Saved Files"

    const-string v2, "Gestionar archivos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Maze Bank Tower Roof"

    const-string v2, "Azotea del Maze Bank"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Sounds"

    const-string v2, "Sonidos del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menu Structure"

    const-string v2, "Estructura del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael (Story)"

    const-string v2, "Michael (historia)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael\'s House"

    const-string v2, "Casa de Michael"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Minute"

    const-string v2, "Minuto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mission Objective"

    const-string v2, "Objetivo de misi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mount Chiliad Summit"

    const-string v2, "Cima del monte Chiliad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mountain Lion"

    const-string v2, "Puma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Movement Speed (Alt)"

    const-string v2, "Velocidad de movimiento (alt.)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Network & Telemetry"

    const-string v2, "Red y telemetr\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Never Wanted"

    const-string v2, "Sin b\u00fasqueda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Gravity"

    const-string v2, "Sin gravedad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No Ragdoll"

    const-string v2, "Sin ca\u00eddas f\u00edsicas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Noise Level"

    const-string v2, "Nivel de ruido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ocean Wave Strength"

    const-string v2, "Fuerza de las olas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Option Text"

    const-string v2, "Texto de opciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pacific Standard Bank"

    const-string v2, "Banco Pacific Standard"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Paleto Bay"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Panel Background"

    const-string v2, "Fondo del panel"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pause Clock Time"

    const-string v2, "Pausar reloj"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play Guitar"

    const-string v2, "Tocar la guitarra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Police Officer"

    const-string v2, "Polic\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Portrait Layout"

    const-string v2, "Dise\u00f1o vertical"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Product"

    const-string v2, "Producto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Push-Ups"

    const-string v2, "Flexiones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Race Boost On Horn"

    const-string v2, "Turbo con el claxon"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rain Puddles Multiplier"

    const-string v2, "Cantidad de charcos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rainbow Mode"

    const-string v2, "Modo arco\u00edris"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Components"

    const-string v2, "Componentes aleatorios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Vehicle"

    const-string v2, "Veh\u00edculo aleatorio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Randomize Ped Variation"

    const-string v2, "Variaci\u00f3n aleatoria del personaje"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rapid Fire"

    const-string v2, "Fuego r\u00e1pido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ready To Go (Landmarks)"

    const-string v2, "Destinos predefinidos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rectangle Draw Tool (Mouse) [DEV]"

    const-string v2, "Dibujar rect\u00e1ngulo (rat\u00f3n) [DEV]"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reduce Animations"

    const-string v2, "Reducir animaciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refill Health When In Cover"

    const-string v2, "Curar al cubrirse"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Remember Vehicle"

    const-string v2, "Recordar veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Replenish Player"

    const-string v2, "Restaurar jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset All Settings & Toggles"

    const-string v2, "Restablecer ajustes y opciones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset Theme To Defaults"

    const-string v2, "Restablecer tema"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset Weather"

    const-string v2, "Restablecer clima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restricted Area Access"

    const-string v2, "Acceso a zonas restringidas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Row Highlight Style"

    const-string v2, "Estilo de selecci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SWAT Operative"

    const-string v2, "Agente SWAT"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sandy Shores Airfield"

    const-string v2, "Aer\u00f3dromo de Sandy Shores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Seatbelt"

    const-string v2, "Cintur\u00f3n de seguridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected Highlight (End)"

    const-string v2, "Resaltado (fin)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected Highlight (Start)"

    const-string v2, "Resaltado (inicio)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected Row Text"

    const-string v2, "Texto seleccionado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Session & Online Guard"

    const-string v2, "Protecci\u00f3n de sesi\u00f3n y red"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set on Fire"

    const-string v2, "Prender fuego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Show Unavailable Features"

    const-string v2, "Mostrar funciones no disponibles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Simple Blackout Mode"

    const-string v2, "Apag\u00f3n simple"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sit-Ups"

    const-string v2, "Abdominales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slam It (Increase downforce.)"

    const-string v2, "Bajar suspensi\u00f3n (m\u00e1s carga)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slidy Tyres"

    const-string v2, "Neum\u00e1ticos deslizantes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smoking"

    const-string v2, "Fumar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snap To Screen Edge"

    const-string v2, "Ajustar al borde"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snow On Terrain"

    const-string v2, "Nieve en el suelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snow On Terrain: ON"

    const-string v2, "Nieve activada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snow On Terrain: OFF"

    const-string v2, "Nieve desactivada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Dynamic Objects"

    const-string v2, "Crear objetos din\u00e1micos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Entity Into World"

    const-string v2, "Crear entidad en el mundo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Invincible"

    const-string v2, "Crear invencible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Invincible Entities"

    const-string v2, "Crear entidades invencibles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Persistent"

    const-string v2, "Crear persistente"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Pre-Upgraded"

    const-string v2, "Crear con mejoras"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Random Vehicle"

    const-string v2, "Crear veh\u00edculo aleatorio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Still Peds (Block Fleeing)"

    const-string v2, "Crear peatones inm\u00f3viles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speed Unit"

    const-string v2, "Unidad de velocidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speedo"

    const-string v2, "Veloc\u00edmetro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speedometer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speedometer Position"

    const-string v2, "Posici\u00f3n del veloc\u00edmetro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speed Number Color"

    const-string v2, "Color de velocidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Speed Unit Color"

    const-string v2, "Color de unidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Nitro / NOS"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Boost Level"

    const-string v2, "Nivel de turbo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NOS Color"

    const-string v2, "Color del NOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Nitro Controls"

    const-string v2, "Controles de nitro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad Nitro Button"

    const-string v2, "Bot\u00f3n de nitro del mando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Indicator Position"

    const-string v2, "Posici\u00f3n del indicador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hold Toggle"

    const-string v2, "Mantener pulsado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Touch Toggle"

    const-string v2, "Pulsar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "1 STREET"

    const-string v2, "1 CALLE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "2 RACE"

    const-string v2, "2 CARRERA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "3 OVERDRIVE"

    const-string v2, "3 TURBO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "4 HYPER"

    const-string v2, "4 HIPER"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "5 EXTREME"

    const-string v2, "5 EXTREMO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad Up"

    const-string v2, "Cruceta arriba"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad Down"

    const-string v2, "Cruceta abajo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NITROUS & PANELS"

    const-string v2, "NITRO Y PANELES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TP Here (FreeCam) / Flip (Fly)"

    const-string v2, "Ir aqu\u00ed (c\u00e1mara) / Girar (vuelo)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fire Nitrous (While Driving)"

    const-string v2, "Usar nitro al conducir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Doors, Add-On & Color Panels"

    const-string v2, "Puertas, extras y colores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard, Color Studio & Input dialogs; LB/RB switches tabs."

    const-string v2, "Navega por puertas, coches y armas a\u00f1adidos, guardaespaldas, colores y cuadros de entrada. LB/RB cambia de pesta\u00f1a."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Level Rotation / Carry Distance"

    const-string v2, "Nivelar / Distancia de carga"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "R3 / R3 + D-Pad"

    const-string v2, "R3 / R3 + cruceta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap R3 to level pitch & roll upright; hold R3 + D-Pad Up/Down to push further or pull closer."

    const-string v2, "Pulsa R3 para nivelar. Mant\u00e9n R3 y usa la cruceta arriba o abajo para alejar o acercar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drop / Delete Entity"

    const-string v2, "Soltar o eliminar entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "L3 (Configurable)"

    const-string v2, "L3 (configurable)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spooner Mode"

    const-string v2, "Modo Spooner"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stop Animation"

    const-string v2, "Detener animaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Super Jump"

    const-string v2, "Supersalto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Super Run"

    const-string v2, "Supervelocidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SuprKar Mode"

    const-string v2, "Modo SuprKar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sweat Level"

    const-string v2, "Sudor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap Outside To Close"

    const-string v2, "Tocar fuera para cerrar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Target Build Fingerprint"

    const-string v2, "Huella de la versi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Gun"

    const-string v2, "Pistola de teletransporte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Into Closest Vehicle"

    const-string v2, "Entrar al veh\u00edculo m\u00e1s cercano"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Into Personal Vehicle"

    const-string v2, "Entrar al veh\u00edculo personal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Theme Import / Export [Android]"

    const-string v2, "Importar o exportar tema [Android]"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time Settings"

    const-string v2, "Ajustes de tiempo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Neons"

    const-string v2, "Alternar neones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle OFF Color"

    const-string v2, "Color desactivado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle ON Color"

    const-string v2, "Color activado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top-Down View"

    const-string v2, "Vista cenital"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tow Mode (ALPHA)"

    const-string v2, "Remolque (alfa)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trevor (Story)"

    const-string v2, "Trevor (historia)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trevor\'s Trailer"

    const-string v2, "Caravana de Trevor"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turn All Off"

    const-string v2, "Desactivar todo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "UI Scale"

    const-string v2, "Escala de interfaz"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unlimited Special Ability (SP)"

    const-string v2, "Habilidad especial ilimitada (SP)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vanilla Unicorn (Interior)"

    const-string v2, "Vanilla Unicorn (interior)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Fireworks"

    const-string v2, "Fuegos artificiales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Flares"

    const-string v2, "Bengalas del veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Jump"

    const-string v2, "Salto del veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Minigun"

    const-string v2, "Minigun del veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Rockets (RPG)"

    const-string v2, "Cohetes del veh\u00edculo (RPG)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Snowballs"

    const-string v2, "Bolas de nieve del veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vertical Margin"

    const-string v2, "Margen vertical"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vinewood Sign"

    const-string v2, "Cartel de Vinewood"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Walk underwater"

    const-string v2, "Caminar bajo el agua"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wanted Level"

    const-string v2, "Nivel de b\u00fasqueda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Waypoint"

    const-string v2, "Marcador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon Damage"

    const-string v2, "Da\u00f1o de armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather Type"

    const-string v2, "Tipo de clima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wind Speed"

    const-string v2, "Velocidad del viento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World Speed"

    const-string v2, "Velocidad del mundo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "X Coordinate"

    const-string v2, "Coordenada X"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Y Coordinate"

    const-string v2, "Coordenada Y"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Yoga"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Z Coordinate"

    const-string v2, "Coordenada Z"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Checking..."

    const-string v2, "Comprobando..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Class A Active"

    const-string v2, "Clase A activa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Offline / Launcher"

    const-string v2, "Sin conexi\u00f3n / Inicio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Zero Network / Local Only"

    const-string v2, "Solo local, sin red"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 TRAINER V2.6"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ammu-Nation (Downtown)"

    const-string v2, "Ammu-Nation (centro)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attach / Detach to Player"

    const-string v2, "Vincular o desvincular del jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Battle Cry"

    const-string v2, "Grito de guerra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Beeker\'s Garage (Paleto)"

    const-string v2, "Taller de Beeker (Paleto)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Binco (Vespucci)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bring Entity to Player"

    const-string v2, "Traer entidad al jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst: Alien Disintegrate"

    const-string v2, "R\u00e1faga de desintegraci\u00f3n alien\u00edgena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst: Clown Smoke"

    const-string v2, "R\u00e1faga de humo de payaso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst: Electric Sparks"

    const-string v2, "R\u00e1faga de chispas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst: Firework Star"

    const-string v2, "Estrella pirot\u00e9cnica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst: Money Rain"

    const-string v2, "Lluvia de dinero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cheer"

    const-string v2, "Animar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clone Selected Entity"

    const-string v2, "Clonar entidad seleccionada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Curse / Swear"

    const-string v2, "Maldecir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Brakes"

    const-string v2, "Cambiar frenos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Fender"

    const-string v2, "Cambiar guardabarros"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Horn"

    const-string v2, "Cambiar claxon"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Roll Cage / Frame"

    const-string v2, "Cambiar jaula o chasis"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Suspension"

    const-string v2, "Cambiar suspensi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Transmission"

    const-string v2, "Cambiar transmisi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section3()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Wheels / Rims"

    const-string v2, "Cambiar ruedas o llantas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Diamond Casino Exterior"

    const-string v2, "Exterior del Diamond Casino"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Do Push-Ups"

    const-string v2, "Hacer flexiones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Do Sit-Ups"

    const-string v2, "Hacer abdominales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Do Yoga"

    const-string v2, "Hacer yoga"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drink Coffee"

    const-string v2, "Tomar caf\u00e9"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Entity Opacity / Alpha"

    const-string v2, "Opacidad de la entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Floyd\'s Apartment"

    const-string v2, "Apartamento de Floyd"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin & Lamar Intro"

    const-string v2, "Introducci\u00f3n de Franklin y Lamar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin\'s Aunt\'s House"

    const-string v2, "Casa de la t\u00eda de Franklin"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Franklin\'s House (Vinewood)"

    const-string v2, "Casa de Franklin (Vinewood)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High Altitude Skydive (2500m)"

    const-string v2, "Salto en paraca\u00eddas (2500 m)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Insult"

    const-string v2, "Insultar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Looped Particle FX"

    const-string v2, "Part\u00edculas en bucle"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs (Airport)"

    const-string v2, "Los Santos Customs (aeropuerto)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs (Burton)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs (Harmony)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs (La Mesa)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael & Therapist"

    const-string v2, "Michael y el terapeuta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael\'s Mansion"

    const-string v2, "Mansi\u00f3n de Michael"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Paparazzi Camera"

    const-string v2, "C\u00e1mara de paparazzi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ponsonbys (Rockford Hills)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prologue: Bank Vault"

    const-string v2, "Pr\u00f3logo del banco"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Say Goodbye"

    const-string v2, "Despedirse"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Say Hello"

    const-string v2, "Saludar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Say Thanks"

    const-string v2, "Dar las gracias"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set Waypoint to Player"

    const-string v2, "Marcar posici\u00f3n del jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shocked"

    const-string v2, "Asombro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smoke Cigarette"

    const-string v2, "Fumar un cigarrillo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Chop (Dog)"

    const-string v2, "Crear a Chop (perro)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Christmas Tree"

    const-string v2, "Crear \u00e1rbol de Navidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Gold Safe"

    const-string v2, "Crear caja fuerte de oro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn SWAT Officer"

    const-string v2, "Crear agente SWAT"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Space Alien"

    const-string v2, "Crear extraterrestre"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Stunt Tube"

    const-string v2, "Crear tubo acrob\u00e1tico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stop Active Cutscene"

    const-string v2, "Detener cinem\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stop Current Scenario"

    const-string v2, "Detener escenario actual"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Suburban (Hawick)"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunbathe"

    const-string v2, "Tomar el sol"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Player to Entity"

    const-string v2, "Ir a la entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Up 50m"

    const-string v2, "Subir 50 m"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport to Ground"

    const-string v2, "Ir al suelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Entity Collision"

    const-string v2, "Alternar colisi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Entity Gravity"

    const-string v2, "Alternar gravedad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Entity Invincible"

    const-string v2, "Alternar invencibilidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Entity Invisible"

    const-string v2, "Alternar invisibilidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trevor Intro (Mr. Philips)"

    const-string v2, "Introducci\u00f3n de Trevor (Sr. Philips)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Underwater Mystery Hatch"

    const-string v2, "Escotilla submarina misteriosa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Underwater Sunken UFO"

    const-string v2, "OVNI sumergido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Use Binoculars"

    const-string v2, "Usar prism\u00e1ticos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vanilla Unicorn Office"

    const-string v2, "Oficina de Vanilla Unicorn"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Welding Torch"

    const-string v2, "Soplete"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OPEN ALL DOORS"

    const-string v2, "ABRIR PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLOSE ALL DOORS"

    const-string v2, "CERRAR PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FRONT LEFT"

    const-string v2, "DELANTERA IZQ."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FRONT RIGHT"

    const-string v2, "DELANTERA DER."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REAR LEFT"

    const-string v2, "TRASERA IZQ."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REAR RIGHT"

    const-string v2, "TRASERA DER."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HOOD"

    const-string v2, "CAP\u00d3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TRUNK"

    const-string v2, "MALETERO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DOORS"

    const-string v2, "PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PARTS"

    const-string v2, "PIEZAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DETACH MODE: OFF"

    const-string v2, "DESPRENDER DESACT."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DETACH MODE: ON"

    const-string v2, "DESPRENDER ACT."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FRONT BUMPER"

    const-string v2, "PARACHOQUES DEL."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REAR BUMPER"

    const-string v2, "PARACHOQUES TRAS."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WINDOWS DOWN"

    const-string v2, "BAJAR VENTANAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WINDOWS UP"

    const-string v2, "SUBIR VENTANAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SMASH WINDOWS"

    const-string v2, "ROMPER VENTANAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FIX WINDOWS"

    const-string v2, "REPARAR VENTANAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "POP WINDSCREEN"

    const-string v2, "QUITAR PARABRISAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CONVERTIBLE ROOF"

    const-string v2, "CAPOTA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOCK DOORS"

    const-string v2, "BLOQUEAR PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "UNLOCK DOORS"

    const-string v2, "DESBLOQUEAR PUERTAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REPAIR ALL"

    const-string v2, "REPARAR TODO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ENGINE TOGGLE"

    const-string v2, "ALTERNAR MOTOR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ENGINE: ON"

    const-string v2, "MOTOR ENCENDIDO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ENGINE: OFF"

    const-string v2, "MOTOR APAGADO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VEHICLE EXTRAS"

    const-string v2, "EXTRAS DEL VEH\u00cdCULO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HAZARD LIGHTS"

    const-string v2, "LUCES DE EMERGENCIA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter a vehicle first"

    const-string v2, "Sube a un veh\u00edculo primero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No nearby vehicle found"

    const-string v2, "No hay veh\u00edculos cerca"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turn on radio first"

    const-string v2, "Enciende la radio primero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported into closest vehicle"

    const-string v2, "Has entrado al veh\u00edculo m\u00e1s cercano"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No active waypoint set"

    const-string v2, "No hay marcador activo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No active mission objective"

    const-string v2, "No hay objetivo activo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported to map waypoint"

    const-string v2, "Has llegado al marcador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported to mission objective"

    const-string v2, "Has llegado al objetivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleported 5m forward"

    const-string v2, "Has avanzado 5 m"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns vehicles directly at the player\'s current position instead of 5m ahead (ON by default)."

    const-string v2, "Crea el veh\u00edculo en la posici\u00f3n del jugador en vez de 5 m m\u00e1s adelante. Activado por defecto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Waiting for Story Mode"

    const-string v2, "Esperando el modo Historia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Not supported on this vehicle"

    const-string v2, "Veh\u00edculo no compatible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Aim at an entity first"

    const-string v2, "Apunta primero a una entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model unavailable"

    const-string v2, "Modelo no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model not available on 1.61.1"

    const-string v2, "Modelo no disponible en 1.61.1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model not available on 1.73.0"

    const-string v2, "Modelo no disponible en 1.73.0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model not available on Safe 1.61.1"

    const-string v2, "Modelo no disponible en 1.61.1 seguro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Visual Doors & Parts Panel"

    const-string v2, "Panel de puertas y piezas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "BUMPERS & BODY PARTS"

    const-string v3, "PARACHOQUES Y CARROCER\u00cdA"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WINDOWS & EXTRAS"

    const-string v3, "VENTANAS Y EXTRAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open All Doors"

    const-string v3, "Abrir todas las puertas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Close All Doors"

    const-string v3, "Cerrar todas las puertas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Front Left Door"

    const-string v3, "Puerta delantera izq."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Front Right Door"

    const-string v3, "Puerta delantera der."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rear Left Door"

    const-string v3, "Puerta trasera izq."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rear Right Door"

    const-string v3, "Puerta trasera der."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hood"

    const-string v3, "Cap\u00f3"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trunk"

    const-string v3, "Maletero"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lock / Unlock Doors"

    const-string v3, "Bloquear o desbloquear"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Break Front Bumper"

    const-string v3, "Romper parachoques delantero"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Break Rear Bumper"

    const-string v3, "Romper parachoques trasero"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Front Left Door"

    const-string v3, "Quitar puerta delantera izq."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Front Right Door"

    const-string v3, "Quitar puerta delantera der."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Rear Left Door"

    const-string v3, "Quitar puerta trasera izq."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Rear Right Door"

    const-string v3, "Quitar puerta trasera der."

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Hood"

    const-string v3, "Quitar cap\u00f3"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach Trunk"

    const-string v3, "Quitar maletero"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Convertible Roof"

    const-string v3, "Capota"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Vehicle Engine"

    const-string v3, "Encender o apagar motor"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repair & Restore All Parts"

    const-string v3, "Restaurar todas las piezas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Roll Down All Windows"

    const-string v3, "Bajar todas las ventanas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Roll Up All Windows"

    const-string v3, "Subir todas las ventanas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smash All Windows"

    const-string v3, "Romper todas las ventanas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fix All Windows"

    const-string v3, "Reparar todas las ventanas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pop Out Windscreen"

    const-string v3, "Quitar parabrisas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 1"

    const-string v3, "Alternar extra 1"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 2"

    const-string v3, "Alternar extra 2"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 3"

    const-string v3, "Alternar extra 3"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 4"

    const-string v3, "Alternar extra 4"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 5"

    const-string v3, "Alternar extra 5"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Extra 6"

    const-string v3, "Alternar extra 6"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Opened All Doors"

    const-string v3, "Puertas abiertas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Closed All Doors"

    const-string v3, "Puertas cerradas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Front Bumper Detached"

    const-string v3, "Parachoques delantero retirado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rear Bumper Detached"

    const-string v3, "Parachoques trasero retirado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Repaired"

    const-string v3, "Veh\u00edculo reparado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Windows Rolled Down"

    const-string v3, "Ventanas bajadas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Windows Rolled Up"

    const-string v3, "Ventanas subidas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Windows Smashed"

    const-string v3, "Ventanas rotas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Windows Fixed"

    const-string v3, "Ventanas reparadas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Windscreen Popped"

    const-string v3, "Parabrisas retirado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WORLD ACTIONS"

    const-string v3, "ACCIONES DEL MUNDO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CONTINUOUS MODES"

    const-string v3, "MODOS CONTINUOS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear Traffic & Peds"

    const-string v3, "Despejar tr\u00e1fico y peatones"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launch Fireworks Burst"

    const-string v3, "Lanzar fuegos artificiales"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drop Meteor Strike"

    const-string v3, "Lanzar meteorito"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bounce Nearby Vehicles"

    const-string v3, "Hacer saltar veh\u00edculos cercanos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuous Fireworks"

    const-string v3, "Fuegos artificiales continuos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuous Meteors"

    const-string v3, "Meteoritos continuos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jump-Around Mode"

    const-string v3, "Modo saltos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Eliminated Nearby Enemies"

    const-string v3, "Enemigos cercanos eliminados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Exploded Nearby Vehicles"

    const-string v3, "Veh\u00edculos cercanos destruidos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Area Cleared"

    const-string v3, "Zona despejada"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fireworks Launched"

    const-string v3, "Fuegos artificiales lanzados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Meteor Strike Triggered"

    const-string v3, "Impacto de meteorito"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bounced Nearby Vehicles"

    const-string v3, "Veh\u00edculos lanzados al aire"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PLAYER EXTRAS"

    const-string v3, "EXTRAS DEL JUGADOR"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "QUICK WARDROBE"

    const-string v3, "VESTUARIO R\u00c1PIDO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WEAPON EXTRAS"

    const-string v3, "EXTRAS DE ARMAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SPOONER TOUCH CONTROLS"

    const-string v3, "CONTROLES T\u00c1CTILES DE SPOONER"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MISC & CAMERA EXTRAS"

    const-string v3, "C\u00c1MARA Y OTROS EXTRAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PAINT & WHEELS"

    const-string v3, "PINTURA Y RUEDAS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TIME CONTROLS"

    const-string v3, "CONTROL DEL TIEMPO"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "QUICK TELEPORTS & LOCATIONS"

    const-string v3, "DESTINOS R\u00c1PIDOS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "QUICK SPAWN PROPS & ACTORS"

    const-string v3, "CREAR OBJETOS Y ACTORES"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turbo Tuning"

    const-string v3, "Ajuste de turbo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Xenon Headlights"

    const-string v3, "Faros de xen\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Max Upgrades Applied"

    const-string v3, "Mejoras m\u00e1ximas aplicadas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Cloned"

    const-string v3, "Veh\u00edculo clonado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Flipped Upright"

    const-string v3, "Veh\u00edculo enderezado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All Tyres Burst"

    const-string v3, "Neum\u00e1ticos reventados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All Tyres Fixed"

    const-string v3, "Neum\u00e1ticos reparados"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "All Extra Toggles Reset"

    const-string v3, "Extras restablecidos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset All Extra Toggles"

    const-string v3, "Restablecer extras"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn at Player Position"

    const-string v3, "Crear en tu posici\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Make Vehicle Saveable (Garage)"

    const-string v3, "Permitir guardar en garaje"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle ready to save in garage"

    const-string v3, "Veh\u00edculo listo para guardar"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Doors & Parts Panel"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open visual Vehicle Doors & Parts controller."

    const-string v2, "Abre el panel de puertas y piezas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Full LSC upgrades, spoilers, bumpers, neons, paint, tint & plates."

    const-string v2, "Mejoras de LSC, alerones, parachoques, neones, pintura, cristales y matr\u00edculas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section4()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bulletproof"

    const-string v2, "Antibalas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fireproof"

    const-string v2, "Ign\u00edfugo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Explosion-Proof"

    const-string v2, "Antiexplosiones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Collision-Proof"

    const-string v2, "Contra colisiones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Melee-Proof"

    const-string v2, "Contra golpes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drown-Proof"

    const-string v2, "Contra ahogamiento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Headshot Proof"

    const-string v2, "Contra disparos a la cabeza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tiny Player"

    const-string v2, "Jugador diminuto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze Player Position"

    const-string v2, "Fijar posici\u00f3n del jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scuba & Infinite Breath"

    const-string v2, "Buceo y aire infinito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fast Health Recharge"

    const-string v2, "Recuperaci\u00f3n r\u00e1pida"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Superman Flight Mode"

    const-string v2, "Vuelo de superh\u00e9roe"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wetness Level"

    const-string v2, "Humedad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give Parachute & Reserve"

    const-string v2, "Dar paraca\u00eddas y reserva"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refill Health & Armor"

    const-string v2, "Recuperar salud y blindaje"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Secondary Paint"

    const-string v2, "Pintura secundaria"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pearlescent Tint"

    const-string v2, "Tono perlado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wheel Rim Color"

    const-string v2, "Color de llantas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Paint Finish"

    const-string v2, "Acabado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom RGB Paint"

    const-string v2, "Pintura RGB personalizada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tyre Smoke Color"

    const-string v2, "Humo de neum\u00e1ticos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Headlights Mode"

    const-string v2, "Modo de faros"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plate Text Preset"

    const-string v2, "Texto de matr\u00edcula"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Dirt Level"

    const-string v2, "Suciedad del veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Instant Nitro Boost"

    const-string v2, "Nitro instant\u00e1neo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Instant Full Brake"

    const-string v2, "Frenar en seco"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Rocket Boost"

    const-string v2, "Propulsi\u00f3n infinita"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rainbow Neon Underglow"

    const-string v2, "Ne\u00f3n arco\u00edris"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drift / Low Grip Mode"

    const-string v2, "Modo derrape"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Heavy Armor & Strong Axles"

    const-string v2, "Blindaje pesado y ejes fuertes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch Vehicle Seat"

    const-string v2, "Cambiar asiento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Trigger Vehicle Alarm"

    const-string v2, "Activar alarma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggerbot (Auto-Aim Fire)"

    const-string v2, "Disparo al apuntar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bullet Swap (Projectile Gun)"

    const-string v2, "Cambiar proyectil"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ped & Animal Shooter Gun"

    const-string v2, "Lanzador de personas y animales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TriggerFX Impact Gun"

    const-string v2, "Pistola de efectos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Force Launch Gun"

    const-string v2, "Pistola de impulso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Soul-Switch Gun (SP)"

    const-string v2, "Cambiar de cuerpo (SP)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Reserve Ammo"

    const-string v2, "Munici\u00f3n de reserva infinita"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invisible Weapon"

    const-string v2, "Arma invisible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pause In-Game Clock"

    const-string v2, "Pausar reloj del juego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sync With System Time"

    const-string v2, "Sincronizar con el sistema"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World Speed (Slow-Motion)"

    const-string v2, "C\u00e1mara lenta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Traffic Density"

    const-string v2, "Densidad de tr\u00e1fico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pedestrian Density"

    const-string v2, "Densidad de peatones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hide Full HUD & Radar"

    const-string v2, "Ocultar HUD y radar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Expanded Big Minimap"

    const-string v2, "Minimapa ampliado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Camera View Mode"

    const-string v2, "Vista de c\u00e1mara"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cinematic Camera"

    const-string v2, "C\u00e1mara cinematogr\u00e1fica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stop Camera Shake"

    const-string v2, "Estabilizar c\u00e1mara"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Max Upgrade Vehicle"

    const-string v2, "Mejorar al m\u00e1ximo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Spoiler"

    const-string v2, "Cambiar aler\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Front Bumper"

    const-string v2, "Cambiar parachoques del."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Rear Bumper"

    const-string v2, "Cambiar parachoques tras."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Side Skirts"

    const-string v2, "Cambiar faldones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Exhaust"

    const-string v2, "Cambiar escape"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Grille"

    const-string v2, "Cambiar rejilla"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Hood"

    const-string v2, "Cambiar cap\u00f3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Roof"

    const-string v2, "Cambiar techo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Livery"

    const-string v2, "Cambiar dise\u00f1o"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Turbo"

    const-string v2, "Alternar turbo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggle Xenon Headlights"

    const-string v2, "Alternar xen\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Xenon Color"

    const-string v2, "Color de xen\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Window Tint"

    const-string v2, "Tintado de cristales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Primary Paint"

    const-string v2, "Pintura principal"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Neon Underglow"

    const-string v2, "Neones inferiores"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wheel Type"

    const-string v2, "Tipo de rueda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bulletproof Tyres"

    const-string v2, "Neum\u00e1ticos antibalas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plate Style"

    const-string v2, "Estilo de matr\u00edcula"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clone Vehicle"

    const-string v2, "Clonar veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flip Upright"

    const-string v2, "Enderezar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Interior Light"

    const-string v2, "Luz interior"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Siren"

    const-string v2, "Sirena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Turn Signals"

    const-string v2, "Intermitentes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Burst All Tyres"

    const-string v2, "Reventar neum\u00e1ticos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fix All Tyres"

    const-string v2, "Reparar neum\u00e1ticos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Torque Multiplier"

    const-string v2, "Multiplicador de par"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top Speed Boost"

    const-string v2, "Velocidad m\u00e1xima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Fly (Touch Controls)"

    const-string v2, "Veh\u00edculo volador (t\u00e1ctil)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FreeCam (Touch Controls)"

    const-string v2, "C\u00e1mara libre (t\u00e1ctil)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No-Clip Air Walk (Touch Controls)"

    const-string v2, "Caminar por el aire (t\u00e1ctil)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player Mood"

    const-string v2, "Estado de \u00e1nimo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Walking Style"

    const-string v2, "Forma de andar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Night Vision"

    const-string v2, "Visi\u00f3n nocturna"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Thermal Vision"

    const-string v2, "Visi\u00f3n t\u00e9rmica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Screen Filter (Timecycle)"

    const-string v2, "Filtro de pantalla"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hair / Head"

    const-string v2, "Pelo / Cabeza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Torso / Arms"

    const-string v2, "Torso / Brazos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Legs / Pants"

    const-string v2, "Piernas / Pantal\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoes"

    const-string v2, "Calzado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tops / Jacket"

    const-string v2, "Camiseta / Chaqueta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hat"

    const-string v2, "Sombrero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Glasses"

    const-string v2, "Gafas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Hair / Head"

    const-string v2, "Cambiar pelo o cabeza"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Torso / Arms"

    const-string v2, "Cambiar torso o brazos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Legs / Pants"

    const-string v2, "Cambiar piernas o pantal\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Shoes"

    const-string v2, "Cambiar calzado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Tops / Jacket"

    const-string v2, "Cambiar camiseta o chaqueta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Hat"

    const-string v2, "Cambiar sombrero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycle Glasses"

    const-string v2, "Cambiar gafas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Randomize Outfit"

    const-string v2, "Atuendo aleatorio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset Default Outfit"

    const-string v2, "Restaurar atuendo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clean & Dry Player"

    const-string v2, "Limpiar y secar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ghost Rider Mode"

    const-string v2, "Modo motorista fantasma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Super Swim"

    const-string v2, "Supernataci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ragdoll Now"

    const-string v2, "Caer ahora"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Suicide"

    const-string v2, "Suicidio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add $100,000 Cash (SP)"

    const-string v2, "A\u00f1adir $100 000 (SP)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add $1,000,000 Cash (SP)"

    const-string v2, "A\u00f1adir $1 000 000 (SP)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gravity Gun (Touch HUD)"

    const-string v2, "Pistola de gravedad (t\u00e1ctil)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Forge Gun (Touch HUD)"

    const-string v2, "Pistola Forge (t\u00e1ctil)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Magnet Gun"

    const-string v2, "Pistola magn\u00e9tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Shooter Gun"

    const-string v2, "Lanzador de veh\u00edculos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ped Revival Gun"

    const-string v2, "Pistola de reanimaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Kaboom Impact Gun"

    const-string v2, "Pistola explosiva"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "One-Hit Kill"

    const-string v2, "Matar de un golpe"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Kill Nearby Enemies"

    const-string v2, "Eliminar enemigos cercanos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Remove All Weapons"

    const-string v3, "Quitar todas las armas"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon Tint"

    const-string v3, "Color del arma"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attach All Weapon Mods"

    const-string v3, "Instalar todos los accesorios"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spooner Touch Controller"

    const-string v3, "Control t\u00e1ctil de Spooner"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spooner Mode (FreeCam)"

    const-string v3, "Spooner (c\u00e1mara libre)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Stunt Ramp"

    const-string v3, "Crear rampa"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Shipping Container"

    const-string v3, "Crear contenedor"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Explosive Barrel"

    const-string v3, "Crear barril explosivo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn Alien UFO"

    const-string v3, "Crear OVNI"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select Entity In Front"

    const-string v3, "Elegir entidad de enfrente"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze / Unfreeze Entity"

    const-string v3, "Inmovilizar o liberar"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drop Entity to Ground"

    const-string v3, "Soltar en el suelo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete Selected Entity"

    const-string v3, "Borrar selecci\u00f3n"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Delete All Spawned"

    const-string v3, "Borrar todo lo creado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "North Yankton"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "USS Luxington Carrier"

    const-string v3, "Portaaviones USS Luxington"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Super Yacht"

    const-string v3, "Superyate"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cluckin\' Bell Factory"

    const-string v3, "F\u00e1brica de Cluckin\' Bell"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vangelico Jewelry Store"

    const-string v3, "Joyer\u00eda Vangelico"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pillbox Hill Hospital"

    const-string v3, "Hospital de Pillbox Hill"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Coroner Morgue"

    const-string v3, "Morgue"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lifeinvader Office"

    const-string v3, "Oficina de Lifeinvader"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cargo Ship"

    const-string v3, "Buque de carga"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cloud Hat Style"

    const-string v3, "Tipo de nubes"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "EMP Blackout Mode"

    const-string v3, "Apag\u00f3n por PEM"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pedestrian Riot Mode"

    const-string v3, "Disturbios"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze Nearby Peds"

    const-string v3, "Inmovilizar peatones cercanos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Kill Nearby Enemies"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Explode Nearby Vehicles"

    const-string v2, "Explotar veh\u00edculos cercanos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fireworks Show"

    const-string v2, "Espect\u00e1culo pirot\u00e9cnico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Meteor Shower"

    const-string v2, "Lluvia de meteoritos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jump-Around Vehicles"

    const-string v2, "Veh\u00edculos saltarines"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mobile Radio"

    const-string v2, "Radio port\u00e1til"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Skip Radio Track"

    const-string v2, "Saltar canci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hide Radar / Minimap"

    const-string v2, "Ocultar radar y mapa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stop Cutscene"

    const-string v2, "Detener cinem\u00e1tica"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fake Wanted Level"

    const-string v2, "B\u00fasqueda simulada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Live Aspect Ratio"

    const-string v2, "Proporci\u00f3n en vivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FREECAM"

    const-string v2, "C\u00c1MARA LIBRE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NO-CLIP"

    const-string v2, "SIN COLISI\u00d3N"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VEH FLY"

    const-string v2, "VUELO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SPOONER"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAVITY GUN"

    const-string v2, "GRAVEDAD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FORGE GUN"

    const-string v2, "FORGE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FLY"

    const-string v2, "VOLAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "STEER"

    const-string v2, "GIRAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MOVE"

    const-string v2, "MOVER"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOOK"

    const-string v2, "MIRAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ROTATE"

    const-string v2, "ROTAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "UP"

    const-string v2, "SUBIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DOWN"

    const-string v2, "BAJAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "NEAR"

    const-string v2, "CERCA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FAR"

    const-string v2, "LEJOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TP HERE"

    const-string v2, "IR AQU\u00cd"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAB"

    const-string v2, "AGARRAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAB / CARRY"

    const-string v2, "AGARRAR / LLEVAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CAM"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OBJ"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MENU"

    const-string v2, "MEN\u00da"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Swipe screen to look"

    const-string v2, "Desliza para mirar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAB / DROP"

    const-string v2, "AGARRAR / SOLTAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PICK / DROP"

    const-string v2, "TOMAR / SOLTAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "THROW"

    const-string v2, "LANZAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section5()V
    .locals 7

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SNAP"

    const-string v2, "AJUSTAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOCK"

    const-string v2, "FIJAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DEL"

    const-string v3, "BORRAR"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LAUNCH"

    const-string v3, "LANZAR"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PULL"

    const-string v3, "ATRAER"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PUSH"

    const-string v3, "EMPUJAR"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FREEZE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DROP"

    const-string v2, "SOLTAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CLONE"

    const-string v2, "CLONAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FLIP"

    const-string v2, "GIRAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "EXIT"

    const-string v2, "SALIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MENU NAVIGATION"

    const-string v2, "NAVEGACI\u00d3N"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FREECAM / NO-CLIP / VEH FLY"

    const-string v2, "C\u00c1MARA / SIN COLISI\u00d3N / VUELO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "OBJECT SPOONER"

    const-string v2, "EDITOR DE OBJETOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GRAVITY GUN & FORGE GUN"

    const-string v2, "GRAVEDAD Y FORGE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open / Close Menu"

    const-string v2, "Abrir o cerrar men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Move Selection"

    const-string v2, "Mover selecci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select / Toggle"

    const-string v2, "Elegir o alternar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Back / Close"

    const-string v2, "Atr\u00e1s o cerrar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch Category Tabs"

    const-string v2, "Cambiar pesta\u00f1a"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fast Scroll (5 Rows)"

    const-string v2, "Desplazar 5 filas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pin / Unpin Favourite"

    const-string v2, "A\u00f1adir o quitar favorito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Peek Through Overlay"

    const-string v2, "Ver a trav\u00e9s del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Move / Fly Direction"

    const-string v2, "Moverse o volar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Look / Pitch & Yaw"

    const-string v2, "Mirar e inclinar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ascend / Descend"

    const-string v2, "Subir o bajar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slower / Faster Speed"

    const-string v2, "M\u00e1s lento o r\u00e1pido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Here (FreeCam)"

    const-string v2, "Ir aqu\u00ed (c\u00e1mara libre)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Exit Active Mode"

    const-string v2, "Salir del modo activo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch Cam / Object Mode"

    const-string v2, "Alternar c\u00e1mara y objeto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switches between flying Spooner FreeCam (CAM) and precision entity movement (OBJ)."

    const-string v2, "Cambia entre c\u00e1mara libre (CAM) y movimiento preciso (OBJ)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grabs/carries aimed entity in CAM mode or selects entity in OBJ mode."

    const-string v2, "En CAM agarra lo que apuntas. En OBJ lo selecciona."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach camera and explore freely: swipe screen to look + touch Move/Altitude/TP controls."

    const-string v2, "Explora con la c\u00e1mara libre. Desliza para mirar y usa los controles de movimiento, altura y destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Menyoo-style Spooner FreeCam with crosshair: swipe screen to look, grab/carry, switch CAM/OBJ, clone, lock & delete."

    const-string v2, "C\u00e1mara libre de Spooner con mira. Desliza para mirar, agarra, alterna CAM/OBJ, clona, fija y elimina."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grab / Select Entity"

    const-string v2, "Agarrar o seleccionar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Move / Rotate Entity"

    const-string v2, "Mover o rotar entidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Roll Left / Right"

    const-string v2, "Inclinar a ambos lados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clone / Lock Freeze"

    const-string v2, "Clonar o inmovilizar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grab / Pick / Drop"

    const-string v2, "Agarrar, tomar o soltar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Throw (Grav) / Snap (Forge)"

    const-string v2, "Lanzar (Grav) o ajustar (Forge)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freeze in Mid-Air (Forge)"

    const-string v2, "Fijar en el aire (Forge)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Push Further / Pull Closer"

    const-string v2, "Alejar o acercar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rotate Held Entity (Forge)"

    const-string v2, "Girar entidad (Forge)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad Trigger Set"

    const-string v2, "Atajos del mando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad Support"

    const-string v2, "Usar mando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open / Close Menu Trigger"

    const-string v2, "Atajo para abrir y cerrar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Function Trigger Slots (1-8)"

    const-string v2, "Atajos de funciones (1\u20138)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Block Game Input in Menu"

    const-string v2, "Bloquear juego en el men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Left Stick Menu Navigation"

    const-string v2, "Navegar con palanca izq."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad FreeCam / Fly / Spooner"

    const-string v2, "C\u00e1mara, vuelo y Spooner"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset Gamepad Trigger Defaults"

    const-string v2, "Restablecer atajos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad triggers reset to defaults"

    const-string v2, "Atajos restaurados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Same input as Open/Close Menu trigger"

    const-string v2, "Coincide con el atajo del men\u00fa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Note: LB + D-Pad conflicts with GTA V Weapon Wheel"

    const-string v2, "LB + cruceta interfiere con la rueda de armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pinned to Favourites"

    const-string v2, "A\u00f1adido a favoritos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Removed from Favourites"

    const-string v2, "Quitado de favoritos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Controller mode exited"

    const-string v2, "Modo mando cerrado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Feature unavailable"

    const-string v2, "Funci\u00f3n no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad/Stick: Move | A: OK | B: Back | LB/RB: Tabs | LT/RT: Page | X: Fav | Y: Peek"

    const-string v2, "Cruceta: mover \u00b7 A: aceptar \u00b7 B: atr\u00e1s \u00b7 LB/RB: pesta\u00f1as \u00b7 LT/RT: p\u00e1gina \u00b7 X: favorito \u00b7 Y: ver"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Left Stick"

    const-string v2, "Palanca izquierda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Right Stick"

    const-string v2, "Palanca derecha"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad / L-Stick"

    const-string v2, "Cruceta / Palanca izq."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad Up / Down"

    const-string v2, "Cruceta arriba / abajo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "L-Stick / R-Stick"

    const-string v2, "Palanca izq. / der."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disabled"

    const-string v2, "Desactivado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "None"

    const-string v2, "Ninguno"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stock"

    const-string v2, "De serie"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "0% Ghost"

    const-string v2, "0 % invisible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "100% Solid"

    const-string v2, "100 % opaco"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Morning"

    const-string v2, "Ma\u00f1ana"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Noon"

    const-string v2, "Mediod\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Afternoon"

    const-string v2, "Tarde"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Night"

    const-string v2, "Noche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PRESETS"

    const-string v2, "PREAJUSTES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunrise (06:00)"

    const-string v2, "Amanecer (06:00)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Noon (12:00)"

    const-string v3, "Mediod\u00eda (12:00)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunset (19:00)"

    const-string v4, "Atardecer (19:00)"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Night (23:00)"

    const-string v5, "Noche (23:00)"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set in-game hour (0-23)."

    const-string v6, "Fija la hora (0\u201323)."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set in-game minute (0-59)."

    const-string v6, "Fija el minuto (0\u201359)."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets in-game time to 06:00 (Sunrise / Morning)."

    const-string v6, "Cambia la hora a las 06:00."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets in-game time to 12:00 (Noon / Midday)."

    const-string v6, "Cambia la hora a las 12:00."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets in-game time to 19:00 (Sunset / Evening)."

    const-string v6, "Cambia la hora a las 19:00."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets in-game time to 23:00 (Night / Midnight)."

    const-string v6, "Cambia la hora a las 23:00."

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time set to Sunrise (06:00)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time set to Noon (12:00)"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time set to Sunset (19:00)"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Time set to Night (23:00)"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Browse installed character & skin dlc.rpf mods."

    const-string v2, "Explora personajes y aspectos instalados como dlc.rpf."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scanning dlc.rpf mods..."

    const-string v2, "Buscando mods dlc.rpf..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Looking for installed character & skin dlc.rpf folders."

    const-string v2, "Buscando carpetas dlc.rpf de personajes y aspectos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No character/skin dlc.rpf mods found"

    const-string v2, "No se encontraron personajes ni aspectos dlc.rpf"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Install character or skin dlc.rpf mods via Launcher Mods Manager or mods/ folder."

    const-string v2, "Instala mods dlc.rpf desde el gestor del lanzador o la carpeta mods/."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "character models"

    const-string v2, "modelos de personaje"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Apply character model from"

    const-string v2, "Aplicar modelo de"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refresh Mod List"

    const-string v2, "Actualizar mods"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refresh Mods List"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rescan dlc.rpf folders for newly installed character & skin mods."

    const-string v2, "Busca nuevos personajes y aspectos en las carpetas dlc.rpf."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Always On"

    const-string v2, "Siempre activo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High Beams"

    const-string v2, "Luces largas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Aiming"

    const-string v2, "Apuntando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Angry"

    const-string v2, "Enfadado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Happy"

    const-string v2, "Feliz"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Injured"

    const-string v2, "Herido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stressed"

    const-string v2, "Estresado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sulking"

    const-string v2, "Malhumorado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drunk"

    const-string v2, "Borracho"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fat"

    const-string v2, "Obeso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Female"

    const-string v2, "Femenino"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gangster"

    const-string v2, "Pandillero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hobo"

    const-string v2, "Vagabundo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Swagger"

    const-string v2, "Presumido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tough Guy"

    const-string v2, "Tipo duro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Analogue"

    const-string v2, "Anal\u00f3gico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Digital"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ExtraSunny"

    const-string v2, "Muy soleado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear"

    const-string v2, "Despejado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clouds"

    const-string v2, "Nubes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Smog"

    const-string v2, "Esmog"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Foggy"

    const-string v2, "Niebla"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Overcast"

    const-string v2, "Cubierto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rain"

    const-string v2, "Lluvia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Thunder"

    const-string v2, "Tormenta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clearing"

    const-string v2, "Despejando"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snow"

    const-string v2, "Nieve"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blizzard"

    const-string v2, "Ventisca"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Xmas"

    const-string v2, "Navidad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Halloween"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lower (Moon)"

    const-string v2, "Reducida (Luna)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Zero"

    const-string v2, "Cero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Push Out"

    const-string v2, "Repeler"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Destroy"

    const-string v2, "Destruir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fix Only"

    const-string v2, "Solo reparar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wash Only"

    const-string v2, "Solo lavar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap"

    const-string v2, "Pulsar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hold"

    const-string v2, "Mantener"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Left"

    const-string v2, "Izquierda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Right"

    const-string v2, "Derecha"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hazards"

    const-string v2, "Emergencia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top Right"

    const-string v2, "Arriba der."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Top Left"

    const-string v2, "Arriba izq."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bottom Left"

    const-string v2, "Abajo izq."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bottom Right"

    const-string v2, "Abajo der."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bottom Sheet"

    const-string v2, "Panel inferior"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Full Panel"

    const-string v2, "Panel completo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Circle"

    const-string v2, "C\u00edrculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rounded"

    const-string v2, "Redondeado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pill"

    const-string v2, "C\u00e1psula"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Square"

    const-string v2, "Cuadrado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flat"

    const-string v2, "Plano"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Outlined"

    const-string v2, "Contorno"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Filled"

    const-string v2, "Relleno"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drill-Down"

    const-string v2, "Por niveles"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Accordion"

    const-string v2, "Acorde\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Third Person Near"

    const-string v2, "3.\u00aa persona cerca"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Third Person Mid"

    const-string v2, "3.\u00aa persona media"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Third Person Far"

    const-string v2, "3.\u00aa persona lejos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "First Person"

    const-string v2, "1.\u00aa persona"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear Custom RGB"

    const-string v2, "Borrar RGB"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Black"

    const-string v2, "Negro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "White"

    const-string v2, "Blanco"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Red"

    const-string v2, "Rojo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blue"

    const-string v2, "Azul"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Green"

    const-string v2, "Verde"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Yellow"

    const-string v2, "Amarillo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Orange"

    const-string v2, "Naranja"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Purple"

    const-string v2, "Morado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pink"

    const-string v2, "Rosa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cyan"

    const-string v2, "Cian"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gold"

    const-string v2, "Oro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Platinum"

    const-string v2, "Platino"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Chrome"

    const-string v2, "Cromo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Matte"

    const-string v2, "Mate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Metal"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Metallic"

    const-string v2, "Metalizado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pearl"

    const-string v2, "Perla"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Graphite"

    const-string v2, "Grafito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pure Black"

    const-string v2, "Negro puro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pure White"

    const-string v2, "Blanco puro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Matte Black"

    const-string v2, "Negro mate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section6()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Metallic Black"

    const-string v2, "Negro metalizado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stealth Black"

    const-string v2, "Negro sigilo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ice White"

    const-string v2, "Blanco hielo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ice Cyan"

    const-string v2, "Cian hielo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Electric Blue"

    const-string v2, "Azul el\u00e9ctrico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Midnight Blue"

    const-string v2, "Azul medianoche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ultra Blue"

    const-string v2, "Azul ultra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Midnight Violet"

    const-string v2, "Violeta medianoche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Schafter Purple"

    const-string v2, "Morado Schafter"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Crimson Red"

    const-string v2, "Rojo carmes\u00ed"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Formula Red"

    const-string v2, "Rojo F\u00f3rmula"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Torino Red"

    const-string v2, "Rojo Torino"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bright Green"

    const-string v2, "Verde brillante"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lime Green"

    const-string v2, "Verde lima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mint Green"

    const-string v2, "Verde menta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Neon Green"

    const-string v2, "Verde ne\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toxic Green"

    const-string v2, "Verde t\u00f3xico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Candy Pink"

    const-string v2, "Rosa caramelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hot Pink"

    const-string v2, "Rosa intenso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pony Pink"

    const-string v2, "Rosa poni"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Race Yellow"

    const-string v2, "Amarillo carrera"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunrise Orange"

    const-string v2, "Naranja amanecer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sunset Gold"

    const-string v2, "Oro atardecer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Brushed Gold"

    const-string v2, "Oro cepillado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blacklight"

    const-string v2, "Luz negra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Light Smoke"

    const-string v2, "Ahumado claro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dark Smoke"

    const-string v2, "Ahumado oscuro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Limo"

    const-string v2, "Limusina"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blue/White 1"

    const-string v2, "Azul/blanco 1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blue/White 2"

    const-string v2, "Azul/blanco 2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blue/White 3"

    const-string v2, "Azul/blanco 3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Yellow/Black"

    const-string v2, "Amarillo/negro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Yellow/Blue"

    const-string v2, "Amarillo/azul"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Army"

    const-string v2, "Ej\u00e9rcito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Business"

    const-string v2, "Negocios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High End"

    const-string v2, "Alta gama"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lowrider"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Offroad"

    const-string v2, "Todoterreno"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sport"

    const-string v2, "Deportivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tuner"

    const-string v2, "Tuning"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bike"

    const-string v2, "Moto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Alien Energy"

    const-string v2, "Energ\u00eda alien\u00edgena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Alien Plasma"

    const-string v2, "Plasma alien\u00edgena"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clown Burst"

    const-string v2, "Explosi\u00f3n de payaso"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Electric Sparks"

    const-string v2, "Chispas el\u00e9ctricas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fire"

    const-string v2, "Fuego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Firework"

    const-string v2, "Cohete"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Firework Stars"

    const-string v2, "Estrellas pirot\u00e9cnicas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fireworks"

    const-string v2, "Fuegos artificiales"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flare"

    const-string v2, "Bengala"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Golden Shower"

    const-string v2, "Lluvia dorada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grenade"

    const-string v2, "Granada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Molotov"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Money Rain"

    const-string v2, "Lluvia de dinero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RPG Rocket"

    const-string v2, "Cohete RPG"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Railgun"

    const-string v2, "Ca\u00f1\u00f3n de riel"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snowball"

    const-string v2, "Bola de nieve"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Water Splash"

    const-string v2, "Salpicadura"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clear 01"

    const-string v2, "Despejado 01"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cloudy 01"

    const-string v2, "Nublado 01"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Snowy 01"

    const-string v2, "Nevado 01"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stormy 01"

    const-string v2, "Tormenta 01"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Altostratus"

    const-string v2, "Altoestratos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cirrus"

    const-string v2, "Cirros"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Contrails"

    const-string v2, "Estelas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Horizon"

    const-string v2, "Horizonte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Nimbus"

    const-string v2, "Nimbos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Puffs"

    const-string v2, "C\u00famulos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wispy"

    const-string v2, "Nubes finas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "God Mode"

    const-string v2, "Modo dios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Heal & Full Armor"

    const-string v2, "Curar y blindar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Horn Boost"

    const-string v2, "Turbo con claxon"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Clip"

    const-string v2, "Cargador infinito"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Max Ammo"

    const-string v2, "Munici\u00f3n m\u00e1xima"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player Invisibility"

    const-string v2, "Jugador invisible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rainbow Vehicle"

    const-string v2, "Veh\u00edculo arco\u00edris"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repair & Wash Vehicle"

    const-string v2, "Reparar y lavar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport Forward"

    const-string v2, "Avanzar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport to Closest Vehicle"

    const-string v2, "Ir al veh\u00edculo m\u00e1s cercano"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport to Waypoint"

    const-string v2, "Ir al marcador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle God Mode"

    const-string v2, "Veh\u00edculo invencible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Super Jump"

    const-string v2, "Supersalto en veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dark"

    const-string v2, "Oscuro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Light"

    const-string v2, "Claro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ocean"

    const-string v2, "Oc\u00e9ano"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Forest"

    const-string v2, "Bosque"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ember"

    const-string v2, "Brasa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High Contrast"

    const-string v2, "Contraste alto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Midnight Cyan"

    const-string v2, "Cian medianoche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Obsidian"

    const-string v2, "Obsidiana"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Arctic"

    const-string v2, "\u00c1rtico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Emerald"

    const-string v2, "Esmeralda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Violet Pulse"

    const-string v2, "Pulso violeta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Monochrome"

    const-string v2, "Monocromo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Theme reset to Midnight Cyan default"

    const-string v2, "Tema restaurado a Cian medianoche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Imported"

    const-string v2, "Importado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Super"

    const-string v2, "Supercoches"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sports"

    const-string v2, "Deportivos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sports Classics"

    const-string v2, "Cl\u00e1sicos deportivos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Muscle"

    const-string v2, "Potentes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Coupes"

    const-string v2, "Cup\u00e9s"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sedans"

    const-string v2, "Sedanes"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SUVs"

    const-string v2, "SUV"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Off-Road"

    const-string v2, "Todoterrenos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Compacts"

    const-string v2, "Compactos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Motorcycles"

    const-string v2, "Motocicletas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Helicopters"

    const-string v2, "Helic\u00f3pteros"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Planes"

    const-string v2, "Aviones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Military"

    const-string v2, "Militares"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Emergency"

    const-string v2, "Emergencias"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Service"

    const-string v2, "Servicios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Boats"

    const-string v2, "Barcos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Industrial"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Commercial"

    const-string v2, "Comercial"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vans"

    const-string v2, "Furgonetas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Utility"

    const-string v2, "Utilitarios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles"

    const-string v2, "Bicicletas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open Wheel"

    const-string v2, "Monoplazas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ALL CATEGORIES"

    const-string v2, "TODAS LAS CATEGOR\u00cdAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "BACK TO MY ADD ON CARS"

    const-string v2, "VOLVER A MIS COCHES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ADD CUSTOM CAR TO LIST"

    const-string v2, "A\u00d1ADIR COCHE PERSONALIZADO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Title (e.g. Lada Vesta)"

    const-string v2, "T\u00edtulo (p. ej., Lada Vesta)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model code (e.g. vesta)"

    const-string v2, "C\u00f3digo (p. ej., vesta)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No saved cars yet."

    const-string v2, "A\u00fan no hay coches guardados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No saved add-on cars. Open Manage Car List to add."

    const-string v2, "No hay coches guardados. Abre Gestionar coches para a\u00f1adirlos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter Title and Model Code"

    const-string v2, "Introduce el t\u00edtulo y el c\u00f3digo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add or remove custom add-on vehicles."

    const-string v2, "A\u00f1ade o quita veh\u00edculos personalizados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select a vehicle category."

    const-string v2, "Elige una categor\u00eda de veh\u00edculos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a vehicle to spawn using Spawn Settings."

    const-string v2, "Toca un veh\u00edculo para crearlo con tus ajustes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap a saved car to spawn using Spawn Settings."

    const-string v2, "Toca un coche guardado para crearlo con tus ajustes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle spawner unavailable"

    const-string v2, "Creaci\u00f3n de veh\u00edculos no disponible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model unsupported on mobile (crash prevented)"

    const-string v2, "Modelo incompatible con m\u00f3viles. Creaci\u00f3n cancelada"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Add-on not mounted in game (check dlclist.xml / mods)"

    const-string v2, "Complemento sin montar. Revisa dlclist.xml y mods"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawning vehicle"

    const-string v2, "Creando veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invalid vehicle model name"

    const-string v2, "Modelo de veh\u00edculo no v\u00e1lido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ACTIVE SQUAD (0)"

    const-string v2, "EQUIPO ACTIVO (0)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ALIVE"

    const-string v2, "VIVO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DEAD"

    const-string v2, "MUERTO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "MISSING"

    const-string v2, "AUSENTE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "APPEARANCE"

    const-string v2, "ASPECTO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AUTO-RESPAWN & RECOVERY"

    const-string v2, "REAPARICI\u00d3N Y RECUPERACI\u00d3N"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "COMBAT"

    const-string v2, "COMBATE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CUSTOM MODEL NAME OR HASH"

    const-string v2, "NOMBRE O HASH DEL MODELO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DISMISS"

    const-string v2, "DESPEDIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DISMISS ALL"

    const-string v2, "DESPEDIR A TODOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "DUP"

    const-string v2, "DUP."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FOLLOW"

    const-string v2, "SEGUIR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FORMATION & FOLLOW"

    const-string v2, "FORMACI\u00d3N Y SEGUIMIENTO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "GLOBAL"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HEAL"

    const-string v2, "CURAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HOLD"

    const-string v2, "MANTENER"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "ATTACK"

    const-string v2, "ATACAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "CEASE FIRE"

    const-string v2, "ALTO EL FUEGO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LOAD"

    const-string v2, "CARGAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PED MODEL (GLOBAL)"

    const-string v2, "MODELO GLOBAL"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PHYSICAL"

    const-string v2, "F\u00cdSICO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PRESET"

    const-string v2, "PREAJUSTE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PROFILES"

    const-string v2, "PERFILES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "QUICK COMMANDS"

    const-string v2, "\u00d3RDENES R\u00c1PIDAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RELATIONSHIPS"

    const-string v2, "RELACIONES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REN"

    const-string v2, "RENOM."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "RESET GLOBAL SETTINGS TO DEFAULT"

    const-string v2, "RESTABLECER AJUSTES GLOBALES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "REVERT GLOBAL"

    const-string v2, "REVERTIR AJUSTES"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SAVE NEW"

    const-string v2, "GUARDAR NUEVO"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SET"

    const-string v2, "FIJAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SPAWN QUANTITY"

    const-string v2, "CANTIDAD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SWAP"

    const-string v2, "CAMBIAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SYNC"

    const-string v2, "SINCRONIZAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "USE"

    const-string v2, "USAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "VEHICLES"

    const-string v2, "VEH\u00cdCULOS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "WEAPONS"

    const-string v2, "ARMAS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Accuracy"

    const-string v2, "Precisi\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Allow Drive-By"

    const-string v2, "Disparar desde el coche"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Allow Drive-By Shooting"

    const-string v2, "Permitir disparos desde veh\u00edculos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Always Friend"

    const-string v2, "Siempre aliado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ammo"

    const-string v2, "Munici\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ammo Count"

    const-string v2, "Cantidad de munici\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Anti-Ragdoll"

    const-string v2, "Evitar ca\u00eddas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Armor"

    const-string v2, "Blindaje"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attachments"

    const-string v2, "Accesorios"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section7()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attachments & tints apply automatically only to compatible firearms."

    const-string v2, "Los accesorios y tintes solo se aplican a armas compatibles."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attack Target"

    const-string v2, "Atacar objetivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Replace Missing/Stuck"

    const-string v2, "Reemplazar ausentes o atascados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Respawn Dead"

    const-string v2, "Revivir autom\u00e1ticamente"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-TP Distance"

    const-string v2, "Distancia de teletransporte"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-Teleport If Far"

    const-string v2, "Teletransportar si se aleja"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blip Color"

    const-string v2, "Color del icono"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bodyguard settings reset to defaults"

    const-string v2, "Ajustes de guardaespaldas restaurados"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cease Fire"

    const-string v2, "Alto el fuego"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Combat Ability"

    const-string v2, "Habilidad de combate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Combat Movement"

    const-string v2, "Movimiento en combate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Combat Range"

    const-string v2, "Alcance de combate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom overhead label..."

    const-string v2, "Etiqueta personalizada..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Custom ped model / hash..."

    const-string v2, "Modelo o hash del personaje..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dismiss All"

    const-string v2, "Despedir a todos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Edit name above, then tap APPLY"

    const-string v2, "Edita el nombre y pulsa APLICAR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter a valid ped model or hash"

    const-string v2, "Introduce un modelo o hash v\u00e1lido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter ped model name or hex/int hash"

    const-string v2, "Introduce un modelo o hash hexadecimal o entero"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fight Police"

    const-string v2, "Combatir a la polic\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Follow"

    const-string v2, "Seguir"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Follow Distance"

    const-string v2, "Distancia de seguimiento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Follow Speed"

    const-string v2, "Velocidad de seguimiento"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Formation"

    const-string v2, "Formaci\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Friendly Fire"

    const-string v2, "Fuego amigo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Global model changes apply on next spawn. Tap a bodyguard in Active Squad to swap model live."

    const-string v2, "El modelo global cambia al reaparecer. Toca un miembro del equipo para cambiarlo ahora."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Heal All"

    const-string v2, "Curar a todos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Health"

    const-string v2, "Salud"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hold Pos"

    const-string v2, "Mantener posici\u00f3n"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Infinite Ammo"

    const-string v2, "Munici\u00f3n infinita"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Invincible"

    const-string v2, "Invencible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launch Story mode to spawn bodyguards."

    const-string v2, "Inicia el modo Historia para crear guardaespaldas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Map Blip"

    const-string v2, "Icono de mapa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model Preset"

    const-string v2, "Modelo predefinido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Model swap respawns this slot in-place while preserving overrides."

    const-string v2, "Sustituye al personaje en el mismo lugar y conserva sus ajustes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "No active bodyguards. Tap Spawn above or load a Profile."

    const-string v2, "Sin guardaespaldas activos. Pulsa Crear o carga un perfil."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Overhead Label"

    const-string v2, "Etiqueta superior"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Overhead Name Label"

    const-string v2, "Nombre visible"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Own Escort SUV spawns a shared Granger SUV that follows your vehicle."

    const-string v2, "Crea un Granger compartido que sigue a tu veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pauses safely during death screens, fades, and character switches."

    const-string v2, "Se pausa al morir, en fundidos y al cambiar de personaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pedestrian Attitude"

    const-string v2, "Actitud ante peatones"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player Attitude"

    const-string v2, "Actitud ante el jugador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Police Attitude"

    const-string v2, "Actitud ante la polic\u00eda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Profile name..."

    const-string v2, "Nombre de perfil..."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Outfit"

    const-string v2, "Atuendo aleatorio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Outfit Variation"

    const-string v2, "Variaci\u00f3n de atuendo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Weapon Per Guard"

    const-string v2, "Arma al azar por guardia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random Wpn"

    const-string v2, "Arma al azar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Random outfit only alters models with multiple asset variations."

    const-string v2, "Solo cambia el atuendo de modelos con varias opciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rearm All"

    const-string v2, "Rearmar a todos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Respawn Delay"

    const-string v2, "Espera para reaparecer"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Revive Dead"

    const-string v2, "Revivir ca\u00eddos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Seat Preference"

    const-string v2, "Asiento preferido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoot Rate"

    const-string v2, "Cadencia de tiro"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "TP To Me"

    const-string v2, "Traer aqu\u00ed"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tap any active bodyguard to inspect or override settings."

    const-string v2, "Toca a un guardaespaldas para verlo o ajustar sus opciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle Behavior"

    const-string v2, "Conducta en veh\u00edculo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weapon"

    const-string v2, "Arma"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "e.g. s_m_y_swat_01 or 0x8D8F1B10"

    const-string v2, "p. ej., s_m_y_swat_01 o 0x8D8F1B10"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Security Guard"

    const-string v2, "Guardia de seguridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Security"

    const-string v2, "Seguridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "High Security"

    const-string v2, "Alta seguridad"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "SWAT Tactical"

    const-string v2, "SWAT t\u00e1ctico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tactical"

    const-string v2, "T\u00e1ctico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Armored Guard"

    const-string v2, "Guardia blindado"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Law"

    const-string v2, "Ley"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "FIB Agent"

    const-string v2, "Agente del FIB"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Agency"

    const-string v2, "Agencia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "IAA Suit"

    const-string v2, "Traje de la IAA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gang"

    const-string v2, "Banda"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ballas Gang"

    const-string v2, "Banda Ballas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vagos Gang"

    const-string v2, "Banda Vagos"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unarmed"

    const-string v2, "Sin armas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Aggressive"

    const-string v2, "Agresivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Any Free Seat"

    const-string v2, "Cualquier asiento libre"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Average"

    const-string v2, "Medio"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Defensive"

    const-string v3, "Defensivo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter Player Veh"

    const-string v3, "Subir a tu veh\u00edculo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ext. Clip"

    const-string v3, "Cargador ampliado"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Far"

    const-string v3, "Lejos"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Flashlight"

    const-string v3, "Linterna"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Front"

    const-string v3, "Delante"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Front Passenger"

    const-string v3, "Copiloto"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grip"

    const-string v3, "Empu\u00f1adura"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hostile"

    const-string v3, "Hostil"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Instant Warp"

    const-string v3, "Teletransporte inmediato"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Line Behind"

    const-string v3, "En fila detr\u00e1s"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Medium"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Near"

    const-string v2, "Cerca"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Neutral"

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Offensive"

    const-string v2, "Ofensivo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Own Escort SUV"

    const-string v2, "SUV de escolta"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Poor"

    const-string v2, "Bajo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Professional"

    const-string v2, "Profesional"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rear Left"

    const-string v2, "Atr\u00e1s izq."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rear Right"

    const-string v2, "Atr\u00e1s der."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Respect"

    const-string v2, "Respeto"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Run"

    const-string v2, "Correr"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Scope"

    const-string v2, "Mira"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Side-by-Side"

    const-string v2, "En paralelo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sprint"

    const-string v2, "Esprintar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stationary"

    const-string v2, "Est\u00e1tico"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stay On Foot"

    const-string v2, "Quedarse a pie"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Suppressor"

    const-string v2, "Silenciador"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unknown"

    const-string v2, "Desconocido"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Walk"

    const-string v2, "Caminar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "8 Modern Themes: Midnight Cyan, Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark & Light."

    const-string v2, "Ocho temas modernos. Cian medianoche, Obsidiana, \u00c1rtico, Esmeralda, Pulso violeta, Monocromo, Oscuro y Claro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "AI chauffeur driving to active map waypoint."

    const-string v2, "Un ch\u00f3fer te lleva al marcador del mapa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjust downforce slam intensity."

    const-string v2, "Ajusta la carga aerodin\u00e1mica."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjust ped sweat level (0-100)."

    const-string v2, "Ajusta el sudor (0\u2013100)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts ocean wave height."

    const-string v2, "Ajusta la altura de las olas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts world physics gravity."

    const-string v2, "Ajusta la gravedad del mundo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Allows ground vehicles to fly through the air."

    const-string v2, "Permite volar con veh\u00edculos terrestres."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Always keeps a parachute equipped."

    const-string v2, "Mantiene equipado un paraca\u00eddas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Applies forward speed boost when pressing horn."

    const-string v2, "Acelera al pulsar el claxon."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Auto-upgrade, performance mods, paints, wheels, windows & doors."

    const-string v2, "Mejoras autom\u00e1ticas, rendimiento, pintura, ruedas, ventanas y puertas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Automatically cleans blood, dirt and wetness."

    const-string v2, "Elimina sangre, suciedad y humedad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Automatically repairs vehicle whenever damaged."

    const-string v2, "Repara autom\u00e1ticamente los da\u00f1os del veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Automatically rights vehicle when flipped upside down."

    const-string v2, "Endereza el veh\u00edculo si vuelca."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bank lobby interior in Vinewood."

    const-string v2, "Vest\u00edbulo del banco en Vinewood."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Banner text color (forced 100% opaque)."

    const-string v2, "Color del t\u00edtulo, siempre opaco."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Boost acceleration, braking/reverse and traction."

    const-string v2, "Mejora aceleraci\u00f3n, frenado, marcha atr\u00e1s y agarre."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Browse vehicles by category."

    const-string v2, "Explora veh\u00edculos por categor\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bullets explode on impact."

    const-string v2, "Las balas explotan al impactar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bullets ignite targets on impact."

    const-string v2, "Las balas incendian el objetivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Centers header title text (default) or aligns it to the left."

    const-string v2, "Centra el t\u00edtulo por defecto o alin\u00e9alo a la izquierda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Change player ped model (Story, Animals, Ambient, Custom)."

    const-string v2, "Cambia entre personajes de historia, animales, peatones y modelos personalizados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Choose speedometer unit (KM/H or MPH)."

    const-string v2, "Elige km/h o mph."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Classic D-pad mode, Accordion list mode, Tap Outside To Close, Reduce Animations & Sounds."

    const-string v2, "Ajusta cruceta, acorde\u00f3n, cierre al tocar fuera, animaciones y sonidos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Classic overhead GTA camera view."

    const-string v2, "Vista cl\u00e1sica de GTA desde arriba."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Closes the trainer menu when tapping the scrim outside the panel (off by default)."

    const-string v2, "Cierra el men\u00fa al tocar fuera. Desactivado por defecto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Configure minimalist speedometer overlay, unit and screen position."

    const-string v2, "Configura el veloc\u00edmetro, la unidad y la posici\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Configure on-screen Nitrous boost, power level, flame color, control mode & indicator position."

    const-string v2, "Ajusta la potencia, el color de la llama, los controles y el indicador de nitro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enable Nitrous system (shows NOS button & indicator automatically while driving)."

    const-string v2, "Muestra el bot\u00f3n y el indicador de nitro al conducir."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select boost intensity: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), or 5 EXTREME (+150%)."

    const-string v2, "Elige Calle (+20 %), Carrera (+40 %), Turbo (+70 %), Hiper (+100 %) o Extremo (+150 %)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Controller button to fire Nitrous while driving (supports Hold & Touch Toggle with RT gas and steering)."

    const-string v2, "Usa el nitro al conducir sin soltar RT ni dejar de girar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unlimited Nitrous tank & instant rocket boost recharge for Oppressor, Vigilante & Rocket Voltic."

    const-string v2, "Nitro ilimitado y recarga inmediata para Oppressor, Vigilante y Rocket Voltic."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleports to FreeCam spot or flips vehicle upright in Vehicle Fly."

    const-string v2, "Ve a la c\u00e1mara libre o endereza el veh\u00edculo en vuelo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Triggers Nitrous in Hold or Touch Toggle mode simultaneously with RT gas and steering."

    const-string v2, "Activa el nitro al mantener o pulsar, incluso al acelerar con RT y girar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard & Color Studio panels; LB/RB switches tabs."

    const-string v2, "Navega por puertas, coches, armas, guardaespaldas y colores. Cambia de pesta\u00f1a con LB/RB."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D-Pad Down places entity on ground; D-Pad Up deletes selected entity."

    const-string v2, "Cruceta abajo coloca la entidad en el suelo. Arriba la elimina."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts Spooner movement and rotation speed."

    const-string v2, "Ajusta el movimiento y el giro de Spooner."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Changes both exhaust flame particle color and Nitro indicator bar color live."

    const-string v2, "Cambia el color de la llama y la barra de nitro al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hold Toggle: active while held; Touch Toggle: tap once ON, tap again OFF."

    const-string v2, "Mant\u00e9n pulsado para usarlo o toca para activar y desactivar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select screen corner for the Nitro indicator capsule (safe-area aware)."

    const-string v2, "Elige la esquina del indicador de nitro dentro del \u00e1rea segura."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Show minimalist floating speedometer overlay while inside a vehicle."

    const-string v2, "Muestra un veloc\u00edmetro flotante al subir a un veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select screen corner for the Speedometer overlay (stacks cleanly with Nitro indicator)."

    const-string v2, "Elige la esquina del veloc\u00edmetro. Se adapta al indicador de nitro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Customize the color of the Speedometer digits live."

    const-string v2, "Cambia el color de los n\u00fameros en vivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Customize the color of the Speedometer unit label (KM/H or MPH) live."

    const-string v2, "Cambia el color de la unidad (km/h o mph) al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Configure persistent default Object Spooner behavior (Class A)."

    const-string v2, "Guarda las opciones del editor de objetos (clase A)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Configure persistent default options for spawned vehicles (Class A)."

    const-string v2, "Guarda las opciones de creaci\u00f3n de veh\u00edculos (clase A)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously cycles primary and secondary paint hues."

    const-string v2, "Alterna los tonos de la pintura principal y secundaria."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Corner radius (14dp minimalist default; 0..16dp), row highlight style & flat/gradient mode."

    const-string v2, "Configura esquinas (0\u201316 dp, 14 por defecto), resaltado y degradados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Covers roads and landscape in snow."

    const-string v2, "Cubre las carreteras y el terreno de nieve."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Customize every surface & text color with RGB(A) sliders, Hex input & WCAG AA contrast guard."

    const-string v2, "Ajusta fondo y texto con RGB(A), valores hexadecimales y contraste WCAG AA."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Customize floating D4T opener size, shape, colors, opacity, border, edge snap & idle fade."

    const-string v2, "Ajusta tama\u00f1o, forma, colores, opacidad, borde, posici\u00f3n y atenuaci\u00f3n del bot\u00f3n D4T."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Customize ped clothing, accessories, decals and outfits."

    const-string v2, "Personaliza ropa, accesorios, insignias y atuendos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deletes the current vehicle from the world."

    const-string v2, "Elimina el veh\u00edculo actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deletes the entity hit by your weapon."

    const-string v2, "Elimina la entidad alcanzada por tu arma."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deliver your remembered personal vehicle right in front of you."

    const-string v2, "Trae delante de ti el veh\u00edculo personal guardado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Desert airstrip in Blaine County."

    const-string v2, "Pista del desierto de Blaine County."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dims D4T button after 4s idle (single delayed callback, cancelled on detach)."

    const-string v2, "Aten\u00faa el bot\u00f3n tras 4 s de inactividad. Se cancela al cerrar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables all active vehicle weapons."

    const-string v2, "Desactiva todas las armas del veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables all city streetlights and building lighting."

    const-string v2, "Apaga las farolas y las luces de edificios."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables gravity for the current vehicle."

    const-string v2, "Quita la gravedad al veh\u00edculo actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables open/close fade/scale transitions for instant response."

    const-string v2, "Desactiva las transiciones del men\u00fa para abrir y cerrar al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Displays player world coordinates and heading."

    const-string v2, "Muestra coordenadas y orientaci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Downtown FIB tower helipad."

    const-string v2, "Helipuerto de la torre del FIB."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drive across oceans and lakes on water surface."

    const-string v2, "Conduce sobre oc\u00e9anos y lagos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "El Burro Heights safehouse."

    const-string v2, "Refugio de El Burro Heights."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enable all 4 underglow neon bars."

    const-string v2, "Activa los cuatro neones inferiores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables bouncy lowrider suspension."

    const-string v2, "Activa la suspensi\u00f3n hidr\u00e1ulica."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables super-height jumping every frame."

    const-string v2, "Permite saltos muy altos en cada fotograma."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Engine power multiplier (0-200)."

    const-string v2, "Multiplicador de potencia (0\u2013200)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter Fort Zancudo & Bolingbroke without instant stars."

    const-string v2, "Accede a Fort Zancudo y Bolingbroke sin ganar estrellas al entrar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter exact X, Y, Z coordinates to teleport."

    const-string v2, "Introduce las coordenadas X, Y y Z del destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enter ped model name (e.g. player_zero, a_c_chop)."

    const-string v2, "Introduce el modelo (p. ej., player_zero o a_c_chop)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Export or import theme JSON files via Android system file picker (no extra permissions)."

    const-string v2, "Importa o exporta temas JSON con el selector de Android sin permisos extra."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Extra traction, boost and braking responsiveness."

    const-string v2, "Mejora el agarre, la aceleraci\u00f3n y la frenada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fill color of the D4T toggle."

    const-string v2, "Color de fondo del bot\u00f3n D4T."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fire RPG rockets from vehicle using Horn/Aim."

    const-string v2, "Dispara cohetes RPG con el claxon o al apuntar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section8()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fire rockets, bullets or flares from your current vehicle."

    const-string v2, "Lanza cohetes, balas o bengalas desde tu veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fires projectiles rapidly without cooldown."

    const-string v2, "Dispara proyectiles sin pausa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fly camera and character freely through terrain and walls."

    const-string v2, "Mueve al jugador y la c\u00e1mara a trav\u00e9s del terreno y las paredes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Footer gradient base color."

    const-string v2, "Color base de la barra inferior."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Free-camera raycast entity placer and manipulator."

    const-string v2, "Coloca y mueve entidades con la mira de la c\u00e1mara libre."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freezes current vehicle in place."

    const-string v2, "Inmoviliza el veh\u00edculo actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freezes in-game time of day."

    const-string v2, "Detiene el reloj del juego."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Game time scale (0.0 slow-mo to 1.0 normal)."

    const-string v2, "Velocidad del juego de 0 (lenta) a 1 (normal)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Give/remove weapons, infinite ammo, explosive rounds & special guns."

    const-string v2, "A\u00f1ade o quita armas, munici\u00f3n infinita, balas explosivas y armas especiales."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Glossy OFF badge fill color."

    const-string v2, "Relleno del indicador desactivado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Glossy ON badge fill color."

    const-string v2, "Relleno del indicador activo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gradually regenerates health while taking cover."

    const-string v2, "Recupera salud gradualmente al cubrirte."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Grants every single-player weapon with full ammo."

    const-string v2, "Recibe todas las armas del modo Historia con munici\u00f3n completa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "HUD FPS/RAM overlay (Class A), FreeCam, blackout, traffic density & camera tools."

    const-string v2, "FPS y RAM (clase A), c\u00e1mara libre, apag\u00f3n, tr\u00e1fico y herramientas de c\u00e1mara."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Health, invincibility, wanted level, movement, wardrobe, models & animations."

    const-string v2, "Salud, invencibilidad, b\u00fasqueda, movimiento, ropa, modelos y animaciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Helipad atop Maze Bank Tower."

    const-string v2, "Helipuerto de la torre Maze Bank."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hides GTA V native HUD and radar."

    const-string v2, "Oculta el HUD y el radar de GTA V."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hilltop overlooking Los Santos."

    const-string v2, "Colina con vistas a Los Santos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Holds current forward speed automatically."

    const-string v2, "Mantiene la velocidad de avance."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Iconic beachfront pier."

    const-string v2, "Muelle emblem\u00e1tico de la playa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Ignites the current vehicle."

    const-string v2, "Incendia el veh\u00edculo actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immediately clears current animation tasks."

    const-string v2, "Detiene las animaciones actuales."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immediately shuts off the current vehicle engine."

    const-string v2, "Apaga el motor de inmediato."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Increase downforce and lower suspension stance."

    const-string v2, "Aumenta la carga aerodin\u00e1mica y baja la suspensi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Installs highest performance upgrades on current vehicle."

    const-string v2, "Instala las mejores piezas de rendimiento."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Interior club in Strawberry."

    const-string v2, "Interior del club de Strawberry."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Keep spawned vehicle locked as mission entity (OFF allows saving in garages)."

    const-string v2, "Mantiene el veh\u00edculo como entidad de misi\u00f3n. Desactiva para guardarlo en garajes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Keeps Michael/Franklin/Trevor special bar full."

    const-string v2, "Mantiene llena la barra especial de los tres protagonistas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Keeps current vehicle indestructible with bulletproof tyres."

    const-string v2, "Veh\u00edculo indestructible con neum\u00e1ticos antibalas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Keeps tyres planted firmly to terrain."

    const-string v2, "Mantiene las ruedas pegadas al terreno."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Landscape side (Left/Right, <=40% width), portrait mode (Bottom Sheet/Full Panel) & margins."

    const-string v2, "Ajusta lado horizontal (hasta el 40 %), panel vertical y m\u00e1rgenes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launch fireworks from vehicle using Horn/Aim."

    const-string v2, "Lanza fuegos artificiales con el claxon o al apuntar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launch vehicle upward on trigger."

    const-string v2, "Impulsa el veh\u00edculo hacia arriba al activar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Leaves engine and headlights running when exiting."

    const-string v2, "Deja el motor y los faros encendidos al salir."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Live Android FPS/RAM overlay meter (Class A) & GTA HUD controls."

    const-string v2, "Medidor de FPS y RAM en vivo (clase A) y controles del HUD."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Locks vehicle doors from outside entry."

    const-string v2, "Impide abrir las puertas desde fuera."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Locks wanted stars at their current level."

    const-string v2, "Mantiene el nivel de b\u00fasqueda actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Look through binoculars."

    const-string v2, "Mira por los prism\u00e1ticos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Main Burton vehicle mod shop."

    const-string v2, "Taller principal de Burton."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Main option list background color."

    const-string v2, "Color de fondo de la lista de opciones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Makes current vehicle locally invisible."

    const-string v2, "Oculta el veh\u00edculo localmente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Makes the player character locally invisible."

    const-string v2, "Oculta al personaje localmente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Makes vehicle heavy to plow through traffic."

    const-string v2, "Aumenta la masa para abrir paso entre el tr\u00e1fico."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Matches GTA V clock to real Android local time."

    const-string v2, "Sincroniza el reloj de GTA V con la hora local de Android."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Melee hits trigger explosions."

    const-string v2, "Los golpes provocan explosiones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Mountain compound on Mt. Chiliad."

    const-string v2, "Complejo del monte Chiliad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Move, rotate, freeze, attach, or delete spawned entities."

    const-string v2, "Mueve, gira, inmoviliza, vincula o elimina entidades."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Multiplayer session player list (disabled: single-player offline only)."

    const-string v2, "Lista multijugador desactivada. Solo modo Historia sin conexi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Northern coastal town."

    const-string v2, "Pueblo costero del norte."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Observatory courtyard above city."

    const-string v2, "Patio del observatorio sobre la ciudad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Off by default for clean flat surfaces; enable for classic gradient bars."

    const-string v2, "Activa los degradados cl\u00e1sicos. Por defecto se usan colores planos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Off by default so the D4T button floats freely anywhere; enable to snap to any screen edge."

    const-string v2, "Ajusta D4T al borde de la pantalla. Por defecto se mueve libremente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Override world weather immediately."

    const-string v2, "Cambia el clima al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "PC Win32 mouse coordinate helper not applicable to Android touchscreen."

    const-string v2, "La herramienta de rat\u00f3n de Windows no se aplica a la pantalla t\u00e1ctil."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Perform push-ups in place."

    const-string v2, "Haz flexiones en el sitio."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Perform sit-ups in place."

    const-string v2, "Haz abdominales en el sitio."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Perform yoga pose in place."

    const-string v2, "Adopta una postura de yoga."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: apply max LSC performance upgrades on spawn."

    const-string v2, "Guarda la opci\u00f3n de crear veh\u00edculos con mejoras m\u00e1ximas de LSC."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: delete previous vehicle before spawning."

    const-string v2, "Guarda la opci\u00f3n de eliminar el veh\u00edculo anterior al crear otro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: enable physics on newly spawned objects."

    const-string v2, "Activa la f\u00edsica de los objetos nuevos y guarda la opci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: lock entity position during placement."

    const-string v2, "Fija la posici\u00f3n durante la colocaci\u00f3n y guarda la opci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: make newly spawned entities indestructible."

    const-string v2, "Crea entidades indestructibles y guarda la opci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: place player directly into driver seat."

    const-string v2, "Si\u00e9ntate al volante al crear un veh\u00edculo. Se guarda el ajuste."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: prevent spawned NPCs from fleeing."

    const-string v2, "Evita que los personajes creados huyan. Se guarda el ajuste."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Persisted preference: spawn vehicles with invincibility enabled."

    const-string v2, "Crea veh\u00edculos invencibles. Se guarda el ajuste."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play acoustic guitar scenario."

    const-string v2, "Toca la guitarra ac\u00fastica."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play dancing / party scenario."

    const-string v2, "Baila en una fiesta."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Play or stop ped animations and scenarios."

    const-string v2, "Inicia o det\u00e9n animaciones y acciones del personaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player stealth noise multiplier."

    const-string v2, "Multiplicador de ruido en sigilo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Player weapon damage multiplier."

    const-string v2, "Multiplicador de da\u00f1o de tus armas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Plays subtle tactile audio click feedback on navigation and selection."

    const-string v2, "Emite un clic suave al navegar y elegir."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Police, hostile NPCs and pedestrians ignore the player."

    const-string v2, "La polic\u00eda, los enemigos y los peatones te ignoran."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents all health damage and death (God Mode)."

    const-string v2, "Evita el da\u00f1o y la muerte (modo dios)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents ejection through windshields or off motorcycles."

    const-string v2, "Evita salir por el parabrisas o caer de la moto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents gaining any wanted stars."

    const-string v2, "Impide ganar estrellas de b\u00fasqueda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents occupants from exiting the vehicle."

    const-string v2, "Impide que los ocupantes salgan."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Prevents player ped from falling into ragdoll physics."

    const-string v2, "Evita que el personaje pierda el equilibrio."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Primary header gradient color."

    const-string v2, "Color inicial del degradado superior."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Pushes or destroys nearby entities around the player."

    const-string v2, "Repele o destruye entidades cercanas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Randomizes all wearable clothing components."

    const-string v2, "Elige al azar todos los componentes de ropa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Randomizes current ped appearance."

    const-string v2, "Cambia al azar el aspecto del personaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Rapid-fire minigun bullets from vehicle using Horn/Aim."

    const-string v2, "Dispara la minigun con el claxon o al apuntar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Real-time Android system clock overlay (Digital / Analogue) \u2014 Class A."

    const-string v2, "Reloj de Android digital o anal\u00f3gico (clase A)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reduces ambient pedestrian density to minimum."

    const-string v2, "Reduce los peatones al m\u00ednimo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reduces ambient road traffic density."

    const-string v2, "Reduce el tr\u00e1fico."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reduces tyre traction for easy drifting."

    const-string v2, "Reduce el agarre para derrapar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Refills ammunition for all owned weapons."

    const-string v2, "Recarga todas tus armas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Remember a personal vehicle and teleport to/from it."

    const-string v2, "Guarda tu veh\u00edculo personal para ir a \u00e9l o traerlo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Removes nearby ambient vehicles, peds and objects."

    const-string v2, "Quita veh\u00edculos, peatones y objetos cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Repair vehicle body/engine and wash off dirt."

    const-string v2, "Repara carrocer\u00eda y motor y limpia la suciedad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Research facility courtyard."

    const-string v2, "Patio del centro de investigaci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Resets ped clothing to default."

    const-string v2, "Restaura la ropa predeterminada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restore health, armour, stamina and clean ped decals."

    const-string v2, "Restaura salud, blindaje y resistencia y limpia las manchas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores dynamic natural weather progression."

    const-string v2, "Restaura los cambios naturales del clima."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reveals real native Class B game features that could not be verified in live 3D emulator gameplay. Marked UNVERIFIED; fail-closed."

    const-string v2, "Muestra funciones nativas de clase B sin verificar en el emulador 3D. Se bloquean ante errores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reveals unsupported or locked options greyed out with a lock icon and 1-line reason."

    const-string v2, "Muestra opciones bloqueadas en gris con un candado y el motivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Run and swim speed multiplier."

    const-string v2, "Multiplicador al correr y nadar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouse in Rockford Hills."

    const-string v2, "Refugio en Rockford Hills."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouse in Sandy Shores."

    const-string v2, "Refugio en Sandy Shores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouse in Vinewood Hills."

    const-string v2, "Refugio en Vinewood Hills."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouse on Forum Drive."

    const-string v2, "Refugio en Forum Drive."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Safehouses, Mt. Chiliad, Airport, Military Base & Interiors."

    const-string v2, "Refugios, monte Chiliad, aeropuerto, base militar e interiores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save current vehicle handle as personal vehicle."

    const-string v2, "Guarda el veh\u00edculo actual como personal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Save or load Spooner XML/JSON map placements."

    const-string v2, "Guarda o carga mapas de Spooner en XML o JSON."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saved add-on vehicles."

    const-string v2, "Veh\u00edculos a\u00f1adidos guardados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Search across all menu options by title or keyword and jump straight to the feature."

    const-string v2, "Busca por t\u00edtulo o palabra clave y abre la funci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Secondary header gradient color."

    const-string v2, "Color final del degradado superior."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select engine tune level."

    const-string v2, "Elige el nivel de mejora del motor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select screen corner for the FPS & RAM bar (Top Right, Top Left, Bottom Left, Bottom Right)."

    const-string v2, "Elige una de las cuatro esquinas para la barra de FPS y RAM."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select speedometer overlay style."

    const-string v2, "Elige el estilo de veloc\u00edmetro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Select vehicle armour level."

    const-string v2, "Elige el nivel de blindaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected row left gradient color."

    const-string v2, "Color izquierdo de la selecci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Selected row right gradient color."

    const-string v2, "Color derecho de la selecci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set active police wanted star level (0-5)."

    const-string v2, "Fija el nivel de b\u00fasqueda de 0 a 5 estrellas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set in-game time preset (Morning 06:00, Noon 12:00, Afternoon 15:00, Night 20:00)."

    const-string v2, "Elige ma\u00f1ana (06:00), mediod\u00eda (12:00), tarde (15:00) o noche (20:00)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Set local vehicle alpha transparency (0-255)."

    const-string v2, "Ajusta la transparencia local (0\u2013255)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Sets player ped visually on fire."

    const-string v2, "Muestra al jugador en llamas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoot continuously without ever reloading."

    const-string v2, "Dispara sin recargar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shoot flares from vehicle using Horn/Aim."

    const-string v2, "Dispara bengalas con el claxon o al apuntar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shows a compact draggable D-pad (Up/Down/Left/Right/OK/Back) for classic cursor navigation."

    const-string v2, "Muestra una cruceta m\u00f3vil con direcciones, aceptar y atr\u00e1s."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shows real-time own-process FPS & memory PSS overlay pill (stopped with 0 overhead when OFF)."

    const-string v2, "Muestra FPS y memoria PSS del proceso. Se detiene al desactivar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shows a lightweight live system clock pill (1 Hz update only while enabled; 0 work when Off)."

    const-string v2, "Muestra la hora y la actualiza una vez por segundo solo cuando est\u00e1 activa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Significantly increases running sprint speed."

    const-string v2, "Aumenta la velocidad al correr."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Slows time while free-aiming a weapon."

    const-string v2, "Ralentiza el tiempo al apuntar manualmente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn and manage loyal bodyguards that follow and protect you."

    const-string v2, "Crea y gestiona guardaespaldas que te siguen y protegen."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn props, peds, or vehicles into the Spooner database."

    const-string v2, "A\u00f1ade objetos, personajes o veh\u00edculos a Spooner."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn vehicles by class or configure Spawn Settings (Class A)."

    const-string v2, "Crea veh\u00edculos por clase o ajusta su creaci\u00f3n (clase A)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawn, move, attach and manage props/peds/vehicles plus Spooner settings."

    const-string v2, "Crea, mueve, vincula y gestiona entidades y configura Spooner."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Spawns a random single-player vehicle."

    const-string v2, "Crea un veh\u00edculo aleatorio del modo Historia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stand and smoke in place."

    const-string v2, "Fuma de pie."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stand in security guard posture."

    const-string v2, "Adopta la postura de un guardia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Start AI chauffeur to map waypoint."

    const-string v2, "Activa el ch\u00f3fer hasta el marcador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "State prison yard."

    const-string v2, "Patio de la prisi\u00f3n estatal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Stroke border color of the D4T toggle."

    const-string v2, "Color del borde del bot\u00f3n D4T."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Submenu \'>\' arrow and active accent color."

    const-string v2, "Color de la flecha del submen\u00fa y de los elementos activos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Subtle tactile vibration feedback on taps, switches, and steppers."

    const-string v2, "Vibraci\u00f3n suave al pulsar o ajustar valores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Alien costume."

    const-string v2, "Usa el traje de extraterrestre."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Chimpanzee."

    const-string v2, "Juega como chimpanc\u00e9."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Chop."

    const-string v2, "Juega como Chop."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Fort Zancudo Marine."

    const-string v2, "Juega como un infante de marina de Fort Zancudo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Franklin Clinton."

    const-string v2, "Juega como Franklin Clinton."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to LSPD officer."

    const-string v2, "Juega como un agente del LSPD."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Michael De Santa."

    const-string v2, "Juega como Michael De Santa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Mountain Lion."

    const-string v2, "Juega como puma."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to NOOSE SWAT."

    const-string v2, "Juega como agente NOOSE SWAT."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Switch player model to Trevor Philips."

    const-string v2, "Juega como Trevor Philips."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "System clock overlay (Class A) plus in-game time, pause & world speed."

    const-string v2, "Reloj del sistema (clase A), hora del juego, pausa y velocidad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Target X world coordinate."

    const-string v2, "Coordenada X de destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Target Y world coordinate."

    const-string v2, "Coordenada Y de destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Target Z world elevation."

    const-string v2, "Altura Z de destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport 5 meters straight ahead."

    const-string v2, "Avanza 5 metros."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport player (and current vehicle) to map waypoint."

    const-string v2, "Lleva al jugador y su veh\u00edculo al marcador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Teleport to active mission objective marker."

    const-string v2, "Ve al objetivo de la misi\u00f3n activa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Text color of \'D4T\' (forced opaque)."

    const-string v2, "Color opaco del texto D4T."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Text color on the selected row (forced 100% opaque)."

    const-string v2, "Color opaco de la fila seleccionada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Themes, colors, transparency, UI scale, D4T toggle, navigation, search & About."

    const-string v2, "Temas, colores, transparencia, escala, bot\u00f3n D4T, navegaci\u00f3n, b\u00fasqueda e informaci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Throw snowballs from vehicle using Horn/Aim."

    const-string v2, "Lanza bolas de nieve con el claxon o al apuntar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Toggles player ped physical world collision."

    const-string v2, "Activa o desactiva la colisi\u00f3n del jugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Tows nearby vehicles behind current vehicle."

    const-string v2, "Remolca los veh\u00edculos cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Underglow neon lighting, intensity and RGB colors."

    const-string v2, "Iluminaci\u00f3n inferior, intensidad y colores RGB."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unlimited rocket boost for Rocket Voltic / Oppressor."

    const-string v2, "Impulso ilimitado para Rocket Voltic y Oppressor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Unselected row text color (forced 100% opaque)."

    const-string v2, "Color opaco del texto sin seleccionar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle damage resistance multiplier."

    const-string v2, "Multiplicador de resistencia del veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle opacity (0 invisible - 255 solid)."

    const-string v2, "Opacidad del veh\u00edculo de 0 (invisible) a 255 (opaco)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vehicle spawner, customs, repair, invincibility, handling & spawn settings."

    const-string v2, "Crea, modifica y repara veh\u00edculos. Ajusta invencibilidad, manejo y creaci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Version, target game fingerprint & online-guard status."

    const-string v2, "Versi\u00f3n, huella del juego y protecci\u00f3n en l\u00ednea."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Walk normally on the seabed with infinite oxygen."

    const-string v2, "Camina por el fondo marino con ox\u00edgeno infinito."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warp directly into your remembered personal vehicle."

    const-string v2, "Entra en tu veh\u00edculo personal guardado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warp to entered X/Y/Z coordinates."

    const-string v2, "Ve a las coordenadas X, Y y Z indicadas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warp to waypoint, mission objective, landmarks, or custom XYZ coordinates."

    const-string v2, "Ve al marcador, objetivo, lugar o coordenadas XYZ."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warps player into the driver seat of the nearest vehicle."

    const-string v2, "Entra al volante del veh\u00edculo m\u00e1s cercano."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Warps player to where bullets impact."

    const-string v2, "Ve al punto de impacto de tus balas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Weather presets, snow, wind speed, waves, rain puddles & world gravity."

    const-string v2, "Clima, nieve, viento, olas, charcos y gravedad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Wet ground puddle intensity."

    const-string v2, "Intensidad de los charcos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "World wind speed intensity."

    const-string v2, "Intensidad del viento."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "14dp minimalist rounded default (0dp for sharp classic corners; up to 16dp)."

    const-string v2, "Esquinas de 14 dp por defecto. Ajustables de 0 a 16 dp."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjust menu panel transparency (safe minimum 55%; text always stays 100% opaque)."

    const-string v2, "Opacidad m\u00ednima del 55 %. El texto permanece opaco."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Anchor menu column to the Left (default) or Right edge in landscape."

    const-string v2, "Fija el men\u00fa a la izquierda o derecha en horizontal."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Automatically adjusts any low-contrast text or accent colors to meet WCAG AA (4.5:1 / 3:1)."

    const-string v2, "Corrige el contraste del texto y los acentos seg\u00fan WCAG AA (4,5:1 o 3:1)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Background opacity of the floating D4T button (label remains opaque)."

    const-string v2, "Opacidad del bot\u00f3n D4T sin afectar al texto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static section9()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Choose Flat (minimalist default), Outlined, or Filled (classic)."

    const-string v2, "Elige plano, contorno o relleno cl\u00e1sico."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Diameter/height of the floating D4T button (default 48dp)."

    const-string v2, "Tama\u00f1o del bot\u00f3n D4T (48 dp por defecto)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Display menu as a thumb-friendly Bottom Sheet or Full-Width Panel in portrait."

    const-string v2, "Usa el panel inferior o el ancho completo en vertical."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Drill-Down (classic submenus) or expandable Accordion list."

    const-string v2, "Elige submen\u00fas cl\u00e1sicos o lista desplegable."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Horizontal inset offset from safe edge (dp). Tap value to type exact number."

    const-string v2, "Margen horizontal en dp. Toca para introducir el valor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loads and validates a JSON theme file via the Android system file picker."

    const-string v2, "Abre y valida un tema JSON con el selector de Android."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Outline stroke width around the D4T button (0-4dp)."

    const-string v2, "Grosor del borde de D4T (0\u20134 dp)."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset all colors, button styles, and D4 badge appearance to Midnight Cyan default?"

    const-string v2, "\u00bfRestaurar colores, botones e insignia al tema Cian medianoche?"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Reset all trainer settings, HUD toggles, and theme to factory defaults?"

    const-string v2, "\u00bfRestablecer ajustes, HUD y tema del trainer?"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Resets all trainer toggles, layout preferences, and theme settings to defaults."

    const-string v2, "Restablece opciones, dise\u00f1o y tema."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Restores Midnight Cyan default theme, 18dp corners, 100% scale and default D4 badge."

    const-string v2, "Restaura Cian medianoche, esquinas de 18 dp, escala del 100 % e insignia original."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Saves the current theme as a portable JSON file via the Android system file picker."

    const-string v2, "Guarda el tema en JSON con el selector de Android."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Shape of the floating D4T button."

    const-string v2, "Forma del bot\u00f3n flotante D4T."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Uniformly scales menu width, row height (~56dp at 100%) and text size (16sp at 100%)."

    const-string v2, "Ajusta ancho, filas y texto. Al 100 %, las filas miden unos 56 dp y el texto 16 sp."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Vertical inset offset from safe edge (dp). Tap value to type exact number."

    const-string v2, "Margen vertical en dp. Toca para introducir el valor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 TRAINER V2.6 (Android Touchscreen & Gamepad Trainer)"

    const-string v2, "D4 TRAINER V2.6 (pantalla t\u00e1ctil y mando Android)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Class A active; Class B requires verified arm64 native bridge on offline Story mode."

    const-string v2, "Clase A activa. La B requiere puente ARM64 verificado en modo Historia sin conexi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "D4 TRAINER performs zero network calls, zero analytics, and zero data collection."

    const-string v2, "D4 TRAINER no realiza llamadas de red ni recopila datos o estad\u00edsticas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Live offline/online detection status from :game process."

    const-string v2, "Estado de conexi\u00f3n en vivo del proceso :game."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Verified package, versionCode, build-stamp, and libgtav.so fingerprint."

    const-string v2, "Paquete, versi\u00f3n, sello y huella de libgtav.so verificados."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "100x player weapon damage."

    const-string v2, "Multiplica por 100 el da\u00f1o de tus armas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adds $1,000,000 to current Story protagonist."

    const-string v2, "A\u00f1ade $1 000 000 al protagonista actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adds $100,000 to current Story protagonist."

    const-string v2, "A\u00f1ade $100 000 al protagonista actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts hold distance smoothly."

    const-string v2, "Ajusta suavemente la distancia de sujeci\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts in-game aspect ratio override live."

    const-string v2, "Cambia la relaci\u00f3n de aspecto en vivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts movement speed multiplier on the fly."

    const-string v2, "Cambia el multiplicador de movimiento al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts ped clothing wetness height (0 = dry, 2 = soaked)."

    const-string v2, "Altura de la humedad en la ropa. 0 seca, 2 empapada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts transparency of selected entity."

    const-string v2, "Ajusta la transparencia de la entidad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Adjusts world simulation speed (0.1x slow-motion to 1.0x normal)."

    const-string v2, "Velocidad de simulaci\u00f3n de 0,1\u00d7 a 1\u00d7."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously bounces nearby vehicles."

    const-string v2, "Hace saltar continuamente los veh\u00edculos cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Closes all open doors, hood & trunk."

    const-string v2, "Cierra puertas, cap\u00f3 y maletero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clears nearby vehicles, pedestrians, cops & projectiles."

    const-string v2, "Despeja veh\u00edculos, peatones, polic\u00edas y proyectiles cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clears blood, dirt & wetness."

    const-string v2, "Elimina sangre, suciedad y humedad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clears all weapons from player."

    const-string v2, "Quita todas las armas del jugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cleanly exits the active flight or camera mode."

    const-string v2, "Sale del vuelo o c\u00e1mara activos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Clean cinematic screenshot mode hiding all HUD elements."

    const-string v2, "Oculta el HUD para hacer capturas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Changes tint of current weapon."

    const-string v2, "Cambia el color del arma actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Changes ped movement/walking clipset."

    const-string v2, "Cambia la forma de caminar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Changes facial expression mood."

    const-string v2, "Cambia la expresi\u00f3n facial."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Changes GTA V sky cloud formation."

    const-string v2, "Cambia las nubes del cielo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Central LSC Garage."

    const-string v2, "Taller central de LSC."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cancels active scenario immediately."

    const-string v2, "Cancela el escenario actual."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Calls down an immediate meteor strike nearby."

    const-string v2, "Provoca un impacto de meteorito cercano."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Bursts all tyres on current vehicle."

    const-string v2, "Revienta todos los neum\u00e1ticos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Brings current vehicle to an immediate dead stop."

    const-string v2, "Detiene el veh\u00edculo al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the vehicle trunk."

    const-string v2, "Arranca el maletero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the vehicle hood."

    const-string v2, "Arranca el cap\u00f3."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the Rear Right door."

    const-string v2, "Arranca la puerta trasera derecha."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the Rear Left door."

    const-string v2, "Arranca la puerta trasera izquierda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the Front Right door."

    const-string v2, "Arranca la puerta delantera derecha."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Breaks off the Front Left door."

    const-string v2, "Arranca la puerta delantera izquierda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blasts any vehicle, ped, or object you shoot sky-high."

    const-string v2, "Lanza al aire al veh\u00edculo, personaje u objeto alcanzado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Blaine County Runway."

    const-string v2, "Pista de Blaine County."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Beach Clothing Store."

    const-string v2, "Tienda de ropa de playa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Automatically fires a lethal headshot whenever you free-aim at an NPC."

    const-string v2, "Dispara a la cabeza al apuntar manualmente a un personaje."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attaches suppressor, scope, flashlight & extended mag."

    const-string v2, "Instala silenciador, mira, linterna y cargador ampliado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Attaches selected entity onto player or vehicle."

    const-string v2, "Vincula la entidad al jugador o veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Applies visual screen timecycle filters."

    const-string v2, "Aplica filtros visuales de pantalla."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Applies random clothing."

    const-string v2, "Elige ropa al azar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Applies custom RGB paint preset or resets to standard."

    const-string v2, "Aplica pintura RGB o restaura la original."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously cycles RGB colors across all 4 underglow neons."

    const-string v2, "Alterna los colores RGB de los cuatro neones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously emits selected effect on player or vehicle."

    const-string v2, "Repite el efecto en el jugador o veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously launches fireworks in the sky."

    const-string v2, "Lanza fuegos artificiales sin parar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously syncs GTA V time with your device clock."

    const-string v2, "Sincroniza el reloj del juego con el dispositivo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Continuously triggers meteor impacts nearby."

    const-string v2, "Provoca impactos de meteoritos continuos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Control FreeCam, No-Clip, Vehicle Fly, Spooner, Gravity & Forge Gun directly with gamepad."

    const-string v2, "Usa el mando con c\u00e1mara libre, vuelo, Spooner y las pistolas de gravedad y Forge."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Control doors, hood, trunk, front/rear bumpers, windows, roof & vehicle parts."

    const-string v2, "Controla puertas, cap\u00f3, maletero, parachoques, cristales y techo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Controls left/right/hazard turn signals."

    const-string v2, "Controla intermitentes y luces de emergencia."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Creates a duplicate of selected entity."

    const-string v2, "Duplica la entidad seleccionada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Creates massive fiery blasts on bullet impact."

    const-string v2, "Provoca grandes explosiones al impactar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles between driver & passenger seats in your current vehicle."

    const-string v2, "Alterna entre asientos de conductor y pasajeros."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles brake upgrade levels."

    const-string v2, "Cambia la mejora de frenos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles chassis & roll cage mods."

    const-string v2, "Cambia el chasis y la jaula."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles custom vehicle horns."

    const-string v2, "Cambia el claxon."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles exhaust mods."

    const-string v2, "Cambia el escape."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles front bumper mods."

    const-string v2, "Cambia el parachoques delantero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles glasses prop."

    const-string v2, "Cambia las gafas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles grille mods."

    const-string v2, "Cambia la rejilla."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles hair/head drawable."

    const-string v2, "Cambia el pelo o la cabeza."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles hat prop."

    const-string v2, "Cambia el sombrero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles hood mods."

    const-string v2, "Cambia el cap\u00f3."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles jacket/top drawable."

    const-string v2, "Cambia la camiseta o chaqueta."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles left/right fender mods."

    const-string v2, "Cambia los guardabarros."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles legs drawable."

    const-string v2, "Cambia los pantalones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles rear bumper mods."

    const-string v2, "Cambia el parachoques trasero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles rim styles in selected wheel category."

    const-string v2, "Cambia las llantas de la categor\u00eda elegida."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles roof mods."

    const-string v2, "Cambia el techo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles shoes drawable."

    const-string v2, "Cambia el calzado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles side skirt mods."

    const-string v2, "Cambia los faldones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles suspension height & stiffness."

    const-string v2, "Ajusta la altura y rigidez de la suspensi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles torso drawable."

    const-string v2, "Cambia el torso."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles transmission upgrades."

    const-string v2, "Cambia la transmisi\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles vehicle liveries."

    const-string v2, "Cambia el dise\u00f1o de la carrocer\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Cycles vehicle spoiler mods."

    const-string v2, "Cambia el aler\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Dedicated precision builder HUD: Pick, Rotate, Near/Far, Freeze in mid-air, Snap to ground & Delete."

    const-string v2, "Panel de precisi\u00f3n para tomar, girar, acercar, alejar, fijar, colocar y borrar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deletes all Spooner-spawned entities."

    const-string v2, "Borra todas las entidades creadas por Spooner."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Deletes currently selected entity."

    const-string v2, "Borra la entidad seleccionada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detach camera and explore freely using simplified Move/Look/Altitude/TP Touch Controls."

    const-string v2, "Explora con controles t\u00e1ctiles de movimiento, mirada, altura y destino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detaches the front bumper from your vehicle."

    const-string v2, "Quita el parachoques delantero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detaches the rear bumper from your vehicle."

    const-string v2, "Quita el parachoques trasero."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Detonates nearby traffic vehicles around you."

    const-string v2, "Hace explotar los veh\u00edculos cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables critical headshot damage."

    const-string v2, "Evita el da\u00f1o cr\u00edtico en la cabeza."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Displays cosmetic wanted stars."

    const-string v2, "Muestra estrellas de b\u00fasqueda simuladas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "East LS LSC Garage."

    const-string v2, "Taller LSC del este de Los Santos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "East Vinewood Casino."

    const-string v2, "Casino de East Vinewood."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Eastern seabed glowing hatch."

    const-string v2, "Escotilla luminosa al este bajo el mar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Eliminates hostile enemies automatically."

    const-string v2, "Elimina enemigos autom\u00e1ticamente."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enable controller menu navigation and custom gamepad triggers."

    const-string v2, "Permite navegar y configurar atajos con el mando."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables Xenon headlights."

    const-string v2, "Activa los faros de xen\u00f3n."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables green Night Vision."

    const-string v2, "Activa la visi\u00f3n nocturna verde."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables heat-signature Thermal Vision."

    const-string v2, "Muestra las firmas t\u00e9rmicas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables or disables gravity on selected entity."

    const-string v2, "Alterna la gravedad de la entidad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables or disables physical collision."

    const-string v2, "Alterna las colisiones."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enables turbocharger tuning."

    const-string v2, "Activa el turbo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Enlarges the radar minimap continuously."

    const-string v2, "Mantiene el radar ampliado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Equips main and reserve parachutes immediately."

    const-string v2, "Equipa paraca\u00eddas principal y de reserva."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Equips scuba breathing & prevents drowning underwater."

    const-string v2, "Equipa el respirador y evita el ahogamiento."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Extreme skydiving altitude above Downtown."

    const-string v2, "Salto de gran altura sobre el centro."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fairground & Ferris Wheel."

    const-string v2, "Feria y noria."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fireproof flames on player & vehicle."

    const-string v2, "Llamas sin da\u00f1o en el jugador y el veh\u00edculo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fires RPGs, Grenades, Flares, Fireworks, Snowballs, Railguns or Molotovs from any gun."

    const-string v2, "Dispara cohetes, granadas, bengalas, fuegos, nieve, proyectiles de riel o molotov con cualquier arma."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fires an instant colorful burst of fireworks overhead."

    const-string v2, "Lanza fuegos artificiales de colores sobre ti."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fires selected vehicle out of your weapon."

    const-string v2, "Dispara el veh\u00edculo elegido."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fly any vehicle with custom on-screen Touch Controls."

    const-string v2, "Pilota cualquier veh\u00edculo con controles t\u00e1ctiles."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Fly straight toward where you look on foot."

    const-string v2, "Vuela hacia donde mires al ir a pie."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Forum Drive, Strawberry."

    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freezes nearby NPCs in place (unfreezes when turned off)."

    const-string v2, "Inmoviliza a personajes cercanos y los libera al desactivar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Freezes the in-game sun & time of day."

    const-string v2, "Detiene el sol y la hora."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Gamepad button combo used to open or close the Trainer menu."

    const-string v2, "Combinaci\u00f3n del mando para abrir o cerrar el men\u00fa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hides minimap cleanly."

    const-string v2, "Oculta el minimapa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hides or shows selected entity."

    const-string v2, "Alterna la visibilidad de la entidad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Hides your equipped weapon model."

    const-string v2, "Oculta el arma equipada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Highest helipad in Los Santos."

    const-string v2, "Helipuerto m\u00e1s alto de Los Santos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Holds and sips coffee."

    const-string v2, "Bebe caf\u00e9."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Iconic Vinewood Hills sign."

    const-string v2, "Cartel de Vinewood Hills."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immediately stops explosion or vehicle camera shake."

    const-string v2, "Detiene las sacudidas por explosiones o veh\u00edculos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Disables all explosion, vehicle, weapon & script camera shake."

    const-string v2, "Evita sacudidas por explosiones, veh\u00edculos, armas y scripts."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to drowning underwater."

    const-string v2, "Evita ahogarse."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to explosions & RPGs."

    const-string v2, "Protege de explosiones y cohetes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to fire & flames."

    const-string v2, "Protege del fuego."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to gunfire damage."

    const-string v2, "Protege de los disparos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to punches & melee attacks."

    const-string v2, "Protege de golpes y ataques cuerpo a cuerpo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Immune to vehicle crashes & falls."

    const-string v2, "Protege de choques y ca\u00eddas."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Increases swimming speed."

    const-string v2, "Aumenta la velocidad al nadar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Increases vehicle top speed multiplier."

    const-string v2, "Aumenta la velocidad m\u00e1xima."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Installs max Engine, Brakes, Transmission, Suspension, Armor, Turbo & Xenon."

    const-string v2, "Mejora motor, frenos, transmisi\u00f3n, suspensi\u00f3n, blindaje, turbo y xen\u00f3n al m\u00e1ximo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Instant unlimited recharge for Oppressor, Vigilante & Rocket Voltic."

    const-string v2, "Recarga inmediata e ilimitada para Oppressor, Vigilante y Rocket Voltic."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Instantly eliminates hostile enemies around you."

    const-string v2, "Elimina a los enemigos cercanos al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Jumps directly between quick category tabs."

    const-string v2, "Cambia directamente de categor\u00eda."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Kills player ped immediately."

    const-string v2, "Mata al personaje al instante."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "LSIA LSC Garage."

    const-string v2, "Taller LSC del aeropuerto."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launches entity in Gravity Gun or snaps to ground in Forge Gun."

    const-string v2, "Lanza con gravedad o ajusta al suelo con Forge."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launches nearby traffic vehicles into the air."

    const-string v2, "Lanza al aire los veh\u00edculos cercanos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Launches selected ped or animal out of your weapon."

    const-string v2, "Dispara el personaje o animal seleccionado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Lies down sunbathing."

    const-string v2, "Toma el sol tumbado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Listen to GTA V radio on foot."

    const-string v2, "Escucha la radio a pie."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Load North Yankton, Aircraft Carrier, Super Yacht & Interiors."

    const-string v2, "Carga North Yankton, portaaviones, superyate e interiores."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loads Aircraft Carrier IPL and teleports."

    const-string v2, "Carga el portaaviones y te lleva all\u00ed."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loads Cargo Ship IPL and teleports."

    const-string v2, "Carga el buque y te lleva all\u00ed."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loads North Yankton IPL and teleports."

    const-string v2, "Carga North Yankton y te lleva all\u00ed."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Loads Super Yacht IPL and teleports."

    const-string v2, "Carga el superyate y te lleva all\u00ed."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Locks held Forge entity frozen in space."

    const-string v2, "Fija en el aire la entidad de Forge."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Locks player position in place."

    const-string v2, "Inmoviliza al jugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Looks through binoculars."

    const-string v2, "Mira por los prism\u00e1ticos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Los Santos Customs, Ammu-Nation & Clothing Stores."

    const-string v2, "Los Santos Customs, Ammu-Nation y tiendas de ropa."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Luxury Clothing Store."

    const-string v2, "Tienda de lujo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Makes citizens riot across Los Santos."

    const-string v2, "Provoca disturbios en Los Santos."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Makes selected entity indestructible."

    const-string v2, "Hace indestructible la entidad."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Marks current vehicle as player-owned & releases mission lock so it saves cleanly in safehouse garages."

    const-string v2, "Asigna el veh\u00edculo al jugador y quita el bloqueo de misi\u00f3n para guardarlo en garajes."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Maze Bank Roof, Vinewood Sign, Pier, High Altitude & Underwater."

    const-string v2, "Maze Bank, Vinewood, muelle, alturas y fondo marino."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Michael, Franklin, Trevor & Floyd safehouses."

    const-string v2, "Refugios de Michael, Franklin, Trevor y Floyd."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Moves selected entity in front of player."

    const-string v2, "Coloca la entidad delante del jugador."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Multiplies vehicle engine torque."

    const-string v2, "Multiplica el par del motor."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Navigate Trainer rows and adjust values with the Left Analog Stick as well as D-Pad."

    const-string v2, "Navega y cambia valores con la palanca izquierda o la cruceta."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Navigate rows up and down or adjust option/slider values left and right."

    const-string v2, "Sube y baja por las filas. Usa izquierda y derecha para ajustar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Never run out of reserve ammunition."

    const-string v2, "Munici\u00f3n de reserva ilimitada."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Normal, Always On, High Beams, or Off."

    const-string v2, "Normal, siempre encendido, luces largas o apagado."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Normal, Metallic, Pearl, Matte, Metal, or Chrome."

    const-string v2, "Normal, metalizado, perlado, mate, metal o cromo."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Northern ocean seabed UFO wreck."

    const-string v2, "Restos de un OVNI en el fondo marino del norte."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/d4trainer/plus/Spanish;->MAP:Ljava/util/Map;

    const-string v1, "Open interactive Move/Rotate/Grab/Clone/Lock/Drop/Delete Touch Pad for Spooner."

    const-string v2, "Abre los controles de Spooner para mover, girar, agarrar, clonar, fijar, soltar y borrar."

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
