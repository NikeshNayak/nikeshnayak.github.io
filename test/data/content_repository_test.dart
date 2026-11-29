import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/data/content_repository.dart';

/// Returns matches that look like private data: dates of birth, phone
/// numbers, postal codes, or résumé-only fields.
List<String> findPrivateData(String text) => [
      for (final re in [
        RegExp(r'\b\d{2}[-/.]\d{2}[-/.]\d{4}\b'),
        RegExp(r'(\+91[\s-]?)?\b\d{10}\b'),
        RegExp(r'\b\d{6}\b'),
        RegExp(r'date of birth|\bH\.S\.C\b|\bS\.S\.C\b|declaration', caseSensitive: false),
      ])
        ...re.allMatches(text).map((m) => m.group(0)!),
    ];

void main() {
  final json = File('assets/content/portfolio.json').readAsStringSync();

  test('real content parses and has every section', () {
    final c = parsePortfolioContent(json);
    expect(c.profile.title, 'Full Stack Flutter Developer');
    expect(
      c.profile.pitch,
      'I build and ship production Flutter apps — from real-time ride-hailing to offline-first kiosks.',
    );
    expect(c.stats.map((s) => s.value), ['8+', '6+', '4', '4']);
    expect(
      c.projects.map((p) => p.id),
      ['swyft', 'event-kiosk', 'bitebet', 'food-hunt', 'torno', 'swyft-ledger'],
    );
    expect(c.projects.first.badge, 'Featured');
    expect(c.projects.last.badge, 'Current');
    expect(c.projects.every((p) => p.tags.length <= 6), isTrue);
    expect(c.howIWork, hasLength(4));
    expect(c.testimonials, hasLength(3));
    expect(c.experience, isNotEmpty);
  });

  test('real content links LinkedIn; the site itself is the résumé', () {
    final c = parsePortfolioContent(json);
    expect(c.profile.linkedinUrl, 'https://www.linkedin.com/in/nikesh-nayak-5b1655191/');
    expect(c.profile.resumeUrl, '');
    expect(File('web/resume.pdf').existsSync(), isFalse);
  });

  test('optional fields default when missing', () {
    final c = parsePortfolioContent(
      '{"profile":{"name":"A","title":"T"},"projects":[{"id":"x","name":"X"}]}',
    );
    expect(c.projects.single.playStoreUrl, '');
    expect(c.projects.single.diagramAsset, '');
    expect(c.projects.single.tags, isEmpty);
    expect(c.profile.linkedinUrl, '');
    expect(c.testimonials, isEmpty);
  });

  // Pattern-based on purpose: the real values must never be written into the
  // repo, not even in a test.
  test('privacy detector flags private-data shapes', () {
    expect(findPrivateData('Born 01-02-1990'), isNotEmpty); // date of birth
    expect(findPrivateData('Call +91 9999999999'), isNotEmpty); // phone
    expect(findPrivateData('Mumbai - 400001'), isNotEmpty); // PIN code
    expect(findPrivateData('DATE OF BIRTH'), isNotEmpty);
    expect(findPrivateData('H.S.C (GSEB)'), isNotEmpty);
    expect(findPrivateData('8+ years, id1612839969, May 2026'), isEmpty);
  });

  test('no private data in content', () {
    expect(findPrivateData(json), isEmpty);
    expect(json.contains('Senior Flutter Developer'), isFalse);
  });
}
