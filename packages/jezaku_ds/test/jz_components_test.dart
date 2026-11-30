import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jezaku_ds/jezaku_ds.dart';

void main() {
  _jzTextFieldTests();

  testWidgets('JzButton exposes its label and invokes its callback', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: JzTheme.light(),
        home: Scaffold(
          body: JzButton(label: 'Explore', onPressed: () => tapped = true),
        ),
      ),
    );

    expect(find.text('Explore'), findsOneWidget);
    await tester.tap(find.text('Explore'));
    expect(tapped, isTrue);
  });

  testWidgets('JzBadge supports a regular Material theme', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const Scaffold(body: JzBadge(label: 'Published')),
      ),
    );

    expect(find.text('Published'), findsOneWidget);
  });

  testWidgets('JzEmptyState renders title and description', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const Scaffold(
          body: JzEmptyState(
            title: 'Nothing here yet',
            description: 'Your saved places will appear here.',
          ),
        ),
      ),
    );

    expect(find.text('Nothing here yet'), findsOneWidget);
    expect(find.text('Your saved places will appear here.'), findsOneWidget);
  });
}

void _jzTextFieldTests() {
  Widget host(Widget child) => MaterialApp(
        theme: JzTheme.light(),
        home: Scaffold(body: child),
      );

  group('JzTextField', () {
    testWidgets('keeps the previous defaults', (tester) async {
      await tester.pumpWidget(host(const JzTextField(label: 'Name')));

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.autofocus, isFalse);
      expect(field.autocorrect, isTrue);
      expect(field.enableSuggestions, isTrue);
      expect(field.textCapitalization, TextCapitalization.none);
      expect(field.minLines, isNull);
      expect(field.autofillHints, isNull);
      expect(field.inputFormatters, isNull);
      expect(field.decoration!.counterText, isNull);
    });

    testWidgets('passes input behaviour through to the TextField', (
      tester,
    ) async {
      final formatters = [FilteringTextInputFormatter.digitsOnly];
      await tester.pumpWidget(
        host(
          JzTextField(
            label: 'Age',
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: const [AutofillHints.username],
            textCapitalization: TextCapitalization.words,
            inputFormatters: formatters,
            minLines: 2,
            maxLines: 5,
          ),
        ),
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.autofocus, isTrue);
      expect(field.autocorrect, isFalse);
      expect(field.enableSuggestions, isFalse);
      expect(field.autofillHints, const [AutofillHints.username]);
      expect(field.textCapitalization, TextCapitalization.words);
      expect(field.inputFormatters, formatters);
      expect(field.minLines, 2);
      expect(field.maxLines, 5);
    });

    testWidgets('obscured fields stay a single line', (tester) async {
      await tester.pumpWidget(
        host(const JzTextField(label: 'Password', obscureText: true, minLines: 3, maxLines: 4)),
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.maxLines, 1);
      expect(field.minLines, isNull);
    });

    testWidgets('showCounter: false hides the length counter', (tester) async {
      await tester.pumpWidget(
        host(const JzTextField(label: 'Name', maxLength: 20, showCounter: false)),
      );
      await tester.enterText(find.byType(TextField), 'abc');
      await tester.pump();

      expect(find.text('3/20'), findsNothing);
    });

    testWidgets('shows the length counter by default', (tester) async {
      await tester.pumpWidget(
        host(const JzTextField(label: 'Name', maxLength: 20)),
      );
      await tester.enterText(find.byType(TextField), 'abc');
      await tester.pump();

      expect(find.text('3/20'), findsOneWidget);
    });

    testWidgets('shows the error text and reports changes', (tester) async {
      String? changed;
      await tester.pumpWidget(
        host(JzTextField(label: 'Name', errorText: 'Name required', onChanged: (v) => changed = v)),
      );

      expect(find.text('Name required'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Ana');
      expect(changed, 'Ana');
    });
  });
}
