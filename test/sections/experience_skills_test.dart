import 'package:flutter_test/flutter_test.dart';

import '../test_helpers.dart';

void main() {
  testWidgets('experience timeline shows roles, early career and education', (t) async {
    await pumpHome(t);
    final c = realContent();
    await scrollTo(t, find.text(c.experience.first.role));
    expect(find.textContaining(c.experience.first.company), findsWidgets);
    await scrollTo(t, find.text(c.experience.last.role));
    await scrollTo(t, find.text(c.earlyCareer));
    await scrollTo(t, find.text(c.education));
    expect(find.textContaining('S.S.C'), findsNothing);
  });

  testWidgets('every skill group is shown', (t) async {
    await pumpHome(t);
    for (final g in realContent().skills) {
      await scrollTo(t, find.text(g.name));
    }
    expect(find.text('Riverpod'), findsOneWidget);
  });

  testWidgets('experience and skills fit a 320px phone', (t) async {
    await pumpHome(t, width: 320, height: 640);
    await scrollTo(t, find.text(realContent().education));
    await scrollTo(t, find.text(realContent().skills.last.name));
    expect(t.takeException(), isNull);
  });
}
