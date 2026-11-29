import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jezaku_ds/jezaku_ds.dart';

void main() {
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
