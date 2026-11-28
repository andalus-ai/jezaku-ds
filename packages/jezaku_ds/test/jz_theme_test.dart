import 'package:flutter_test/flutter_test.dart';
import 'package:jezaku_ds/jezaku_ds.dart';

void main() {
  test('light and dark themes expose semantic tokens', () {
    expect(JzTheme.light().extensions[JzThemeTokens], isNotNull);
    expect(JzTheme.dark().extensions[JzThemeTokens], isNotNull);
  });

  test('spacing and radius tokens are non-negative', () {
    expect(JzSpacing.screen, greaterThanOrEqualTo(0));
    expect(JzRadius.lg, greaterThanOrEqualTo(0));
  });
}
