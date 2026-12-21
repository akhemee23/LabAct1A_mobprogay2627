import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cain_mobprogay2627/main.dart';
import 'package:cain_mobprogay2627/constants.dart';

void main() {
  // Network images fail inside flutter test, so this also checks
  // that every AppImage falls back instead of throwing.
  for (final size in const [Size(360, 640), Size(412, 915)]) {
    testWidgets('mobile ${size.width.toInt()}x${size.height.toInt()}: '
        'all screens and profile tabs render', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const RoblesFacebook());
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Kamusta BAY!'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.notifications));
      await tester.pumpAndSettle();
      expect(find.text('Notifications'), findsWidgets);

      await tester.tap(find.byIcon(Icons.person).last);
      await tester.pumpAndSettle();
      expect(find.text(PROFILE_NAME), findsOneWidget);
      expect(find.text(PROFILE_FULL_NAME), findsWidgets);
      expect(find.text('$PROFILE_FOLLOWERS'), findsOneWidget);

      await tester.tap(find.text('Follow'));
      await tester.pump();
      expect(find.text('Following'), findsOneWidget);

      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();
      expect(find.text('National University Philippines'), findsOneWidget);

      await tester.tap(find.text('Photos'));
      await tester.pumpAndSettle();
      expect(find.byType(GridView), findsOneWidget);

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('desktop layout opens profile route', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const RoblesFacebook());
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(InkWell).last);
    await tester.pumpAndSettle();
    expect(find.text(PROFILE_NAME), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
