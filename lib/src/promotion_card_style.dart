import 'package:flutter/material.dart';

import 'promotion_card_overlay_position.dart';

/// Shell styling for [PromotionCard]. Null fields mean “inherit from variant /
/// theme”; non-null fields from a merged layer override earlier layers.
@immutable
class PromotionCardStyle {
  const PromotionCardStyle({
    this.backgroundColor,
    this.gradient,
    this.backgroundImage,
    this.showOverlay,
    this.overlayPosition,
    this.padding,
    this.borderRadius,
    this.arrowColor,
    this.leadingWidth,
    this.leadingHeight,
    this.leadingEndPadding,
  });

  final Color? backgroundColor;
  final Gradient? gradient;
  final DecorationImage? backgroundImage;

  /// When null, overlay visibility defaults to whether a resolved overlay widget exists.
  final bool? showOverlay;
  final PromotionCardOverlayPosition? overlayPosition;

  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;

  /// Icon color for the default trailing arrow when [PromotionCard.trailing] is null.
  final Color? arrowColor;

  /// Size of the leading slot when a leading widget is present.
  final double? leadingWidth;
  final double? leadingHeight;

  /// Space between leading and title row content.
  final double? leadingEndPadding;

  PromotionCardStyle merge(PromotionCardStyle? other) {
    if (other == null) return this;
    return PromotionCardStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      gradient: other.gradient ?? gradient,
      backgroundImage: other.backgroundImage ?? backgroundImage,
      showOverlay: other.showOverlay ?? showOverlay,
      overlayPosition: other.overlayPosition ?? overlayPosition,
      padding: other.padding ?? padding,
      borderRadius: other.borderRadius ?? borderRadius,
      arrowColor: other.arrowColor ?? arrowColor,
      leadingWidth: other.leadingWidth ?? leadingWidth,
      leadingHeight: other.leadingHeight ?? leadingHeight,
      leadingEndPadding: other.leadingEndPadding ?? leadingEndPadding,
    );
  }
}
