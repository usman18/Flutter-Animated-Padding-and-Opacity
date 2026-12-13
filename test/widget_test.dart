import 'package:flutter_test/flutter_test.dart';

import 'package:animatedpaddingopacity/main.dart';
import 'package:animatedpaddingopacity/ui/home_screen.dart';

void main() {
  testWidgets('Tapping an item toggles its selection', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Animated Padding + Opacity'), findsOneWidget);
    expect(tester.widget<ListItem>(find.byType(ListItem).first).isSelected, isFalse);

    await tester.tap(find.byType(ListItem).first);
    await tester.pumpAndSettle();

    expect(tester.widget<ListItem>(find.byType(ListItem).first).isSelected, isTrue);
  });
}
