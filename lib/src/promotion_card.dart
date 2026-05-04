import 'package:flutter/material.dart';

import 'promotion_card_overlay_position.dart';
import 'promotion_card_style.dart';
import 'promotion_card_theme_data.dart';
import 'promotion_card_variant.dart';
import 'promotion_card_variant_data.dart';

/// Generic promotion shell: header row (leading, title, trailing), optional
/// description, [body], optional stacked [overlay], and shell decoration.
class PromotionCard extends StatelessWidget {
  const PromotionCard({
    super.key,
    required this.title,
    this.description,
    required this.body,
    this.onTap,
    this.variant = PromotionCardVariant.primary,
    this.style,
    this.theme,
    this.leading,
    this.overlay,
    this.trailing,
  });

  final Widget title;
  final Widget? description;
  final Widget body;
  final VoidCallback? onTap;

  final PromotionCardVariant variant;

  /// Overrides merged after variant defaults from [theme] / [PromotionCardThemeData].
  final PromotionCardStyle? style;

  /// Explicit theme data; otherwise uses [ThemeExtension].
  final PromotionCardThemeData? theme;

  /// Overrides variant default leading.
  final Widget? leading;

  /// Overrides variant default overlay (stacked under the shell when visible).
  final Widget? overlay;

  /// Optional trailing widget; defaults to an arrow [IconButton] when [onTap] is non-null.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final PromotionCardThemeData themeData =
        theme ??
        Theme.of(context).extension<PromotionCardThemeData>() ??
        PromotionCardThemeData.fallback(context);

    final PromotionCardVariantData variantData = themeData.resolve(variant);
    final PromotionCardVariantData mergedWidgets = variantData.mergeWidgets(
      leading: leading,
      overlay: overlay,
    );

    final PromotionCardStyle mergedStyle = variantData.style.merge(style);

    final Widget? resolvedLeading = mergedWidgets.leading;
    final Widget? resolvedOverlay = mergedWidgets.overlay;

    final bool showOverlayEffective =
        mergedStyle.showOverlay ?? (resolvedOverlay != null);

    final EdgeInsetsGeometry padding =
        mergedStyle.padding ??
        const EdgeInsetsDirectional.all(16);

    final BorderRadiusGeometry borderRadius =
        mergedStyle.borderRadius ?? BorderRadius.zero;

    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color arrowFallback =
        mergedStyle.arrowColor ?? scheme.onSurface;

    final Widget? effectiveTrailing =
        trailing ??
        (onTap == null
            ? null
            : IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                onPressed: onTap,
                icon: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_back
                      : Icons.arrow_forward,
                  color: arrowFallback,
                ),
              ));

    final double leadingW = mergedStyle.leadingWidth ?? 40;
    final double leadingH = mergedStyle.leadingHeight ?? 40;
    final double leadingPad = mergedStyle.leadingEndPadding ?? 8;

    final Widget headerColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (resolvedLeading case final leading?)
              Padding(
                padding: EdgeInsetsDirectional.only(end: leadingPad),
                child: SizedBox(
                  width: leadingW,
                  height: leadingH,
                  child: leading,
                ),
              ),
            Expanded(child: title),
            effectiveTrailing ?? const SizedBox.shrink(),
          ],
        ),
        if (description case final desc?) ...[
          const SizedBox(height: 8),
          desc,
        ],
      ],
    );

    final Widget shell = Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: mergedStyle.backgroundColor,
        gradient: mergedStyle.gradient,
        image: mergedStyle.backgroundImage,
        borderRadius: borderRadius,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(padding: padding, child: headerColumn),
          body,
        ],
      ),
    );

    Widget overlayChild = resolvedOverlay ?? const SizedBox.shrink();
    final PromotionCardOverlayPosition? pos = mergedStyle.overlayPosition;
    if (pos != null && pos.width != null && pos.height != null) {
      overlayChild = SizedBox(
        width: pos.width,
        height: pos.height,
        child: overlayChild,
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (showOverlayEffective && resolvedOverlay != null)
          PositionedDirectional(
            top: pos?.top,
            bottom: pos?.bottom,
            start: pos?.start,
            end: pos?.end,
            child: overlayChild,
          ),
        shell,
      ],
    );
  }
}
