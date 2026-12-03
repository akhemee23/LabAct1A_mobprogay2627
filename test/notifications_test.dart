import 'package:cain_mobprogay2627/main.dart';
import 'package:cain_mobprogay2627/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const RoblesFacebook());
    await tester.pumpAndSettle();
  }

  testWidgets('liking a post adds an item to notifications', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.thumb_up_alt_outlined).first);
    await tester.pumpAndSettle();
    expect(find.text('101'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();
    expect(find.text('Kamusta BAY!'), findsWidgets);
  });

  testWidgets('sending a friend request adds an item to notifications', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.people_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add friend').first);
    await tester.pumpAndSettle();
    expect(find.text('Request sent'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();
    expect(find.text('ARVY KARLSON'), findsWidgets);
  });

  testWidgets('opening a like notification scrolls to the liked post', (
    tester,
  ) async {
    await pumpApp(tester);

    final post = find.text('Sharing a little inspiration for your week!');
    await tester.ensureVisible(post);
    await tester.pumpAndSettle();
    final card = find.ancestor(of: post, matching: find.byType(NewsFeedCard));
    await tester.tap(
      find.descendant(
        of: card,
        matching: find.byIcon(Icons.thumb_up_alt_outlined),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sharing a little inspiration for your week!'));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(post).dy, lessThan(200));
  });
}
