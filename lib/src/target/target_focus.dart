import 'package:flutter/widgets.dart';
import 'package:tutorial_coach_mark/src/target/target_content.dart';
import 'package:tutorial_coach_mark/src/target/target_position.dart';
import 'package:tutorial_coach_mark/src/util.dart';

/// Configuration for a tutorial target focus area.
///
/// This class defines the properties of a target area that will be highlighted
/// during the tutorial. It includes visual properties, behavior settings,
/// and content configuration.
class TargetFocus {
  TargetFocus({
    this.identify,
    this.keyTarget,
    this.targetPosition,
    this.contents,
    this.shape,
    this.radius,
    this.borderSide,
    this.color,
    this.enableOverlayTab = false,
    this.enableTargetTab = true,
    this.alignSkip,
    this.paddingFocus,
    this.focusAnimationDuration,
    this.unFocusAnimationDuration,
    this.pulseVariation,
    this.offset,
    this.maxRadius,
  }) : assert(keyTarget != null || targetPosition != null);

  final dynamic identify;
  final GlobalKey? keyTarget;
  final TargetPosition? targetPosition;
  final List<TargetContent>? contents;
  final ShapeLightFocus? shape;

  /// The radius for rectangular shapes when using [ShapeLightFocus.RRect].
  final double? radius;
  final BorderSide? borderSide;
  final bool enableOverlayTab;
  final bool enableTargetTab;
  final Color? color;
  final AlignmentGeometry? alignSkip;
  final double? paddingFocus;
  final Duration? focusAnimationDuration;
  final Duration? unFocusAnimationDuration;
  final Tween<double>? pulseVariation;
  final Offset? offset;

  /// The radius of the highlight circle when using [ShapeLightFocus.Circle].
  ///
  /// When specified, this value is used as the actual radius of the highlight circle.
  /// If not specified, the radius is calculated automatically based on the target size.
  /// This takes precedence over the global maxRadius setting in TutorialCoachMark.
  final double? maxRadius;

  @override
  String toString() {
    return 'TargetFocus{identify: $identify, keyTarget: $keyTarget, targetPosition: $targetPosition, contents: $contents, shape: $shape, offset: $offset, maxRadius: $maxRadius}';
  }
}
