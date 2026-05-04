import 'package:flutter/material.dart';

import 'promotion_card_style.dart';

/// Default widgets and shell style for one [PromotionCardVariant].
@immutable
class PromotionCardVariantData {
  const PromotionCardVariantData({
    this.leading,
    this.overlay,
    this.style = const PromotionCardStyle(),
  });

  final Widget? leading;
  final Widget? overlay;
  final PromotionCardStyle style;

  PromotionCardVariantData mergeWidgets({
    Widget? leading,
    Widget? overlay,
  }) => PromotionCardVariantData(
    leading: leading ?? this.leading,
    overlay: overlay ?? this.overlay,
    style: style,
  );
}
