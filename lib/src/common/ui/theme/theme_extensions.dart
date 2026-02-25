import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'theme_extensions.tailor.dart';

@TailorMixin(themeGetter: ThemeGetter.none)
class ColorPalette extends ThemeExtension<ColorPalette> with _$ColorPaletteTailorMixin {
  const ColorPalette({
    required this.bg,
    required this.extraWhite,
    required this.black,
    required this.grey,
    required this.divider,
    required this.primary,
    required this.error,
    required this.success,
    required this.successSurface,
    required this.errorSurface,
  });

  @override
  final Color bg, extraWhite, black, grey, divider, primary, error, success, successSurface, errorSurface;
}

@TailorMixin(themeGetter: ThemeGetter.none)
class AppTypography extends ThemeExtension<AppTypography> with _$AppTypographyTailorMixin {
  const AppTypography({
    required this.title0,
    required this.title1,
    required this.title2,
    required this.body,
    required this.xs,
  });

  @override
  final TextStyle title0, title1, title2, body, xs;
}
