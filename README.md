# vrlizate_widgets

![Arquitectura de vrlizate_widgets](doc/overview.png)

Biblioteca de controles 3D reutilizables, contrapartes espaciales de widgets Flutter, layouts 3D (`VrRow3D`, `VrColumn3D`, `VrGrid3D`), proyección de interfaces 2D sobre planos 3D y teclado radial **Wordsphere** para escenas Flutter GPU (`flutter_scene`).

> Versión actual: **1.1.0**. Consulta [CHANGELOG.md](CHANGELOG.md). Diseñados para interacción unificada por mirada (*gaze dwell*), láser de mano/mando, joystick y gamepad.

---

## ¿Qué resuelve y cuándo usarlo?

- **Interfaces nativas dentro del mundo 3D:** construye menús, configuraciones y diálogos con widgets biselados (`VrButton3D`, `VrSwitch3D`, `VrChip3D`, `VrSlider3D`, `VrCard3D`, `VrDialog3D`, `VrListTile3D`) sin salir del modo estéreo.
- **Layouts espaciales declarativos:** organiza controles en filas, columnas o cuadrículas 3D y elige cómo siguen al usuario con `VrPlacementMode` (`staticWorld`, `dynamicBillboard`, `headLockedHud`, `dynamicFloating`).
- **Proyecta cualquier widget Flutter existente en 3D:** usa `VrWidgetSurface3D` para mostrar tarjetas, gráficas o formularios Flutter en una textura compartida entre ambos ojos (captura acotada a 250 ms y máx. 1536 px).
- **Escritura sin teclado físico:** integra el teclado radial espacial **Wordsphere** (`VrWordspherePlane` + `VrWordsphereSessionController`) usando mirada y joystick.

---

## Instalación

```yaml
dependencies:
  vrlizate_widgets: ^1.1.0
  vector_math: ^2.1.4
```

---

## Ejemplos de implementación

Consulta los 3 escenarios verificables en [example/vrlizate_widgets_example.dart](example/vrlizate_widgets_example.dart) y los patrones de integración en escena a continuación.

### 1. Barra de controles 3D tipo *billboard* mirando siempre al usuario

```dart
final controls = VrControlRegistry();
final row = VrRow3D(
  name: 'quick_actions',
  origin: Vector3(0, 1.5, -2.0),
  spacing: 0.42,
  placementMode: VrPlacementMode.dynamicBillboard,
  children: [
    VrSwitch3D(
      name: 'audio_switch',
      label: 'Audio espacial',
      center: Vector3.zero(),
      initialValue: true,
      onChanged: (enabled) => setSpatialAudio(enabled),
    ),
    VrChip3D(
      name: 'hd_chip',
      label: 'Modo HD',
      center: Vector3.zero(),
      onSelected: (selected) => setHdMode(selected),
    ),
  ],
);

row.registerAll(controls);
for (final node in row.nodes) {
  scene.add(node);
}
```

### 2. Panel modal de confirmación anclado al mundo (`VrWorldActionPanel3D`)

```dart
final panel = await VrWorldActionPanel3D.create(
  name: 'demo_confirmation',
  pose: VrWorldPose.fromViewer(
    eye: rig.eyeCenter,
    forward: rig.forward,
    distance: 1.8,
  ),
  title: 'Kanban VR',
  description: 'Organiza tus tareas en el espacio 3D.',
  actions: [
    VrWorldAction(id: 'enter', label: 'Entrar', onPressed: enterDemo),
    VrWorldAction(id: 'back', label: 'Volver', onPressed: closePanel),
  ],
  columns: 2,
);
panel.addTo(scene);
```

### 3. Teclado radial espacial Wordsphere (Mirada + Joystick)

```dart
final plane = VrWordspherePlane.inFrontOfViewer(
  eyeCenter: vm.Vector3(0, 1.6, 0),
  forward: vm.Vector3(0, 0, -1),
  screenRight: vm.Vector3(1, 0, 0),
  up: vm.Vector3(0, 1, 0),
  distance: 1.5,
);
final session = VrWordsphereSessionController(plane: plane);
final cursor2d = session.updateCursor(
  ray: gazeRay,
  stickX: stick.x,
  stickY: stick.y,
  dt: dt,
);
```

---

## Catálogo de API principal

| Categoría | Clases principales |
| --- | --- |
| Controles clásicos | `VrButton3D`, `VrToggle3D`, `VrSlider3D`, `VrDropdown3D`, `VrSegmentedControl3D`, `VrStepper3D`, `VrProgressBar3D`. |
| Contrapartes Flutter 3D | `VrCard3D`, `VrSwitch3D`, `VrChip3D`, `VrIconButton3D`, `VrDialog3D`, `VrListTile3D`. |
| Layouts y poses | `VrRow3D`, `VrColumn3D`, `VrGrid3D`, `VrSpatialPose`, `VrPlacementMode`, `VrWorldPose`. |
| Paneles, arrastre y texto | `VrPanel3D`, `VrWorldActionPanel3D`, `VrDragController`, `VrTextLabel`, `VrWidgetSurface3D`. |
| Entrada de texto VR | `VrWordspherePlane`, `VrWordsphereSessionController`. |

---

## Verificación

```bash
flutter pub get
flutter analyze --no-pub
flutter test --no-pub
```

## Licencia

Apache License 2.0 — consulta [LICENSE](LICENSE).
