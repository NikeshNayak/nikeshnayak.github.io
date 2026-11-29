import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('sections not yet scrolled to are still in the semantics tree', (t) async {
    final handle = t.ensureSemantics();
    await pumpHome(t);
    // Contact is far below the fold and has not been revealed visually.
    expect(find.bySemanticsLabel("Let's work together"), findsOneWidget);
    handle.dispose();
  });

  testWidgets('screen-reader users get content without reveal animation', (t) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(1280, 900);
    addTearDown(t.view.reset);
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpHome(t);
    final fades = t.widgetList<FadeTransition>(find.byType(FadeTransition));
    expect(fades.every((f) => f.opacity.value == 1), isTrue);
  });
}
