# Pokémon Z Mods

[Español](README.md) · [English](README.en.md) · [Français](README.fr.md)

Mod de desafíos configurables para las ediciones española, inglesa y francesa de **Pokémon Z**. Añade Nuzlocke forzado, Random y Randomlocke desde la primera partida, asistentes de configuración, ayudas de aprendizaje en combate y una tabla de tipos integrada.

> Este repositorio no incluye Pokémon Z, ROMs, ejecutables, gráficos, música, partidas guardadas ni otros recursos del juego. Necesitas una copia obtenida legalmente de una edición compatible.

La versión **1.1.11** permite reactivar manualmente un Nuzlocke terminado desde cualquier mapa. [Novedades y configuración](https://github.com/Calatravo/pokemon_mods/releases/tag/v1.1.11).

## Instalación rápida en Windows

1. Cierra el juego y haz una copia de seguridad de su carpeta y de tus partidas.
2. Descarga `Pokemon-Z-Mods-v1.1.11.zip` desde [la última release](https://github.com/Calatravo/pokemon_mods/releases/latest) y descomprímelo.
3. En Windows, haz doble clic en `Install Pokemon Z Mods.cmd` y selecciona la carpeta que contiene `Game.exe`.

También puedes usar PowerShell, cambiando la ruta por la de tu instalación:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -GamePath "C:\Juegos\Pokemon Z V2.18" -Language auto
```

`auto` detecta la edición por sus archivos (aunque se haya renombrado la carpeta) y selecciona el idioma y perfil compatibles. También se puede indicar `-Language es`, `-Language en` o `-Language fr`. El instalador copia el mod a `Mods\HardcoreNuzlocke`, guarda copias de seguridad de `preload.rb` y `mkxp.json`, activa el cargador y corrige el wrapper Zlib defectuoso incluido en 2.12/2.13. **No modifica `Data\Scripts.rxdata`.** Puedes volver a ejecutar el mismo comando para actualizar el mod.

Consulta [PLATFORMS.md](PLATFORMS.md) para Android/JoiPlay, Steam Deck, Linux, macOS y el estado de iOS, o [INSTALL.md](INSTALL.md) para la instalación manual, verificación, actualización, solución de problemas y desinstalación.

## Instalación en Android

### Instalador sencillo para JoiPlay y Kirin

Descarga el [instalador Android v1.1.11 (.apk)](https://github.com/Calatravo/pokemon_mods/releases/download/v1.1.11/Pokemon-Z-Mods-v1.1.11-Android-Installer.apk). Selecciona la carpeta del juego, confirma su edición y pulsa **Instalar / actualizar mod**. Incluye el mod, copias de seguridad y una comprobación de carga. La APK es **experimental**: JoiPlay se ha probado en Android virtual; Kirin sigue sin validarse. [Código e instrucciones del instalador](installer/android/README.md).

> La versión 1.1.3 incluye las correcciones comprobadas en JoiPlay. Los ZIP 1.1.2 ya publicados no incluyen esas correcciones y fallaron al cargar el mod en el entorno probado. Consulta el [informe de comprobaciones](docs/android-validation.md).

1. Instala [JoiPlay y RPG Maker Plugin](https://joiplay.net/), o Kirin si quieres probarlo. Descomprime primero Pokémon Z en una carpeta accesible, por ejemplo `Documents/PokemonZ`.
2. Cierra el juego y conserva una copia de tus partidas. Instala y abre la APK **Pokémon Z Mods**.
3. Pulsa **Elegir carpeta del juego**, entra en la carpeta que contiene directamente `Game.exe` y concede acceso a esa carpeta. No selecciones el ZIP ni `Mods`.
4. Confirma la edición: **Español 2.18 / 2.19**, **English 2.13** o **Français 2.12 + Patch 1**. Es la edición del juego, no el idioma que quieras para los menús.
5. Pulsa **Instalar / actualizar mod**. El instalador guarda una copia en `PokemonZMods-backups/fecha-hora/` y conserva las partidas y `Data/Scripts.rxdata`.
6. En JoiPlay pulsa `+` y añade `Game.exe`. Si pide el **RTP de RPG Maker XP**, descárgalo desde [RPG Maker](https://www.rpgmakerweb.com/run-time-package) e impórtalo desde **Settings → Import Runtime Packages → RPG Maker XP** en JoiPlay. No necesitas ejecutar ese instalador de Windows en Android. En Kirin, añade la misma carpeta del juego a su biblioteca.
7. Abre el juego, ciérralo y vuelve a la APK para pulsar **Comprobar instalación**. La carga queda confirmada cuando aparecen `PASS (14 hooks)` y `Compatibility profile PASS`.

| Elegir la carpeta que contiene Game.exe | Instalar y conservar una copia | Comprobar la carga después de jugar |
| --- | --- | --- |
| ![Selector Android dentro de la carpeta del juego](docs/screenshots/android/installer-folder.png) | ![Instalación terminada con copia de seguridad](docs/screenshots/android/installer-complete.png) | ![Carga del mod confirmada en JoiPlay](docs/screenshots/android/installer-verified.png) |

### Dónde se activa Randomlocke

Inicia una partida nueva y avanza por la introducción y la selección inicial de Nuzlocke. **Los asistentes no aparecen en la pantalla de título.** Si eliges Nuzlocke, configura sus reglas; después se ofrece activar Random. Activa ambos para jugar Randomlocke. En la pantalla «¿ENTENDIDO?» de los consejos del juego, selecciona **Sí** para continuar; **No** repite los consejos.

Estas capturas son de una prueba real en JoiPlay con el cargador corregido:

![Pregunta de activación de Random después de la selección inicial](docs/screenshots/android/joiplay-random-prompt.png)

![Asistente de configuración Random funcionando en JoiPlay](docs/screenshots/android/joiplay-random-settings.png)

### Comprobaciones y estado de Kirin

**JoiPlay 1.22.001 + RPG Maker Plugin 1.23.00:** arranque, carga de los 14 componentes y asistente Random comprobados con la edición española 2.18 en un Android virtual. Esto no equivale a una partida completa ni confirma todavía las otras ediciones en Android.

**Kirin 0.3.5 y 0.4.0-beta4:** compatibilidad sin confirmar. En el emulador Android 16.1, incluso con 8 GB y 8 núcleos, el motor falla antes de cargar el mod. El segundo emulador Android 13 rechaza la APK ARM64 por arquitectura incompatible. No se ha validado en un teléfono ARM64 real. El instalador puede preparar los archivos para Kirin, pero no corrige ese fallo del motor.

Si faltan opciones tras la introducción, conserva `Mods/HardcoreNuzlocke/nuzlocke.log` e indica las versiones del juego, mod y reproductor. En Opciones también deben aparecer los menús de desafíos, ayudas de combate y tabla de tipos. Ver [entorno, resultados y límites de la prueba](docs/android-validation.md).

Para instalar sin APK, prepara el juego en un PC con el instalador de la **versión 1.1.11** y copia la carpeta resultante al móvil. La estructura debe contener `Game.exe`, `preload.rb` y `Mods/HardcoreNuzlocke/loader.rb` en sus rutas correspondientes; no dentro de otra carpeta con el nombre del ZIP. Consulta [INSTALL.md](INSTALL.md).

## Configuración inicial y guardado

Nuzlocke y Random se pueden elegir desde la primera partida; ya no es necesario completar antes el juego. Después de la pregunta inicial de Nuzlocke, el mod abre su configuración si se ha elegido **Sí** y, a continuación, siempre pregunta si se desea activar Random. Si se acepta, abre también el asistente Random.

Esto permite comenzar en cualquiera de los cuatro modos:

- **Partida normal:** Nuzlocke y Random desactivados.
- **Nuzlocke:** solo están activas las reglas Locke.
- **Random:** solo está activo el randomizador.
- **Randomlocke:** Nuzlocke y Random funcionan a la vez.

Cada asistente muestra todas sus opciones, con los ajustes habituales ya preseleccionados. Al elegir una opción aparece su explicación, el efecto sobre la partida y una confirmación **Sí/No** para activarla o desactivarla. `Aplicar y continuar` guarda la configuración.

La configuración de Nuzlocke y Random queda vinculada y bloqueada en ese guardado una vez iniciada la partida. Las ayudas para novatos y de combate se pueden cambiar en cualquier momento; los rescates opcionales descritos abajo son una excepción explícita a la muerte permanente.

## Recuperar una run terminada por un combate mental

El sueño de la Liga y el entrenamiento mental con Ferrofaz en prisión están exentos de muerte permanente y derrota del reto. La exención se limita a esos dos eventos; perder otros combates sigue aplicando las reglas normales.

Si tu run ya terminó por ese fallo, actualiza el mod a **1.1.11**, carga el mismo guardado y entra en **Pausa → Desafíos → Reparar derrota en combate mental**. Lee el aviso, confirma el Pokémon afectado y guarda normalmente. Se reactiva el mismo Nuzlocke y se recupera únicamente la última falsa baja; se conservan reglas, capturas, Random y muertes anteriores. No consume revivir.

Si la reparación no reconoce la derrota, incluso al volver al pueblo, abre **Pausa → Desafíos → Reactivar Nuzlocke manualmente**. Puedes conservar todas las bajas si tienes un Pokémon vivo en el equipo o recuperar la última si el mod identifica al Pokémon en el equipo o el PC. Revisa el nombre, confirma dos veces y guarda. La reactivación queda registrada y conserva las reglas, las capturas, las zonas usadas, Random y las bajas anteriores.

Los guardados antiguos solo registraban la zona, por lo que debes confirmar que la derrota fue realmente en uno de esos eventos. La reparación requiere conservar el Pokémon identificado por la última baja. Si no hay datos compatibles, no modifica la partida; no reinicia derrotas normales. No es necesario empezar otra partida.

## Ayudas configurables para novatos

Al terminar la configuración inicial se pregunta **«¿Quieres activar alguna ayuda para novatos?»**. **Sí** abre el menú y **No** continúa con las ayudas nuevas desactivadas. También está disponible en partidas ya empezadas desde **Opciones → Ayudas para novatos** y **Pausa → Desafíos → Ayudas para novatos**. Cada cambio muestra una explicación y pide confirmación. Guarda la partida normalmente para conservar los ajustes y los usos gastados.

| Ayuda | Valores | Funcionamiento |
| --- | --- | --- |
| **Revivir por gimnasio** | 0–10; inicial 0 | Rescates gratuitos de Pokémon muertos en un Nuzlocke en curso, fuera de combate. Hay un cupo antes de la primera medalla y se renueva con cada medalla nueva, sin acumular sobrantes. Cambiar el cupo conserva los usos gastados. |
| **Revivir Pokémon** | Acción con confirmación | Selecciona un Pokémon del equipo o del Cementerio. Recupera PS y estado, conserva el historial de muerte y gasta un rescate. Si está en una caja, retíralo después desde el PC. No restaura PP ni reabre una run terminada por derrota de todo el equipo. |
| **Curación tras combate** | Desactivada, 25%, 50% o 100% | Tras ganar o capturar, añade ese porcentaje de los PS máximos a los Pokémon vivos del equipo al volver al mapa. No actúa tras huir o perder. |
| **Curar estados tras combate** | Desactivada inicialmente | Tras ganar o capturar, cura los estados de los Pokémon vivos del equipo al volver al mapa. No revive ni restaura PP. |
| **Experiencia de combate** | x1 inicial, x1.5 o x2 | Multiplica la experiencia de combate y captura, respetando los topes Nuzlocke y los límites del juego. No afecta a Caramelos Raros ni a experiencia fuera de combate. |
| **Ayudas de combate** | Interruptores individuales | Acceso a ficha de ataque, eficacia, multiplicadores exactos, ayuda al cambiar, aviso de inmunidades y tipos del rival. Conservan sus ajustes existentes. |
| **Tabla de tipos** | Consulta | Acceso a debilidades, resistencias e inmunidades. |

Las ayudas de curación y experiencia funcionan también en partidas normales y Random. Los rescates son exclusivos del Nuzlocke/Randomlocke y no consumen objetos Revivir de la mochila. Los ajustes nuevos y el cupo se guardan por partida; actualizar una partida existente no activa ayudas automáticamente ni vuelve a mostrar el asistente inicial.

## Nuzlocke forzado

### Reglas obligatorias

Estas tres reglas siempre están activas en el modo Nuzlocke forzado y no se pueden desmarcar:

| Regla | Qué hace |
| --- | --- |
| **Muerte permanente** | Cuando un Pokémon del equipo llega a 0 PS queda marcado como muerto y se traslada automáticamente a `CEMENTERIO`. Solo puede recuperarse gastando un rescate si se han configurado revivir en Ayudas para novatos. |
| **Primer encuentro** | Solo se puede capturar el primer encuentro válido de cada zona. Si se debilita o se huye, la oportunidad queda registrada como perdida. Los duplicados y shiny exentos se resuelven antes de decidir cuál es el primer encuentro válido. |
| **Una captura por zona** | Cada zona lógica dispone de una sola captura normal. Los mapas agrupados como una misma zona comparten su estado, salvo que las opciones de métodos o subzonas indiquen lo contrario. |

### Opciones configurables

| Opción | Valor inicial | Qué hace |
| --- | --- | --- |
| **Cláusula dupes (línea evolutiva)** | Activada | Si ya se obtuvo cualquier miembro de la línea evolutiva del encuentro, este se ignora, no consume la zona y su captura se bloquea para permitir buscar otro encuentro. Por ejemplo, haber obtenido un Pidgey convierte también a Pidgeotto y Pidgeot en duplicados. |
| **Cláusula de especie exacta** | Activada | Una especie que ya se obtuvo se considera repetida y no consume el primer encuentro. Comprueba la especie exacta, aunque no se aplique la comprobación de toda la línea evolutiva. |
| **Cláusula shiny** | Activada | Permite capturar un Pokémon shiny aunque la zona ya esté usada. Se registra como captura extra y no sustituye ni consume la captura normal de la zona. |
| **Topes de nivel** | Activada | Limita la experiencia según el progreso de la historia y evita superar el tope actual. La secuencia configurada es nivel 17, 27, 36, 42, 50, 56, 70, 75, 80, 85, 94 y 100. |
| **Sin objetos en combate** | Activada | Bloquea objetos de curación, potenciadores y otros objetos de la mochila durante el combate. Las Poké Balls siguen disponibles cuando la captura es legal; los objetos equipados no se eliminan. |
| **Estilo Fijo** | Activada | Fuerza el estilo de combate Fijo. Al derrotar a un Pokémon rival no se ofrece un cambio gratuito antes de que entre el siguiente. |
| **Los regalos consumen zona** | Desactivada | Si se activa, Pokémon regalados y huevos consumen la oportunidad de la zona donde se reciben. Si esa zona ya está usada, el regalo se bloquea; las cláusulas de duplicados y shiny también se respetan. Desactivada, los regalos y huevos son capturas exentas. |
| **Los estáticos consumen zona** | Activada | Hace que Pokémon visibles, estáticos o iniciados mediante un evento cuenten como el encuentro de la zona. Si se desactiva, esos encuentros quedan exentos. |
| **Hierba/agua/pesca comparten zona** | Activada | Hierba, cuevas, Surf y pesca usan una única oportunidad de captura para el lugar. Si se desactiva, cada método de encuentro dispone de su propia oportunidad. |
| **Cada submapa cuenta aparte** | Desactivada | Si se activa, cada mapa interno, planta o piso se trata como una zona independiente. Desactivada, los pisos y tramos configurados como el mismo lugar comparten la captura. |

### Aplicación de las reglas y seguimiento

- Una Poké Ball usada sobre una captura no permitida se devuelve y el juego explica por qué se ha bloqueado.
- En un encuentro doble solo cuenta el primer Pokémon válido; shiny y duplicados se tratan conforme a sus cláusulas.
- Al activar la run se registran las especies que el jugador ya posee para que las cláusulas de duplicados sean coherentes.
- El Cementerio guarda nombre, especie, nivel, lugar y fecha de cada baja. Los Pokémon muertos no se pueden retirar ni mover de nuevo al equipo.
- Si no queda ningún Pokémon capaz de combatir, la run se marca como terminada. El historial se conserva y el guardado no queda inutilizado.
- `Progreso Nuzlocke` muestra estado de la run, zona actual, capturas, encuentros perdidos, shiny extra, muertes y tope de nivel.
- `Registro de zonas` muestra el estado de cada lugar, su primer encuentro y la captura conseguida, si la hubo.

La agrupación concreta de mapas en zonas se puede adaptar en [`Config/areas.rb`](mod/HardcoreNuzlocke/Config/areas.rb), y los valores iniciales y topes están en [`Config/rules.rb`](mod/HardcoreNuzlocke/Config/rules.rb).

El combate introductorio de Bidoof tras elegir el inicial está exento de muerte permanente y derrota del reto. El inicial recupera sus PS si cae; los combates posteriores aplican las reglas normales. Con movimientos random activados, el inicial recibe su repertorio aleatorio respetando el nivel y la progresividad.


## Modo Random

Al aplicar Random se generan y guardan las tablas necesarias para esa partida. Las elecciones quedan bloqueadas para que especies, evoluciones, habilidades y demás resultados sean consistentes durante todo el guardado. La selección de generaciones se aplica antes de generar los iniciales.

| Ajustes | Entrenadores, líderes y jefes |
| --- | --- |
| Semi Random activado | Conserva equipos y ataques normales; la opción Movimientos random no anula Semi Random. |
| Conservar equipos de entrenadores activado + Semi Random desactivado | Entrenadores, rivales y líderes mantienen sus equipos, habilidades, ataques, tipos y objetos originales para la dificultad elegida. El jugador conserva sus opciones random; los jefes salvajes siguen sus reglas random. |
| Ambas opciones anteriores desactivadas + Movimientos random activado | Aplica los movimientos aleatorios también a los ataques prefijados del rival. |
| Ambas opciones anteriores desactivadas + Movimientos random desactivado | Conserva movimientos normales o prefijados; las especies siguen las reglas Random del juego. |

**Full Random** en el apartado Habilidades se refiere solo a las habilidades. Para randomizar ataques de entrenadores, desactiva Semi Random y Conservar equipos de entrenadores y activa Movimientos random. No es necesario reiniciar una run que ya tenía esa configuración para aplicar el arreglo 1.1.7; las opciones de una partida iniciada siguen bloqueadas.

### Habilidades

Es una opción de tres estados, no un simple interruptor:

| Modo | Valor inicial | Qué hace |
| --- | --- | --- |
| **Full Random** | Seleccionado | Cada especie recibe habilidades nuevas aleatorias. Es la variante con más cambios. |
| **Mapeo consistente** | No seleccionado | Sustituye cada habilidad original por otra habilidad aleatoria mediante un mapeo estable: la misma habilidad de origen produce siempre el mismo reemplazo dentro de la partida. |
| **Sin randomizar** | No seleccionado | Conserva las habilidades normales de las especies. |

### Opciones configurables

| Opción | Valor inicial | Qué hace |
| --- | --- | --- |
| **Random progresivo** | Activada | Limita la fuerza base de las especies y la potencia de los movimientos según las medallas obtenidas. Evita recibir legendarios o ataques extremos demasiado pronto. |
| **Movimientos random** | Activada | Asigna a cada especie un repertorio de movimientos aleatorio. Con Random progresivo activo, la potencia disponible se adapta al avance de la partida. |
| **Evoluciones random** | Desactivada | Cambia las evoluciones por especies aleatorias. El resultado se fija en el guardado para que una misma evolución no cambie cada vez. |
| **Evoluciones con BST similar** | Activada | Cuando las evoluciones random están activas, intenta elegir una especie con una suma de estadísticas base parecida y reduce saltos de poder desproporcionados. No tiene efecto práctico si `Evoluciones random` está desactivada. |
| **Compatibilidad con MT random** | Activada | Genera al azar qué MT puede aprender cada Pokémon, modificando su compatibilidad normal. |
| **Tipos random** | Desactivada | Asigna tipos aleatorios y consistentes a las especies. Cambia STAB, inmunidades, debilidades y resistencias. |
| **Objetos del mapa random** | Activada | Randomiza las recogidas únicas visibles y ocultas. Protege objetos clave, MO y megapiedras. Los nodos renovables (árboles, rocas, cajas de materiales y plantas de bayas) conservan sus recursos normales para impedir una fuente infinita de objetos random. |
| **Regalos de eventos random** | Desactivada | Randomiza regalos y recompensas no esenciales entregados directamente por eventos. Los objetos clave, MO y megapiedras permanecen protegidos. |
| **Objetos equipados random** | Activada | Permite que los Pokémon salvajes lleven objetos aleatorios, respetando las listas de seguridad del juego. |
| **Recompensas random de entrenadores** | Desactivada | Permite que algunos entrenadores derrotados entreguen una recompensa aleatoria adicional. |
| **Conservar equipos de entrenadores** | Desactivada | Conserva especies, ataques, habilidades (incluidas las megas), tipos y objetos de entrenadores, rivales y líderes según la dificultad elegida. El jugador y los objetos siguen las demás opciones random. |
| **Modo Semi Random** | Desactivada | Limita la aleatorización a encuentros y Pokémon regalados. Entrenadores, movimientos, habilidades y objetos mantienen su comportamiento normal; por ello actúa como una variante reducida frente a las demás opciones. |

Para jugar con el jugador random y los entrenadores originales, activa **Conservar equipos de entrenadores**, deja **Semi Random desactivado** y selecciona las habilidades, movimientos, MT y objetos que quieras aleatorizar. Activa también **Regalos de eventos random** si quieres aleatorizar las recompensas de objetos de NPC. La opción se elige antes de aplicar Random; las partidas existentes la reciben desactivada y mantienen su configuración bloqueada.

Al recoger un objeto del mapa o recibirlo de un evento o una recompensa, el juego conserva sus avisos habituales y abre después otra ventana con la descripción localizada del objeto. Solo aparece si el objeto entra realmente en la mochila, se muestra una vez aunque se reciban varias unidades y, con Random activo, describe el objeto que se ha recibido tras la sustitución.

### Generaciones permitidas

Las generaciones **1 a 9** están activadas inicialmente. Cada generación se puede permitir o excluir por separado y el randomizador solo escogerá especies de las generaciones marcadas. El asistente impide desactivar la última: siempre debe quedar al menos una generación disponible.

## Ayudas para aprender en combate

Las ayudas son independientes de Nuzlocke y Random: funcionan también en una partida normal y pueden activarse o desactivarse en cualquier momento desde Opciones. Cada cambio abre primero una explicación y una confirmación.

| Ayuda | Valor inicial | Qué hace |
| --- | --- | --- |
| **Ficha de ataque con X** | Activada | Al pulsar `X` sobre un movimiento en el selector de combate abre una pantalla con nombre, icono y nombre del tipo, categoría física/especial/estado, potencia, precisión, PP, prioridad, eficacia contra el rival activo y descripción. |
| **Eficacia en los ataques** | Activada | Añade a cada movimiento de daño la etiqueta `MUY EFICAZ`, `POCO EFICAZ`, `NORMAL` o `SIN EFECTO` contra el rival activo. Los movimientos de estado muestran `ESTADO` para no sugerir una eficacia de daño falsa. |
| **Multiplicadores exactos** | Desactivada | Sustituye las etiquetas generales por el multiplicador combinado real: `x0`, `x0.25`, `x0.5`, `x1`, `x2`, `x4`, etc. También hace que la ayuda al cambiar Pokémon use multiplicadores. |
| **Ayuda al cambiar Pokémon** | Activada | Mientras se recorre el equipo durante un cambio en combate, compara los tipos del candidato con los del rival. Muestra su mejor relación ofensiva (`Atq eficaz/débil/neutro`) y el riesgo defensivo (`Def débil/resiste/neutra`), o los multiplicadores si esa ayuda está activa. Es una comparación de tipos, no una predicción completa de daño, estadísticas o movimientos conocidos. |
| **Avisar ataques sin efecto** | Activada | Antes de confirmar un movimiento de daño con multiplicador `x0`, pregunta si realmente se desea usar. No interrumpe movimientos de estado. |
| **Mostrar tipos del rival** | Activada | Muestra los nombres de los tipos del rival activo en la parte superior del selector de movimientos. |

## Tabla de tipos y menús de consulta

La tabla integrada usa los iconos del juego y nombres traducidos por el mod. `Izquierda/Derecha` cambia el tipo, `C` alterna entre la vista de defensa y ataque, `Arriba/Abajo` desplaza las relaciones cuando no caben y `X` o `Esc` vuelve. La vista muestra relaciones `x2`, `x1/2` y `x0`, distribuidas en columnas para que listas extensas como Roca en ataque permanezcan dentro de la pantalla.

Durante un combate, `R` abre directamente la tabla desde el selector de movimientos. Al cerrarla se vuelve al mismo ataque seleccionado, sin consumir el turno ni modificar la elección. El propio selector muestra el recordatorio `R: Tipos` junto al acceso `X: Info`.

Los accesos añadidos son:

- **Opciones → Desafíos - Abrir:** estado y configuración de Nuzlocke y Random, progreso, registro de zonas y Cementerio.
- **Opciones → Ayudas de combate - Configurar:** todos los interruptores de aprendizaje descritos arriba.
- **Opciones → Tabla de tipos - Abrir:** referencia ofensiva y defensiva de tipos.
- **Opciones → Idioma del mod:** cambia al instante entre Español, English y Français y guarda la elección en la partida.
- **Menú de pausa → Desafíos:** abre el mismo centro de consulta; también se conserva el atajo indicado en pantalla como `S/R` según el sistema de entrada del juego.

La documentación interna y técnica adicional está en [la documentación del módulo](mod/HardcoreNuzlocke/README.md).

## Pantallazos

| Desafíos configurables | Configuración Random |
| --- | --- |
| ![Centro de desafíos](docs/screenshots/01-desafios.jpg) | ![Configuración del modo Random](docs/screenshots/02-configuracion-random.jpg) |

| Tabla de tipos | Ayudas de combate |
| --- | --- |
| ![Tabla de tipos integrada](docs/screenshots/03-tabla-tipos.jpg) | ![Configuración de ayudas de combate](docs/screenshots/04-ayudas-combate.jpg) |

| Información de un movimiento |
| --- |
| ![Ficha de movimiento durante el combate](docs/screenshots/05-ficha-ataque.jpg) |

| Edición francesa |
| --- |
| ![Menú de desafíos en francés](docs/screenshots/06-defis-fr.png) |

## Idiomas y compatibilidad

| Edición probada | Perfil | Idioma inicial |
| --- | --- | --- |
| Pokémon Z **V2.18 / V2.19 española** | `es_218` | Español |
| Pokémon Z **V2.13 inglesa** | `en_213` | English |
| Pokémon Z **V2.12 francesa + Patch 1** | `fr_212p1` | Français |

Desde 1.1.6, los instaladores Windows, Python y Android reconocen automáticamente ES 2.19, también con la carpeta renombrada. Las ediciones españolas 2.18 y 2.19 comparten el perfil `es_218`.

- Los nombres de Pokémon, movimientos y sus descripciones se obtienen de los datos de cada edición; los textos propios del mod están traducidos íntegramente.
- El idioma del mod puede cambiarse después desde Opciones sin reinstalar ni alterar el idioma base del juego.
- El instalador requiere una distribución con `Game.exe`, `preload.rb`, `mkxp.json` y `Data\Scripts.rxdata` en la carpeta principal.
- Otros mods que reemplacen los mismos métodos pueden causar incompatibilidades. Conserva siempre la copia de seguridad.

## Estado y diagnóstico

Al iniciar el juego se crea `Mods\HardcoreNuzlocke\nuzlocke.log`. Una carga correcta termina con:

```text
PASS (14 hooks)
```

La línea siguiente debe indicar también `Compatibility profile PASS` con el perfil de la edición instalada.

Si el juego se cierra o una pantalla no abre, adjunta ese registro al crear una incidencia.

## Aviso legal

Proyecto de aficionados, gratuito y no oficial. Pokémon y sus marcas pertenecen a sus respectivos propietarios. Este proyecto no está afiliado, respaldado ni patrocinado por Nintendo, Game Freak, Creatures Inc. ni The Pokémon Company.

## Actualizaciones automáticas en Windows

Desde la versión 1.1.0, el mod comprueba las releases estables de GitHub en un proceso independiente al arrancar. El juego no espera a la conexión: puedes usar el menú y cargar tu partida aunque internet sea lento o no esté disponible. El aviso solo aparece en el menú inicial; si ya has entrado en la partida, queda para el siguiente arranque.

Al aceptar, el juego se cierra automáticamente. Una ventana independiente muestra la actualización, verifica el SHA-256 del paquete y conserva una copia del mod anterior. Al terminar, el juego se abre de nuevo. Si rechazas, puedes jugar y se volverá a comprobar en el próximo arranque.

Las partidas, sus ajustes y el perfil de idioma/edición se conservan. Si falla la descarga o la instalación, consulta `Mods/.pzn-updates/<sesión>/error.txt`; la copia anterior está en `backup` dentro de esa carpeta cuando se ha sustituido el mod. No cierres Windows durante la instalación. Necesita PowerShell y permisos de escritura en la carpeta del juego. No solicita permisos de administrador.

**Instala 1.1.0 manualmente una primera vez:** las versiones anteriores no incluyen el actualizador. Android/JoiPlay y los demás sistemas conservan la instalación manual.
