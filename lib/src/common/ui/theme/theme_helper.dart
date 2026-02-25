import 'package:flutter/material.dart';
import 'package:ai_trainer/src/common/constant/system_overlay_styles.dart';
import 'package:ai_trainer/src/common/ui/config/ui_values.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_extensions.dart';

final lightThemeData = _createThemeData(brightness: Brightness.light);

ThemeData _createThemeData({required Brightness brightness}) {
  final palette = createPalette(brightness);
  final typography = createTypography(brightness);

  return ThemeData(
    fontFamily: appFontFamily,
    scaffoldBackgroundColor: palette.bg,
    brightness: brightness,
    useMaterial3: true,
    extensions: [palette, typography],
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: palette.black,
      selectionColor: palette.primary,
      selectionHandleColor: palette.primary,
    ),
    dividerTheme: DividerThemeData(thickness: 1, color: palette.divider),
    cardTheme: CardThemeData(
      elevation: 0,
      color: palette.extraWhite,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      shadowColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(32))),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: palette.extraWhite,
      elevation: 0,
      toolbarHeight: UIValues.appBarHeight,
      systemOverlayStyle: systemUiOverlayStyleWhenLight,
      titleTextStyle: typography.body,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        textStyle: typography.body.copyWith(fontWeight: FontWeight.w800, color: palette.black),
        backgroundColor: palette.primary,
        foregroundColor: palette.black,
        disabledBackgroundColor: palette.divider,
        disabledForegroundColor: palette.grey,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        minimumSize: const Size.fromHeight(68),
      ),
    ),
  );
}

const appFontFamily = 'Roboto';

final _appTextStyle = TextStyle(fontFamily: appFontFamily, fontWeight: FontWeight.normal, fontStyle: FontStyle.normal);

AppTypography createTypography(Brightness brightness) => AppTypography(
  title0: _appTextStyle.copyWith(fontSize: 46, height: 58 / 46, letterSpacing: -0.02),
  title1: _appTextStyle.copyWith(fontSize: 30, height: 38 / 30, letterSpacing: -0.02),
  title2: _appTextStyle.copyWith(fontSize: 20, height: 25.5 / 20, letterSpacing: -0.02),
  body: _appTextStyle.copyWith(fontSize: 16, height: 21 / 16, letterSpacing: -0.02),
  xs: _appTextStyle.copyWith(fontSize: 12, height: 0, letterSpacing: -0.32),
);

ColorPalette createPalette(Brightness brightness) => const ColorPalette(
  black: Color.fromRGBO(26, 26, 26, 1),
  extraWhite: Color.fromRGBO(255, 255, 255, 1),
  grey: Color.fromRGBO(115, 124, 124, 1),
  divider: Color.fromRGBO(230, 232, 232, 1),
  bg: Color.fromRGBO(242, 243, 243, 1),
  primary: Color.fromRGBO(99, 102, 241, 1),
  error: Color.fromRGBO(255, 85, 66, 1),
  success: Color.fromRGBO(34, 197, 94, 1),
  successSurface: Color.fromRGBO(220, 245, 230, 1),
  errorSurface: Color.fromRGBO(255, 229, 226, 1),
);
