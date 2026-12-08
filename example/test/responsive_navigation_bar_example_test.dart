import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_navigation_bar/responsive_navigation_bar.dart';
import 'package:responsive_navigation_bar_example/main.dart';

ResponsiveNavigationBar _bar(WidgetTester tester) =>
    tester.widget<ResponsiveNavigationBar>(find.byType(ResponsiveNavigationBar));

String _label(WidgetTester tester, int index) => _bar(tester).navigationBarButtons[index].text;

void main() {
  testWidgets('Displays text on first tab', (WidgetTester tester) async {
    const widget = MyApp();

    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();

    expect(_bar(tester).selectedIndex, 0);
    expect(find.text(_label(tester, 0)), findsOneWidget);
  });

  testWidgets('Does not display text on second tab', (WidgetTester tester) async {
    const widget = MyApp();

    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();

    expect(find.text(_label(tester, 1)), findsNothing);
  });

  testWidgets('Button tap changes tab', (WidgetTester tester) async {
    const widget = MyApp();

    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();

    final button = find.byIcon(Icons.settings);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(_bar(tester).selectedIndex, 2);
    expect(find.text(_label(tester, 2)), findsOneWidget);
    expect(find.text(_label(tester, 0)), findsNothing);
  });
}
