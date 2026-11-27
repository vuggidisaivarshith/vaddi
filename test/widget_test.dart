import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaddi_pro/main.dart';

void main() {
  testWidgets('VaddiProApp renders home dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: VaddiProApp()));
    await tester.pumpAndSettle();

    expect(find.text('Vaddi Pro'), findsOneWidget);
  });
}
