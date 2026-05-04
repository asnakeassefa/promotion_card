import 'package:flutter/material.dart';

/// Directional offsets for the stacked overlay widget (RTL-aware via
/// [PositionedDirectional]).
@immutable
class PromotionCardOverlayPosition {
  const PromotionCardOverlayPosition({
    this.top,
    this.bottom,
    this.start,
    this.end,
    this.width,
    this.height,
  });

  final double? top;
  final double? bottom;
  final double? start;
  final double? end;

  /// Optional size constraint applied around the overlay child.
  final double? width;
  final double? height;
}
