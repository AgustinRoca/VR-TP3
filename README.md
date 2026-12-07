# VR-TP3: Space Evaders

Tercer trabajo práctico de Realidad Virtual (ITBA, segundo cuatrimestre de 2021), por Agustín Roca
([@AgustinRoca](https://github.com/AgustinRoca)), Andrés Emilio González Páez y Mauro Pellegrino.

Un juego en realidad virtual para Google Cardboard en el que se pilotea una nave en medio de una lluvia de asteroides
generados proceduralmente, con la cámara fija dentro de la cabina. La nave se dirige con la mirada, el puntaje crece
con el tiempo y la dificultad aumenta progresivamente. Al chocar aparece un cartel de Game Over y la partida se reinicia
sola después de una cuenta regresiva. Los detalles están en [TP 3.pdf](TP%203.pdf).

## Requisitos

- Unity 2020.3.15f2 (`TP3/ProjectSettings/ProjectVersion.txt`), con el módulo Android Build Support para instalar en un
  teléfono.
- [Cardboard XR Plugin](https://github.com/googlevr/cardboard-xr-plugin) v1.7.0. Unity lo descarga solo desde GitHub
  (está declarado en `TP3/Packages/manifest.json`), así que hace falta `git` en el `PATH`.

El repositorio pesa unos 300 MB porque las seis texturas del skybox (`TP3/Assets/Materials/Skybox Textures/`) ocupan
alrededor de 50 MB cada una.

## Abrir y ejecutar

1. En Unity Hub, "Open" y elegir la carpeta `TP3/`.
2. Abrir la escena `Assets/Scenes/Game.unity` (la única del proyecto) y darle Play.
   En el editor se puede mirar alrededor manteniendo apretado Control izquierdo y moviendo el mouse.
3. Para el teléfono: File > Build Settings > Android > Build And Run, y usar el visor Cardboard.

## Estructura

- `TP3/Assets/Scripts/`: `ObstaclesGenerator` (generación y movimiento de asteroides, puntaje, dificultad y reinicio),
  `ShipController` (choques y sonido de la nave) y `CameraController` (cámara en la cabina y control con mouse en el
  editor).
- `TP3/Assets/Nave/`, `TP3/Assets/Rocas/`: modelos de la nave y de los asteroides, hechos en Blender por el grupo.
- `TP3/Assets/SFX/`: efectos de sonido. La música de fondo original (de un juego comercial) no está en el repo por derechos
  de autor; para tener música, agregá un clip y asignalo al `AudioSource` de `TP3/Assets/Nave/Ship.prefab`.
- `TP3/Assets/Materials/`: materiales y skybox.
- `TP3/Assets/XR/`, `TP3/Assets/Plugins/Android/`: configuración de XR Plug-in Management y de la build Android.
- `TP 3.pdf`: informe entregado.
- `.github/`: CI que compila los scripts contra las DLL de UnityEngine 2020.3.15f2 de la imagen del editor de
  [GameCI](https://game.ci), sin abrir Unity (no hace falta licencia). No prueba el juego.

## Estado

Trabajo práctico terminado; no se mantiene.

## Licencia

El código y los modelos propios están bajo la [licencia MIT](LICENSE). La música, los efectos de sonido y las texturas
de terceros en `TP3/Assets` mantienen sus propias licencias.
