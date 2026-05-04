import 'package:flutter/material.dart';

import 'promotion_card_style.dart';
import 'promotion_card_variant.dart';
import 'promotion_card_variant_data.dart';

/// Theme extension holding variant defaults for [PromotionCard].
@immutable
class PromotionCardThemeData extends ThemeExtension<PromotionCardThemeData> {
  const PromotionCardThemeData({required this.variants});

  final Map<PromotionCardVariant, PromotionCardVariantData> variants;

  PromotionCardVariantData resolve(PromotionCardVariant variant) =>
      variants[variant] ??
      const PromotionCardVariantData(style: PromotionCardStyle());

  /// Neutral defaults when no theme extension is registered.
  static PromotionCardThemeData fallback(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base = PromotionCardVariantData(
      style: PromotionCardStyle(
        padding: const EdgeInsetsDirectional.all(16),
        arrowColor: scheme.onSurface,
      ),
    );
    return PromotionCardThemeData(
      variants: {
        for (final v in PromotionCardVariant.values) v: base,
      },
    );
  }

  @override
  PromotionCardThemeData copyWith({
    Map<PromotionCardVariant, PromotionCardVariantData>? variants,
  }) => PromotionCardThemeData(variants: variants ?? this.variants);

  @override
  ThemeExtension<PromotionCardThemeData> lerp(
    covariant ThemeExtension<PromotionCardThemeData>? other,
    double t,
  ) => this;
}
