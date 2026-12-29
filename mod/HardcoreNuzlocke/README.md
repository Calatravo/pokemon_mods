# Desafíos configurables - Pokémon Z

Este módulo añade Nuzlocke forzado, Random configurable y Randomlocke a las ediciones españolas 2.18 y 2.19 (perfil compartido `es_218`), inglesa 2.13 y francesa 2.12 + Patch 1. Los modos están disponibles desde la primera partida y su estado se guarda dentro de la partida.

## Idiomas y perfiles

El instalador genera `Config/install_profile.rb` con uno de estos pares:

- `LANGUAGE = :es`, `PROFILE = :es_218`.
- `LANGUAGE = :en`, `PROFILE = :en_213`.
- `LANGUAGE = :fr`, `PROFILE = :fr_212p1`.

Todos los menús, explicaciones, preguntas y avisos del mod están traducidos. Pokémon, movimientos y descripciones se leen de los datos localizados del juego; los nombres de los 18 tipos se incluyen en las traducciones del mod porque algunas distribuciones conservan esos nombres internos en español. El jugador puede cambiar el idioma del mod en Opciones y la elección se guarda en `$PokemonSystem`.

## Inicio de una partida

La elección Nuzlocke original está disponible desde la primera partida. Después de responderla, el juego abre el asistente Nuzlocke si se eligió Sí y, a continuación, siempre pregunta si se desea activar Random. Si se responde Sí a Random, abre inmediatamente su configuración. De este modo se puede empezar en Nuzlocke, Random, Randomlocke o partida normal sin completar antes el juego.

Cada modo usa su propio asistente a pantalla completa. Al seleccionar una regla, la explicación, el efecto sobre la partida, la pregunta de activación o desactivación y los botones Sí/No se muestran juntos. La última opción es `Aplicar y continuar`.

Al aplicar un modo, sus reglas quedan bloqueadas para ese guardado. Las ayudas para novatos siguen siendo configurables; los rescates opcionales son una excepción explícita a la muerte permanente.

Después se pregunta si se quiere activar alguna ayuda para novatos. Aceptar abre su configuración; rechazar conserva los valores nuevos desactivados y los ajustes de combate existentes.

## Acceso posterior

- Menú de opciones: `Desafíos - Abrir`.
- Menú de opciones: `Ayudas para novatos - Abrir`, también en `Pausa → Desafíos`.
- Menú de opciones: `Ayudas de combate - Configurar`.
- Menú de opciones: `Tabla de tipos - Abrir`.
- Menú de opciones: `Idioma del mod` (`Español`, `English` o `Français`).
- Menú de pausa: selecciona la nueva entrada `Desafíos`. También se conserva el atajo `S` (`R` en el sistema de entrada del juego).

Desde el centro de desafíos se puede consultar el estado de los modos, el progreso, las zonas, los encuentros perdidos y el cementerio. Una configuración ya aplicada puede revisarse, pero no alterarse.

La tabla de tipos muestra el icono y el nombre de cada tipo. Izquierda y derecha cambian de tipo; C alterna entre defensa y ataque; arriba y abajo desplazan las relaciones cuando no caben; X o Esc vuelve al menú. La distribución en tres columnas evita que tipos con muchas relaciones, como Roca, salgan de la pantalla. En el selector de movimientos de un combate, `R` abre la tabla y vuelve después al mismo movimiento sin consumir el turno.

## Ayudas para novatos

El sueño de la Liga (mapa 248, evento 2) y el combate mental de Ferrofaz (mapa 251, evento 1) están exentos de muerte y derrota Nuzlocke, respetando el `canlose` del evento original. No se eximen todos los combates que admiten perder. `Scripts/story.rb` limita la excepción por mapa, evento y entrenador y recupera los PS del participante sin tocar muertes anteriores.

Para guardados ya afectados, `Desafíos → Reparar derrota en combate mental` reactiva la misma run y recupera únicamente la última falsa baja identificada. Su registro se archiva en `story_repairs`; no se reinician reglas, zonas, Random ni el cupo de revivir. Los guardados antiguos solo indican la zona y exigen confirmación explícita del jugador tras advertir esa limitación. La reparación requiere conservar el Pokémon correspondiente. `tests/story_battles_integration.ps1` reproduce el fallo, comprueba ambos eventos reales y valida recuperación, guardados antiguos, cancelación, serialización y derrotas normales. No escribe guardados.

Si la reparación no reconoce la derrota, incluso al volver al pueblo, abre **Pausa → Desafíos → Reactivar Nuzlocke manualmente**. Puedes conservar todas las bajas si tienes un Pokémon vivo en el equipo o recuperar la última si el mod identifica al Pokémon en el equipo o el PC. Revisa el nombre, confirma dos veces y guarda. La reactivación queda registrada y conserva las reglas, las capturas, las zonas usadas, Random y las bajas anteriores. El historial se guarda en `manual_reactivations`.

