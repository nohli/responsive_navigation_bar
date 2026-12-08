import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_navigation_bar/responsive_navigation_bar.dart';
import 'package:responsive_navigation_bar_example/main.dart';

void main() {
  testWidgets('each navigation destination updates the example content', (tester) async {
    await tester.pumpWidget(const MyApp());
    final bar = find.byType(ResponsiveNavigationBar);
    final barTexts = find.descendant(of: bar, matching: find.byType(Text));
    // The page content is every text outside the navigation bar
    List<String?> content() => [
      for (final element in find.byType(Text).evaluate())
        if (!barTexts.evaluate().contains(element)) (element.widget as Text).data,
    ];
    final icons = [Icons.people, Icons.star, Icons.settings];
    final contents = <String>{};
    for (var index = 0; index < icons.length; index++) {
      await tester.tap(find.byIcon(icons[index]));
      await tester.pumpAndSettle();
      expect(tester.widget<ResponsiveNavigationBar>(bar).selectedIndex, index);
      expect(content(), hasLength(1));
      contents.add(content().single!);
    }
    expect(contents, hasLength(icons.length));
  });
}
