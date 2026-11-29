import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/sections/nav_bar.dart';

import 'test_helpers.dart';

const sections = {
  'work': 'Selected work',
  'experience': 'Experience',
  'skills': 'Skills',
  'about': 'How I work',
  'testimonials': 'What clients say',
  'contact': "Let's work together",
};

void main() {
  for (final w in [320.0, 375.0, 768.0, 1280.0]) {
    testWidgets('renders all sections without overflow at $w', (t) async {
      await pumpHome(t, width: w);
      expect(t.takeException(), isNull);
      for (final MapEntry(key: id, value: title) in sections.entries) {
        await scrollTo(t, sectionTitle(id));
        expect(t.takeException(), isNull, reason: 'overflow near $id');
        expect(
          find.descendant(of: sectionTitle(id), matching: find.text(title), matchRoot: true),
          findsOneWidget,
        );
      }
    });
  }

  testWidgets('desktop nav scrolls to Experience', (t) async {
    await pumpHome(t, width: 1280);
    await t.tap(
      find.descendant(of: find.byType(NavBar), matching: find.text('Experience')),
    );
    await t.pumpAndSettle();
    final top = t.getTopLeft(sectionTitle('experience')).dy;
    expect(top, inInclusiveRange(0, 250));
  });

  testWidgets('mobile nav uses a menu button that opens the drawer', (t) async {
    await pumpHome(t, width: 375);
    expect(find.byIcon(Icons.menu), findsOneWidget);
    await t.tap(find.byIcon(Icons.menu));
    await t.pumpAndSettle();
    await t.tap(find.descendant(of: find.byType(Drawer), matching: find.text('Skills')));
    await t.pumpAndSettle();
    expect(find.byType(Drawer), findsNothing);
    expect(t.getTopLeft(sectionTitle('skills')).dy, inInclusiveRange(0, 250));
  });
}
