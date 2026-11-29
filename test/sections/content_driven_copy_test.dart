import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/models/portfolio_content.dart';
import 'package:my_portfolio/sections/project_card.dart';

import '../test_helpers.dart';

/// Real content with a few copy fields overridden, to prove the UI reads them.
PortfolioContent edited() {
  final m = jsonDecode(File('assets/content/portfolio.json').readAsStringSync())
      as Map<String, dynamic>;
  final profile = m['profile'] as Map<String, dynamic>;
  profile['yearsLabel'] = '9+ years';
  profile['availability'] = 'Booked until March.';
  profile['contactNote'] = 'Say hello.';
  ((m['projects'] as List).first as Map<String, dynamic>)['diagramAlt'] = 'Custom alt';
  return PortfolioContent.fromJson(m);
}

void main() {
  testWidgets('hero years label comes from JSON', (t) async {
    await pumpHome(t, content: edited());
    expect(find.text('Full Stack Flutter Developer · 9+ years'), findsOneWidget);
  });

  testWidgets('contact copy comes from JSON', (t) async {
    await pumpHome(t, content: edited());
    await scrollTo(t, find.text('Booked until March.'));
    expect(find.text('Say hello.'), findsOneWidget);
  });

  testWidgets('diagram alt text comes from JSON', (t) async {
    final handle = t.ensureSemantics();
    await t.pumpWidget(wrap(ProjectCard(project: edited().projects.first)));
    await t.tap(find.text('Read case study'));
    await t.pumpAndSettle();
    expect(find.bySemanticsLabel('Custom alt'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('photo alt text uses the profile name', (t) async {
    await pumpHome(t);
    final img = t.widget<Image>(find.byType(Image).first);
    expect(img.semanticLabel, 'Photo of ${realContent().profile.name}');
  });

  testWidgets('profile photo is framed from the top with a backdrop', (t) async {
    await pumpHome(t);
    final img = t.widget<Image>(find.byType(Image).first);
    expect(img.alignment, Alignment.topCenter);
    expect(img.fit, BoxFit.cover);
    final backdrop = find.ancestor(
      of: find.byType(Image).first,
      matching: find.byKey(const ValueKey('hero-photo-backdrop')),
    );
    expect(backdrop, findsOneWidget);
  });
}