`Scripts/novice.rb` añade ajustes por guardado, editables también en partidas existentes:

- Revivir por gimnasio: de 0 a 10 rescates de Pokémon muertos en Nuzlocke/Randomlocke. Cupo inicial antes de la primera medalla, renovado con cada medalla nueva, sin acumular sobrantes. Editar o desactivar la opción conserva el gasto del tramo actual.
- Revivir Pokémon: acción fuera de combate con selección y confirmación. Restaura PS y estado, quita la marca de muerte y conserva el historial. El Pokémon sigue en su caja o equipo; el PC permite retirar al rescatado. No restaura PP ni reabre retos terminados.
- Curación tras ganar o capturar: 0%, 25%, 50% o 100% de los PS máximos de los Pokémon vivos del equipo, al regresar al mapa.
- Curación de estados tras ganar o capturar, independiente de los PS.
- Experiencia de combate/captura: x1, x1.5 o x2, aplicada antes de los mensajes y subida de nivel, con límites del juego y topes Nuzlocke. No multiplica Caramelos Raros ni consultas de experiencia fuera de combate.
- Acceso al menú existente de ayudas de combate y la tabla de tipos.

Las ayudas nuevas empiezan desactivadas y los rescates no consumen objetos. Las partidas existentes reciben el menú sin repetir la introducción. Guarda normalmente para conservar ajustes, gasto e historial de rescates.

`tests/novice_aids_integration.ps1 -GameFolder <carpeta>` verifica con Ruby 1.8 y datos reales las cuatro ediciones: guardados anteriores, rescates de equipo/cajas, cupos, medallas, serialización, curación diferida, experiencia, topes, Sí/No inicial y accesos durante la partida. No escribe guardados. `-ScreenshotDirectory <carpeta>` permite renderizar el menú y la pregunta en los tres idiomas con el motor de Windows.

## Ayudas para aprender en combate

La pantalla `Ayudas de combate` permite activar o desactivar individualmente:

- Ficha completa del ataque al pulsar X sobre él durante el combate.
- Etiquetas de eficacia en cada ataque.
- Multiplicadores exactos (`x0`, `x0.5`, `x1`, `x2` o `x4`).
- Comparación ofensiva y defensiva al recorrer el equipo durante un cambio.
- Confirmación antes de usar un ataque de daño sin efecto.
- Nombre de los tipos del rival en el selector de ataques.

La ficha de ataque usa el icono del juego y el nombre localizado del tipo y muestra categoría, potencia, precisión, PP, prioridad, eficacia contra el rival y descripción. Los movimientos de estado se identifican como tales y no reciben una etiqueta de eficacia de daño engañosa. Las ayudas habituales vienen activadas y se guardan por partida.

## Nuzlocke

Reglas obligatorias:

- Debilitamiento permanente.
- Solo cuenta el primer encuentro válido.
- Una captura por zona.

Opciones configurables, con las reglas habituales preactivadas:

- Cláusulas de duplicados por línea evolutiva y por especie exacta.
- Excepción para Pokémon shiny.
- Topes de nivel ligados al progreso.
- Prohibición de objetos en combate.
- Estilo de combate Fijo.
- Tratamiento de regalos, huevos y encuentros estáticos.
- Zona compartida entre hierba, agua y pesca.
- División opcional por submapas.

El primer encuentro queda consumido aunque se debilite o se huya. Las capturas no válidas se bloquean y la Poké Ball se devuelve. Los Pokémon muertos se trasladan a una caja `CEMENTERIO`; solo pueden volver mediante un rescate opcional de Ayudas para novatos. Si todo el equipo cae, la partida Nuzlocke queda marcada como fallida sin bloquear el guardado.

## Random

El asistente permite configurar:

- Progresión de fuerza según medallas.
- Movimientos, evoluciones y evoluciones con fuerza base similar.
- Compatibilidad con MT, tipos y habilidades.
- Objetos únicos visibles y ocultos del mapa, protegiendo objetos clave, MO y megapiedras.
- Los nodos renovables de bayas y materiales mantienen sus recursos para impedir farmeo random infinito.
- Regalos y recompensas de eventos random como opción independiente, desactivada por defecto.
- Objetos equipados random.
- Recompensas aleatorias de entrenadores.
- Modo Semi Random.
- Conservar equipos de entrenadores, compatible con las opciones random del jugador y los objetos.
- Generaciones permitidas, de la 1 a la 9.

La selección de generaciones se aplica antes de generar los iniciales. Debe quedar al menos una generación activa.

