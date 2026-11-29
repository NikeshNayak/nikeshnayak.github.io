import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/sections/project_card.dart';

import '../test_helpers.dart';

Future<void> expand(WidgetTester t) async {
  await t.tap(find.text('Read case study'));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('all six projects and more work listed', (t) async {
    await pumpHome(t);
    for (final p in realContent().projects) {
      await scrollTo(t, find.text(p.name));
    }
    await scrollTo(t, find.text('Sahl'));
    expect(find.text('Featured'), findsOneWidget);
    expect(find.text('Current'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('expanding Food Hunt shows store links', (t) async {
    await t.pumpWidget(wrap(ProjectCard(project: foodHunt)));
    expect(find.text('Google Play'), findsNothing);
    await expand(t);
    expect(find.text('What I built'), findsOneWidget);
    expect(find.text('Google Play'), findsOneWidget);
    expect(find.text('App Store'), findsOneWidget);
    expect(find.text('Show less'), findsOneWidget);
  });

  testWidgets('Torno has no store links and no diagram', (t) async {
    await t.pumpWidget(wrap(ProjectCard(project: torno)));
    await expand(t);
    expect(find.text('Google Play'), findsNothing);
    expect(find.text('App Store'), findsNothing);
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('Swyft expanded shows diagram', (t) async {
    await t.pumpWidget(wrap(ProjectCard(project: swyft)));
    await expand(t);
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('expanded Swyft fits a 320px phone', (t) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 640);
    addTearDown(t.view.reset);
    await t.pumpWidget(wrap(ProjectCard(project: swyft)));
    await expand(t);
    expect(t.takeException(), isNull);
  });
}
