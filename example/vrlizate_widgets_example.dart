import 'package:vector_math/vector_math.dart' as vm;
import 'package:vrlizate_widgets/vrlizate_widgets.dart';

/// Minimal example configuring a world-anchored spatial pose for a 3D widget.
VrSpatialPose buildHudPose() {
  return VrSpatialPose(
    placementMode: VrPlacementMode.dynamicBillboard,
    position: vm.Vector3(0, 1.55, -1.8),
    scale: 1.0,
  );
}

void main() {
  final pose = buildHudPose();
  assert(pose.placementMode == VrPlacementMode.dynamicBillboard);
}