Los tipos random se generan y guardan juntos por especie, incluyendo Normal y Hada y excluyendo el tipo `???`. Las especies de un solo tipo conservan un solo tipo. Si una partida anterior contiene tipos vacíos o inválidos, se reparan al consultarlos sin cambiar las asignaciones válidas de la partida. Esto corrige el fallo de `RandomMain` que podía causar `nil can't be coerced into Fixnum` al iniciar el primer combate con tipos random activos.

Cuando Movimientos random está desactivado o se usa Semi Random, la consulta de movimientos normales evita la rutina antigua de EN/FR que aleatorizaba por los interruptores 409/802 sin consultar esa opción. El mod restaura ambos interruptores al terminar la consulta y conserva las listas de formas alternativas. No sustituye los ataques ya aprendidos ni elimina las tablas aleatorias guardadas.

**Conservar equipos de entrenadores** se configura antes de aplicar Random y está desactivado por defecto, también al migrar guardados anteriores. Con Semi Random desactivado, permite aleatorizar el jugador, salvajes, iniciales, regalos, MT y objetos mientras los entrenadores, rivales y líderes conservan sus equipos y dificultad originales. La carga de entrenadores y las consultas de sus Pokémon pausan los interruptores 409/802 solo durante esa operación; no se pausa todo el combate. Los Pokémon de entrenadores llevan una marca independiente de las tablas por especie del jugador. Así se conservan habilidades, formas mega, tipos y movimientos originales aunque ambos bandos usen la misma especie. Los jefes salvajes siguen las opciones random. Semi Random mantiene sus restricciones habituales si se activa.

Al recoger un objeto del suelo o recibirlo de un evento o recompensa, se conservan los mensajes normales del juego y después aparece otra ventana con su descripción localizada. La ventana solo se muestra si el objeto entra en la mochila, una sola vez aunque haya varias unidades y, con Random, utiliza el objeto final obtenido tras la sustitución.

## Archivos configurables

- `Config/rules.rb`: valores predeterminados, reglas obligatorias y topes de nivel.
- `Config/areas.rb`: agrupación de mapas en zonas de captura.
- `Config/profiles.rb`: ediciones compatibles y validación del perfil.
- `Config/install_profile.rb`: idioma y perfil elegidos para la instalación.
- `Locales/*.rb`: textos en español, inglés y francés.
- `nuzlocke.log`: registro de carga, validación y errores del módulo.

La lógica del mod permanece separada en `Mods/HardcoreNuzlocke`. `preload.rb` carga el módulo antes de los scripts del juego; el módulo instala un hook diferido en `Graphics.update`, espera a que existan todas las clases y entonces instala sus hooks en memoria. Las instalaciones españolas que ya contienen el puente persistente compatible lo reutilizan.

La instalación distribuida no modifica `Data/Scripts.rxdata`. El instalador crea copias recuperables de `preload.rb` y `mkxp.json`, activa la precarga cuando la edición la trae comentada y elimina el wrapper Zlib defectuoso conocido de 2.12/2.13.

## Control de pruebas por fichero

El puente interactivo solo se activa al iniciar `Game.exe` con la variable de entorno `PZN_TEST_CONTROL=1`; una partida normal no acepta órdenes externas. Con el puente activo, escribe una orden por línea en `Mods/HardcoreNuzlocke/test-input.txt`. El juego consume y elimina el fichero y publica el resultado en `Mods/HardcoreNuzlocke/test-input.ack`.

Órdenes disponibles:

- Teclas lógicas: `UP`, `DOWN`, `LEFT`, `RIGHT`, `A`, `B`, `C`, `L`, `R`, `X`, `Y`, `Z`, `ENTER` y `ESC`.
- `HOLD DIRECCION N`: mantiene `UP`, `DOWN`, `LEFT` o `RIGHT` durante N fotogramas; permite caminar por el mapa y provocar combates reales.
- `WAIT N`: espera N fotogramas antes de continuar la secuencia.
- `TEXT texto`: introduce texto por la ruta de teclado del juego.
- Aperturas de prueba: `OPEN TYPE_CHART`, `OPEN CHALLENGES`, `OPEN RANDOM`, `OPEN NUZLOCKE`, `OPEN LEARNING`, `OPEN NOVICE`, `OPEN MOVE_INFO`, `OPEN ITEM_PICKUP`, `OPEN ITEM_RECEIVE`, `OPEN ITEM_POLICY_TEST`, `OPEN ENCOUNTER_TEST`, `OPEN OPTIONS`, `OPEN PAUSE`, `OPEN INITIAL_FLOW` y `OPEN BATTLE`. `NOVICE` abre las ayudas para novatos; `ITEM_PICKUP` encuentra un Antídoto y `ITEM_RECEIVE` entrega una Poción en la sesión de prueba para comprobar ambos mensajes originales y sus ventanas posteriores con la descripción; `ITEM_POLICY_TEST` verifica la separación entre recogidas únicas, objetos clave y nodos renovables; `ENCOUNTER_TEST` valida que un combate por pasos no se clasifique como estático; `PAUSE` abre el menú de pausa real; `INITIAL_FLOW` simula el encadenado inicial y restaura después el estado del guardado; `BATTLE` inicia un combate salvaje real para validar los hooks de combate sin tener que recorrer el mapa.

