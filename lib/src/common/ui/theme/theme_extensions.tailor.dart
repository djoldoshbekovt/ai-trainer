// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_extensions.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$ColorPaletteTailorMixin on ThemeExtension<ColorPalette> {
  Color get bg;
  Color get extraWhite;
  Color get black;
  Color get grey;
  Color get divider;
  Color get primary;
  Color get error;
  Color get success;
  Color get successSurface;
  Color get errorSurface;

  @override
  ColorPalette copyWith({
    Color? bg,
    Color? extraWhite,
    Color? black,
    Color? grey,
    Color? divider,
    Color? primary,
    Color? error,
    Color? success,
    Color? successSurface,
    Color? errorSurface,
  }) {
    return ColorPalette(
      bg: bg ?? this.bg,
      extraWhite: extraWhite ?? this.extraWhite,
      black: black ?? this.black,
      grey: grey ?? this.grey,
      divider: divider ?? this.divider,
      primary: primary ?? this.primary,
      error: error ?? this.error,
      success: success ?? this.success,
      successSurface: successSurface ?? this.successSurface,
      errorSurface: errorSurface ?? this.errorSurface,
    );
  }

  @override
  ColorPalette lerp(covariant ThemeExtension<ColorPalette>? other, double t) {
    if (other is! ColorPalette) return this as ColorPalette;
    return ColorPalette(
      bg: Color.lerp(bg, other.bg, t)!,
      extraWhite: Color.lerp(extraWhite, other.extraWhite, t)!,
      black: Color.lerp(black, other.black, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      error: Color.lerp(error, other.error, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSurface: Color.lerp(successSurface, other.successSurface, t)!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ColorPalette &&
            const DeepCollectionEquality().equals(bg, other.bg) &&
            const DeepCollectionEquality().equals(
              extraWhite,
              other.extraWhite,
            ) &&
            const DeepCollectionEquality().equals(black, other.black) &&
            const DeepCollectionEquality().equals(grey, other.grey) &&
            const DeepCollectionEquality().equals(divider, other.divider) &&
            const DeepCollectionEquality().equals(primary, other.primary) &&
            const DeepCollectionEquality().equals(error, other.error) &&
            const DeepCollectionEquality().equals(success, other.success) &&
            const DeepCollectionEquality().equals(
              successSurface,
              other.successSurface,
            ) &&
            const DeepCollectionEquality().equals(
              errorSurface,
              other.errorSurface,
            ));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(bg),
      const DeepCollectionEquality().hash(extraWhite),
      const DeepCollectionEquality().hash(black),
      const DeepCollectionEquality().hash(grey),
      const DeepCollectionEquality().hash(divider),
      const DeepCollectionEquality().hash(primary),
      const DeepCollectionEquality().hash(error),
      const DeepCollectionEquality().hash(success),
      const DeepCollectionEquality().hash(successSurface),
      const DeepCollectionEquality().hash(errorSurface),
    );
  }
}

mixin _$AppTypographyTailorMixin on ThemeExtension<AppTypography> {
  TextStyle get title0;
  TextStyle get title1;
  TextStyle get title2;
  TextStyle get body;
  TextStyle get xs;

  @override
  AppTypography copyWith({
    TextStyle? title0,
    TextStyle? title1,
    TextStyle? title2,
    TextStyle? body,
    TextStyle? xs,
  }) {
    return AppTypography(
      title0: title0 ?? this.title0,
      title1: title1 ?? this.title1,
      title2: title2 ?? this.title2,
      body: body ?? this.body,
      xs: xs ?? this.xs,
    );
  }

  @override
  AppTypography lerp(covariant ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) return this as AppTypography;
    return AppTypography(
      title0: TextStyle.lerp(title0, other.title0, t)!,
      title1: TextStyle.lerp(title1, other.title1, t)!,
      title2: TextStyle.lerp(title2, other.title2, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      xs: TextStyle.lerp(xs, other.xs, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppTypography &&
            const DeepCollectionEquality().equals(title0, other.title0) &&
            const DeepCollectionEquality().equals(title1, other.title1) &&
            const DeepCollectionEquality().equals(title2, other.title2) &&
            const DeepCollectionEquality().equals(body, other.body) &&
            const DeepCollectionEquality().equals(xs, other.xs));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(title0),
      const DeepCollectionEquality().hash(title1),
      const DeepCollectionEquality().hash(title2),
      const DeepCollectionEquality().hash(body),
      const DeepCollectionEquality().hash(xs),
    );
  }
}
