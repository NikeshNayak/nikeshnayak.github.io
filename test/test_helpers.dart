import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/data/content_repository.dart';
import 'package:my_portfolio/main.dart';
import 'package:my_portfolio/models/portfolio_content.dart';
import 'package:my_portfolio/theme/app_theme.dart';

PortfolioContent realContent() => parsePortfolioContent(
      File('assets/content/portfolio.json').readAsStringSync(),
    );

PortfolioContent contentWith({String? resumeUrl, String? linkedinUrl}) {
  final c = realContent();
  return c.copyWith(
    profile: c.profile.copyWith(resumeUrl: resumeUrl, linkedinUrl: linkedinUrl),
  );
}

Project projectById(String id) =>
    realContent().projects.firstWhere((p) => p.id == id);

Project get swyft => projectById('swyft');
Project get foodHunt => projectById('food-hunt');
Project get torno => projectById('torno');

Future<void> pumpHome(
  WidgetTester t, {
  double width = 1280,
  double height = 900,
  PortfolioContent? content,
}) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = Size(width, height);
  addTearDown(t.view.reset);
  await t.pumpWidget(PortfolioApp(content: content ?? realContent()));
  await t.pumpAndSettle();
}

/// The main page scrollable (avoids horizontal/drawer scrollables).
Finder get homeScrollable => find
    .descendant(
      of: find.byKey(const ValueKey('home-scroll')),
      matching: find.byType(Scrollable),
    )
    .first;

Finder sectionTitle(String id) => find.byKey(ValueKey('section-title-$id'));

Future<void> scrollTo(WidgetTester t, Finder f) async {
  await t.scrollUntilVisible(f, 300, scrollable: homeScrollable);
  await t.pumpAndSettle();
}

Widget wrap(Widget w) => MaterialApp(
      theme: buildAppTheme(),
      home: Scaffold(body: SingleChildScrollView(child: w)),
    );
