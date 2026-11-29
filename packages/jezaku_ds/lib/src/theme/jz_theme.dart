import 'package:material_ui/material_ui.dart';

import '../tokens/jz_colors.dart';
import 'jz_theme_tokens.dart';

/// Theme factory for applications adopting JzDS.
abstract final class JzTheme {
  static ThemeData light({Color seedColor = JzColors.seed}) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
    return _build(
      scheme,
      const JzThemeTokens(
        success: JzColors.success,
        warning: JzColors.warning,
        danger: JzColors.danger,
        info: JzColors.info,
        surfaceSubtle: Color(0xFFF0F1F7),
        border: Color(0xFFE2E4EC),
      ),
    );
  }

  static ThemeData dark({Color seedColor = JzColors.seed}) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
    return _build(
      scheme,
      const JzThemeTokens(
        success: Color(0xFF54D6A0),
        warning: Color(0xFFFFC16B),
        danger: Color(0xFFFF8998),
        info: Color(0xFF8ABEFF),
        surfaceSubtle: Color(0xFF242632),
        border: Color(0xFF383A48),
      ),
    );
  }

  static ThemeData _build(ColorScheme scheme, JzThemeTokens tokens) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: tokens.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.surfaceSubtle,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: tokens.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: tokens.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[tokens],
    );
  }
}
