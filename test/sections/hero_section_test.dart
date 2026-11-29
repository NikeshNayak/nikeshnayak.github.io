import 'package:flutter_test/flutter_test.dart';

import '../test_helpers.dart';

void main() {
  testWidgets('hero shows title, pitch and stats', (t) async {
    await pumpHome(t);
    expect(find.textContaining('Full Stack Flutter Developer'), findsWidgets);
    expect(
      find.text(
        'I build and ship production Flutter apps — from real-time ride-hailing to offline-first kiosks.',
      ),
      findsOneWidget,
    );
    expect(find.text('8+'), findsOneWidget);
    expect(find.text('years of Flutter'), findsOneWidget);
    expect(find.text('Get in touch'), findsOneWidget);
  });

  testWidgets('résumé button hidden when resumeUrl empty', (t) async {
    await pumpHome(t, content: contentWith(resumeUrl: ''));
    expect(find.text('Download résumé'), findsNothing);
    expect(find.text('Résumé'), findsNothing);
  });

  testWidgets('résumé button shown when resumeUrl set', (t) async {
    await pumpHome(t, content: contentWith(resumeUrl: 'resume.pdf'));
    expect(find.text('Download résumé'), findsWidgets);
  });

  testWidgets('hero fits a 320px phone', (t) async {
    await pumpHome(t, width: 320, height: 640);
    expect(t.takeException(), isNull);
    expect(find.text('8+'), findsOneWidget);
  });
}
