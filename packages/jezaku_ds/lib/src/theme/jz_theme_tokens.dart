import 'package:material_ui/material_ui.dart';

import '../tokens/jz_colors.dart';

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

  /// Reads the active extension, with a brightness-aware fallback for custom themes.
  static JzThemeTokens of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<JzThemeTokens>() ??
        (theme.brightness == Brightness.dark
            ? const JzThemeTokens(
                success: Color(0xFF54D6A0),
                warning: Color(0xFFFFC16B),
                danger: Color(0xFFFF8998),
                info: Color(0xFF8ABEFF),
                surfaceSubtle: Color(0xFF242632),
                border: Color(0xFF383A48),
              )
            : const JzThemeTokens(
                success: JzColors.success,
                warning: JzColors.warning,
                danger: JzColors.danger,
                info: JzColors.info,
                surfaceSubtle: Color(0xFFF0F1F7),
                border: Color(0xFFE2E4EC),
              ));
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
