import 'package:flutter_test/flutter_test.dart';
import 'package:hello_unimed/main.dart';

void main() {
  testWidgets('teks Hello, World! tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloApp());
    expect(find.text('Hello, World!'), findsOneWidget);
  });

  testWidgets('tombol Sapa memunculkan snackbar', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloApp());
    await tester.tap(find.text('Sapa'));
    await tester.pump();
    expect(find.text('Halo!'), findsOneWidget);
  });
}