Para comprobar la corrección de tipos desde la raíz del repositorio en Windows:

```powershell
.\tests\type_randomization_integration.ps1 -GameFolder "C:\Juegos\Pokemon Z V2.18"
```

La prueba utiliza el motor y los datos reales del juego para inicializar al inicial y Bidoof, calcular la eficacia de todos los tipos y comprobar la recarga y reparación de guardados en memoria. No ejecuta la introducción ni guarda una partida. Con `-Unpatched` reproduce el error del código original. `tests/type_randomization_test.rb` cubre además la estabilidad por especie, el orden de consulta, los tipos válidos, los modos desactivado/Semi Random y la instalación repetida de los hooks.

Para comprobar la opción de movimientos con el motor real de EN 2.13, ejecuta `tests/move_randomization_integration.ps1`; acepta `-GameFolder` para ES/FR y `-Unpatched` para reproducir el fallo anterior en EN/FR. Comprueba movimientos activados/desactivados, los interruptores antiguos, iniciales, construcción de Pokémon de entrenadores, Semi Random y tablas guardadas. `tests/move_randomization_test.rb` añade casos de formas alternativas, consultas anidadas y restauración tras excepciones. Ninguna de estas pruebas modifica una partida guardada.

`tests/tm_randomization_integration.ps1 -GameFolder <carpeta>` comprueba con los datos reales que las recompensas de MT seleccionen una MT pendiente incluso con una lista guardada incompleta o muchos intentos repetidos. Verifica entregas de mapa y NPC con 0/4/8 medallas, progresividad, movimientos guardados, nodos renovables y agotamiento del catálogo. `-Unpatched` reproduce el fallo del selector original. Consulta [la política de objetos](../../docs/random-item-protection.md) para los resultados y los casos aún pendientes de identificar del reporte del acto 2.

En las partidas que activaron Random antes del arreglo, **Desafíos → Compensar MT perdidas** permite indicar una cantidad de MT perdidas y recibir MT pendientes una sola vez por guardado. No calcula las pérdidas históricas ni entrega todo el catálogo. Conserva las asignaciones existentes y revierte la operación si falla; después hay que guardar normalmente. Las partidas que activan Random con el arreglo ya instalado no ofrecen esta compensación. La prueba anterior incluye `tm_recovery_test.rb` para comprobar este flujo con la mochila, los movimientos y la serialización del juego.

`tests/boss_moves_integration.ps1 -GameFolder <carpeta>` comprueba ataques prefijados con equipos reales de líderes, un evento salvaje que impone cuatro ataques y la copia nativa a los combatientes. Cubre Random completo, movimientos desactivados, Semi Random, pausas de historia, combates dobles y espejo, PP y movimientos del jugador y aliados, restauración tras errores y la función especial de jefes. Con `-Unpatched` reproduce los ataques prefijados de 1.1.6. No se ejecutan las ventanas ni el bucle de combate y no se escriben guardados.

`tests/original_trainers_integration.ps1 -GameFolder <carpeta>` comprueba equipos reales de líderes tempranos y finales en las tres dificultades, separación entre jugador y rival de la misma especie, megas nativas con habilidades Full Random y mapeadas, combates dobles y espejo, los tres iniciales, especies salvajes y regalos, compatibilidad con MT, recogidas y recompensas de MT con movimientos random, restauración tras errores y pausas de historia, Semi Random anterior, migración y textos ES/EN/FR del menú. Validado con ES 2.18/2.19, EN 2.13 y FR 2.12 + Patch 1 sin abrir el bucle gráfico ni escribir guardados.

`tests/mega_abilities_integration.ps1 -GameFolder <carpeta>` comprueba la megaevolución nativa en ambos lados del combate, habilidades efectivas, Full Random, mapeo, modos desactivados, índices, retorno a la forma normal y tablas guardadas. Cubre Lopunny, Abomasnow, Venusaur y Charizard X/Y. `-Unpatched` reproduce el fallo de 1.1.7. Ver [efectos sobre la partida](../../docs/mega-random-abilities.md).
