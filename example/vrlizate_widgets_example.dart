import 'package:flutter/foundation.dart';
import 'package:vector_math/vector_math.dart' as vm;
import 'package:vrlizate_widgets/vrlizate_widgets.dart';

/// Escenario 1: Posicionamiento espacial 3D con los 4 modos (`staticWorld`,
/// `dynamicBillboard`, `headLockedHud`, `dynamicFloating`).
void scenarioSpatialPlacementModes() {
  final billboard = VrSpatialPose(
    placementMode: VrPlacementMode.dynamicBillboard,
    position: vm.Vector3(0.0, 1.55, -2.0),
  );
  final hud = VrSpatialPose(
    placementMode: VrPlacementMode.headLockedHud,
    followDistance: 1.4,
    followOffset: vm.Vector3(0.0, -0.2, 0.0),
  );

  final viewerPos = vm.Vector3(1.0, 1.6, 0.0);
  final viewerFwd = vm.Vector3(0.0, 0.0, -1.0);

  billboard.update(
    viewerPosition: viewerPos,
    viewerForward: viewerFwd,
    elapsedSeconds: 0.5,
    dt: 1 / 60,
  );
  final hudPos = hud.update(
    viewerPosition: viewerPos,
    viewerForward: viewerFwd,
    elapsedSeconds: 0.5,
    dt: 1 / 60,
  );

  assert(billboard.yawRadians != 0.0); // Giró para mirar al espectador en X=1
  assert(hudPos.z < 0.0);
  debugPrint(
    '[1] Billboard orientó yaw=${billboard.yawRadians.toStringAsFixed(2)} rad; '
    'HUD siguiendo a (${hudPos.x.toStringAsFixed(2)}, ${hudPos.y.toStringAsFixed(2)}, ${hudPos.z.toStringAsFixed(2)}) m',
  );
}

/// Escenario 2: Anclar un panel interactivo frente a la mirada del usuario (`VrWorldPose`).
void scenarioWorldAnchoredActionPanelPose() {
  final pose = VrWorldPose.fromViewer(
    eye: vm.Vector3(0.0, 1.6, 0.0),
    forward: vm.Vector3(0.0, 0.0, -1.0),
    distance: 1.8,
  );

  final actions = [
    VrWorldAction(id: 'enter', label: 'Entrar a la sala', onPressed: () {}),
    VrWorldAction(id: 'cancel', label: 'Volver al lobby', onPressed: () {}),
  ];

  assert((pose.center.z - (-1.8)).abs() < 1e-6);
  assert(actions.length == 2);
  debugPrint(
    '[2] Panel anclado en Z=${pose.center.z.toStringAsFixed(2)} m con '
    '${actions.length} acciones listas',
  );
}

/// Escenario 3: Escritura espacial en VR con el teclado radial Wordsphere (Mirada + Joystick).
void scenarioWordsphereSpatialKeyboard() {
  final plane = VrWordspherePlane.inFrontOfViewer(
    eyeCenter: vm.Vector3(0, 1.6, 0),
    forward: vm.Vector3(0, 0, -1),
    screenRight: vm.Vector3(1, 0, 0),
    up: vm.Vector3(0, 1, 0),
    distance: 1.5,
  );
  final session = VrWordsphereSessionController(plane: plane);

  // El usuario mira al centro del teclado radial y mueve el joystick hacia arriba-derecha.
  final gazeRay = vm.Ray.originDirection(
    vm.Vector3(0, 1.6, 0),
    vm.Vector3(0, 0, -1),
  );
  final cursor = session.updateCursor(
    ray: gazeRay,
    stickX: 0.7,
    stickY: 0.5,
    dt: 0.05,
  );

  assert(cursor != null && session.stickAim);
  final cursor3d = plane.cursorWorldPoint(cursor!);
  debugPrint(
    '[3] Wordsphere cursor 2D=(${cursor.dx.toStringAsFixed(1)}, ${cursor.dy.toStringAsFixed(1)}) '
    '-> 3D=(${cursor3d.x.toStringAsFixed(2)}, ${cursor3d.y.toStringAsFixed(2)}, ${cursor3d.z.toStringAsFixed(2)}) m',
  );
}

void main() {
  scenarioSpatialPlacementModes();
  scenarioWorldAnchoredActionPanelPose();
  scenarioWordsphereSpatialKeyboard();
}
