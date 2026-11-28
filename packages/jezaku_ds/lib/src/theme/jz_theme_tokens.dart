import 'package:flutter/material.dart';

/// Semantic color roles used in addition to Material's [ColorScheme].
@immutable
class JzThemeTokens extends ThemeExtension<JzThemeTokens> {
  const JzThemeTokens({
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.surfaceSubtle,
    required this.border,
  });

  final Color success;
  final Color warning;
  final Color danger;
  final Color info;
  final Color surfaceSubtle;
  final Color border;

  static JzThemeTokens of(BuildContext context) {
    final tokens = Theme.of(context).extension<JzThemeTokens>();
    assert(tokens != null, 'JzThemeTokens is missing from the active ThemeData.');
    return tokens!;
  }

  @override
  JzThemeTokens copyWith({
    Color? success,
    Color? warning,
    Color? danger,
    Color? info,
    Color? surfaceSubtle,
    Color? border,
  }) {
    return JzThemeTokens(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      info: info ?? this.info,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      border: border ?? this.border,
    );
  }

  @override
  JzThemeTokens lerp(ThemeExtension<JzThemeTokens>? other, double t) {
    if (other is! JzThemeTokens) return this;
    return JzThemeTokens(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      info: Color.lerp(info, other.info, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}
