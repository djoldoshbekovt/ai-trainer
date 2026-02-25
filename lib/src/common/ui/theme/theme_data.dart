import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_extensions.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_helper.dart';

const _defaultBrightness = Brightness.light;
final _defaultPalette = createPalette(_defaultBrightness);
final _defaultTypography = createTypography(_defaultBrightness);

extension ThemeDataX on ThemeData {
  ColorPalette get colors => extension<ColorPalette>() ?? _defaultPalette;
  AppTypography get textStyles => extension<AppTypography>() ?? _defaultTypography;

  TextStyle style(TextStyle Function(AppTypography t) styleGetter, Color Function(ColorPalette c) colorGetter) =>
      styleGetter(textStyles).copyWith(color: colorGetter(colors));
}

extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorPalette get themeColors => theme.colors;
  AppTypography get themeStyles => theme.textStyles;
}

extension TextStyleX on TextStyle {
  TextStyle c(Color color) => copyWith(color: color);
  TextStyle get w800 => copyWith(fontWeight: FontWeight.w800);
  TextStyle get w900 => copyWith(fontWeight: FontWeight.w900);
}
