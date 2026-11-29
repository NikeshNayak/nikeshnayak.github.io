import 'package:flutter_test/flutter_test.dart';

import '../test_helpers.dart';

void main() {
  testWidgets('how I work, pull quotes and contact links', (t) async {
    await pumpHome(t);
    for (final p in realContent().howIWork) {
      await scrollTo(t, find.text(p.title));
    }
    await scrollTo(t, find.text('Always on the line if we needed him — understood our vision for the application fast.'));
    await scrollTo(t, sectionTitle('contact'));
    await scrollTo(t, find.textContaining('Built with Flutter'));
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Upwork'), findsOneWidget);
    expect(find.text('GitHub'), findsOneWidget);
    expect(find.text('LinkedIn'), findsOneWidget);
  });

  testWidgets('LinkedIn hidden when empty', (t) async {
    await pumpHome(t, content: contentWith(linkedinUrl: ''));
    await scrollTo(t, find.textContaining('Built with Flutter'));
    expect(find.text('LinkedIn'), findsNothing);
  });

  testWidgets('LinkedIn appears when set', (t) async {
    await pumpHome(t, content: contentWith(linkedinUrl: 'https://linkedin.com/in/x'));
    await scrollTo(t, find.textContaining('Built with Flutter'));
    expect(find.text('LinkedIn'), findsOneWidget);
  });

  testWidgets('Get in touch scrolls to contact', (t) async {
    await pumpHome(t);
    await t.tap(find.text('Get in touch'));
    await t.pumpAndSettle();
    expect(t.getTopLeft(sectionTitle('contact')).dy, inInclusiveRange(0, 900));
  });

  testWidgets('about and contact fit a 320px phone', (t) async {
    await pumpHome(t, width: 320, height: 640);
    await scrollTo(t, find.textContaining('Built with Flutter'));
    expect(t.takeException(), isNull);
  });
}
