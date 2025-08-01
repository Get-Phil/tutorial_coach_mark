import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../tutorial_coach_mark.dart';

class CustomTargetContentPosition {
  CustomTargetContentPosition({
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  final double? top, left, right, bottom;

  @override
  String toString() {
    return 'CustomTargetPosition{top: $top, left: $left, right: $right, bottom: $bottom}';
  }
}

enum ContentAlign {
  top,
  bottom,
  left,
  right,
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
  custom
}

typedef TargetContentBuilder = Widget Function(
  BuildContext context,
  TutorialCoachMarkController controller,
);

class TargetContent {
  TargetContent({
    this.align = ContentAlign.bottom,
    this.padding = const EdgeInsets.all(20.0),
    this.child,
    this.customPosition,
    this.builder,
    this.width,
  }) : assert(!(align == ContentAlign.custom && customPosition == null));

  final ContentAlign align;
  final EdgeInsets padding;
  final CustomTargetContentPosition? customPosition;
  final Widget? child;
  final TargetContentBuilder? builder;

  /// The fixed width for the content. If null, the width will be calculated automatically
  /// based on the alignment and screen dimensions.
  ///
  /// When a width is specified:
  /// - For [ContentAlign.top] and [ContentAlign.bottom]: The content will be centered
  ///   horizontally above or below the target focus point, not the entire screen.
  /// - For [ContentAlign.left] and [ContentAlign.right]: The content will use the
  ///   specified width (up to the available space) and be vertically centered with the target.
  /// - For [ContentAlign.topLeft] and [ContentAlign.topRight]: The content will be positioned
  ///   above the target, shifted half the content width to the left or right respectively.
  /// - For [ContentAlign.bottomLeft] and [ContentAlign.bottomRight]: The content will be positioned
  ///   below the target, shifted half the content width to the left or right respectively.
  /// - For [ContentAlign.custom]: The content will use the specified width within
  ///   the custom positioning constraints.
  ///
  /// The content will automatically stay within screen bounds - if the specified width
  /// would cause the content to go off-screen, it will be adjusted accordingly.
  final double? width;

  @override
  String toString() {
    return 'ContentTarget{align: $align, child: $child, width: $width}';
  }
}
