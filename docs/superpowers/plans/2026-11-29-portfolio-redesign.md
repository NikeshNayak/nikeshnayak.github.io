# Portfolio Redesign Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the stale Flutter-web portfolio with a recruiter-first, single-page "Full Stack Flutter Developer" site driven by one JSON content file and auto-deployed to https://nikeshnayak.github.io.

**Architecture:** All copy lives in `assets/content/portfolio.json`, parsed once at startup into immutable Dart models (`PortfolioContent`). A single `HomePage` renders a sticky nav plus one widget per section; nav buttons scroll to sections via `GlobalKey`s. A GitHub Actions workflow builds `flutter build web` and publishes to Pages.

**Tech Stack:** Flutter 3.47.5 stable / Dart 3, `url_launcher`, `flutter_svg`, `flutter_test`, GitHub Actions (`subosito/flutter-action`, `actions/deploy-pages`).

**Spec:** `docs/superpowers/specs/2026-11-29-portfolio-redesign-design.md` (read it; content decisions, page structure and palette are there).

**Content source:** `Nikesh_Nayak_Flutter_Developer_Resume.pdf` in the repo root (not committed; do not commit it — it contains private data).

## Global Constraints

- Work on branch `redesign` (create from `main` before Task 1). Never commit the résumé PDF.
- Positioning title everywhere: **`Full Stack Flutter Developer`**. Never "Senior Flutter Developer" or "Expert Mobile App Developer".
- Hero pitch (exact): `I build and ship production Flutter apps — from real-time ride-hailing to offline-first kiosks.`
- Stats (exact, in order): `8+` "years in mobile", `6+` "years of Flutter", `4` "countries of clients" (India, USA, Canada, UAE), `4` "platforms shipped" (Android · iOS · Web · Windows). No "15+ apps" until Nikesh confirms.
- Must never appear anywhere in the repo, including tests and docs: date of birth, home address, phone number, school results (H.S.C/S.S.C), hobbies, declaration. Tests check for these by pattern (date, 10-digit phone, 6-digit PIN), never by the real values.
- Palette — use only these tokens (from spec): background `#061732`, surface `#0B2447`, surfaceHigh `#12305C`, border `#1E3A5F`, textPrimary `#F1F5F9`, textMuted `#94A3B8`, accent `#38BDF8`, accentStrong `#0EA5E9`, onAccent `#061732`, highlight `#FBBF24`, heroGradient `#38BDF8 → #818CF8`.
- Fonts: headings `Poppins`, body `Work Sans` (already declared in `pubspec.yaml`). Max content width 1100px.
- Breakpoints: mobile `< 700`, tablet `700–1099`, desktop `≥ 1100` logical px.
- Animations off when `MediaQuery.of(context).disableAnimations` is true.
- Optional links (LinkedIn, résumé, store links, website) that are empty strings in JSON are **not rendered** — no dead buttons.
- Known links: Upwork `https://www.upwork.com/freelancers/~018d40d619cf1e7fe5`, GitHub `https://github.com/NikeshNayak`, email `nikeshnayak10@gmail.com`, LinkedIn `""` (Nikesh to supply), résumé `""` until Nikesh supplies a public PDF (then `resume.pdf`, file at `web/resume.pdf`).
- Food Hunt store links (reuse from old `lib/models/recent_work.dart`): Play `https://play.google.com/store/apps/details?id=com.foodhunt24x7.foodhunt24x7`, App Store `https://apps.apple.com/ca/app/food-hunt-247/id1612839969`.
- External links open in a new tab (`webOnlyWindowName: '_blank'`).
- No analytics, no network calls at runtime other than the user clicking links.

## Review Focus

1. **Empty optional link** (LinkedIn/résumé/store) → its button/icon is absent, not a dead link. Test in Task 3 (hero résumé button) and Task 6 (contact LinkedIn).
2. **Very narrow phone (320px wide)** → no RenderFlex overflow in any section. Test in Task 2's smoke test, extended by every section task.
3. **Project with no store links / no diagram** → card renders without those rows. Test in Task 1 (parse defaults) and Task 4 (card).
4. **Private data creeping into content** → test in Task 1 fails if forbidden strings appear in the JSON.
5. **Refresh or deep path on GitHub Pages** → `404.html` serves the app. Checked in Task 8.

---

### Task 1: Upgrade project, content JSON, models and loader

**Files:**
- Modify: `pubspec.yaml` (SDK `">=3.5.0 <4.0.0"`; remove `http`; add `flutter_svg`; `flutter_lints` latest; assets add `assets/content/`)
- Create: `assets/content/portfolio.json`
- Create: `lib/models/portfolio_content.dart`
- Create: `lib/data/content_repository.dart`
- Test: `test/data/content_repository_test.dart`

**Interfaces:**
- Produces (all immutable, `const` constructors, `factory X.fromJson(Map<String, dynamic>)`, missing optional strings default to `''`, missing lists to `const []`):
  - `PortfolioContent { Profile profile; List<Stat> stats; List<Project> projects; List<MoreWork> moreWork; List<Experience> experience; String earlyCareer; String education; List<SkillGroup> skills; List<WorkPrinciple> howIWork; List<Testimonial> testimonials; }`
  - `Profile { name, title, pitch, about, photoAsset, email, githubUrl, linkedinUrl, upworkUrl, resumeUrl; List<String> coreStack }`
  - `Stat { value, label }`
  - `Project { id, name, subtitle, badge /* '', 'Featured', 'Current' */, period, problem, built /* List<String> */, result, tags /* List<String>, ≤6 */, playStoreUrl, appStoreUrl, websiteUrl, diagramAsset }`
  - `MoreWork { name, description, tags }`
  - `Experience { role, company, period, location, summary, highlights /* List<String> */ }`
  - `SkillGroup { name, skills /* List<String> */ }`
  - `WorkPrinciple { title, body }`
  - `Testimonial { name, project, quote, pullQuote, photoAsset }`
  - `PortfolioContent parsePortfolioContent(String json)` and `Future<PortfolioContent> loadPortfolioContent({AssetBundle? bundle})` (reads `assets/content/portfolio.json`) in `lib/data/content_repository.dart`.

JSON keys are the camelCase field names above; top-level object keys match `PortfolioContent` fields. Content rules: projects in spec order (swyft, event-kiosk, bitebet, food-hunt, torno, swyft-ledger); moreWork = Sahl, Repair Pro, Mataji Fashion; experience = roles Oct 2020→present from the résumé, newest first, 2–3 highlights each written as outcomes; `earlyCareer` one line covering 2018–2020 (Android trainer/developer, OCR Android SDK at Azine); `education` = "B.E. Computer Engineering, GTU (2014–2018)"; testimonial quotes copied verbatim from old `lib/models/feedback.dart` with `pullQuote` per spec; howIWork = the 4 spec points; skills grouped: Mobile, State & Architecture, Backend & Web, Firebase & Cloud, Maps & Payments, Tools & Practices.

- [ ] **Step 1: Create branch** — `git checkout -b redesign`
- [ ] **Step 2: Write failing tests** in `test/data/content_repository_test.dart`:

```dart
final json = File('assets/content/portfolio.json').readAsStringSync();
test('real content parses and has every section', () {
  final c = parsePortfolioContent(json);
  expect(c.profile.title, 'Full Stack Flutter Developer');
  expect(c.profile.pitch, 'I build and ship production Flutter apps — from real-time ride-hailing to offline-first kiosks.');
  expect(c.stats.map((s) => s.value), ['8+', '6+', '4', '4']);
  expect(c.projects.map((p) => p.id), ['swyft', 'event-kiosk', 'bitebet', 'food-hunt', 'torno', 'swyft-ledger']);
  expect(c.projects.first.badge, 'Featured');
  expect(c.projects.last.badge, 'Current');
  expect(c.projects.every((p) => p.tags.length <= 6), isTrue);
  expect(c.howIWork, hasLength(4));
  expect(c.testimonials, hasLength(3));
  expect(c.experience, isNotEmpty);
});
test('optional fields default when missing', () {
  final c = parsePortfolioContent('{"profile":{"name":"A","title":"T"},"projects":[{"id":"x","name":"X"}]}');
  expect(c.projects.single.playStoreUrl, '');
  expect(c.projects.single.diagramAsset, '');
  expect(c.projects.single.tags, isEmpty);
  expect(c.profile.linkedinUrl, '');
  expect(c.testimonials, isEmpty);
});
test('no private data in content', () {
  expect(findPrivateData(json), isEmpty); // pattern-based: dd-mm-yyyy, 10-digit phone, 6-digit PIN, résumé-only labels
});
```

- [ ] **Step 3: Run** `flutter test test/data/content_repository_test.dart` — Expected: FAIL (missing files/symbols).
- [ ] **Step 4: Update `pubspec.yaml`, run `flutter pub upgrade --major-versions`, write models, loader and `portfolio.json`.** Delete old `test/widget_test.dart` (counter test).
- [ ] **Step 5: Run** `flutter test test/data/` — Expected: all PASS.
- [ ] **Step 6: Commit** — `git add pubspec.yaml pubspec.lock assets/content lib/models/portfolio_content.dart lib/data test && git commit -m "feat: JSON content model for portfolio redesign"`

---

### Task 2: Theme, responsive helpers, shared widgets, app shell — remove old code

**Files:**
- Rewrite: `lib/main.dart`
- Create: `lib/theme/app_colors.dart`, `lib/theme/app_theme.dart`, `lib/responsive.dart`
- Create: `lib/widgets/section.dart`, `lib/widgets/tag_chip.dart`, `lib/widgets/hover_card.dart`, `lib/widgets/reveal_on_scroll.dart`, `lib/widgets/link_button.dart`
- Create: `lib/home_page.dart`, `lib/sections/nav_bar.dart`
- Delete: `lib/home_screen.dart`, `lib/constants.dart`, `lib/global_strings.dart`, `lib/components/`, `lib/models/feedback.dart`, `lib/models/recent_work.dart`, `lib/models/service.dart`, all of old `lib/sections/` (keep nothing; breakpoint logic moves to `lib/responsive.dart`)
- Test: `test/home_page_test.dart`, `test/test_helpers.dart`

**Interfaces:**
- Consumes: `PortfolioContent`, `loadPortfolioContent`, `parsePortfolioContent` (Task 1).
- Produces:
  - `abstract final class AppColors` with the palette tokens as `static const Color` (names = spec token names; `heroGradient` as `static const LinearGradient`).
  - `ThemeData buildAppTheme()` — dark, `scaffoldBackgroundColor: AppColors.background`, Poppins display/headline/title, Work Sans body/label.
  - `enum ScreenSize { mobile, tablet, desktop }`, `ScreenSize screenSizeOf(BuildContext)`.
  - `Section({required GlobalKey key?, required String id, required String title, String? eyebrow, required Widget child})` — centers child at max width 1100, shows header text `title`.
  - `TagChip(String label)`, `HoverCard({required Widget child})` (lifts 4px on hover), `RevealOnScroll({required Widget child})` (fade+slide-up once when first visible; no-op when animations disabled), `LinkButton({required String label, required String url, bool primary = false, IconData? icon})` — renders `SizedBox.shrink()` when `url` is empty; opens via `launchUrl(Uri.parse(url), webOnlyWindowName: '_blank')`.
  - `class PortfolioApp extends StatelessWidget { const PortfolioApp({required this.content}); }` in `main.dart`; `main()` awaits `loadPortfolioContent()` then `runApp`. `MaterialApp(title: 'Nikesh Nayak — Full Stack Flutter Developer', home: SelectionArea(child: HomePage(content: content)))`.
  - `HomePage({required PortfolioContent content})` — `CustomScrollView`/`SingleChildScrollView` with sections in spec order; owns `Map<String, GlobalKey> sectionKeys` with ids `hero, work, experience, skills, about, contact` (`about` wraps How I work + testimonials).
  - `NavBar({required String name, required String resumeUrl, required void Function(String id) onNavigate})` — desktop: inline items `Work, Experience, Skills, About, Contact` + résumé `LinkButton`; mobile/tablet: menu icon opening an end drawer with the same items. Sticky (pinned) with `AppColors.surface` background.
  - Test helper `Future<void> pumpHome(WidgetTester t, {double width = 1280, PortfolioContent? content})` in `test/test_helpers.dart` — sets `t.view.physicalSize`/`devicePixelRatio = 1`, loads real JSON via `parsePortfolioContent(File(...).readAsStringSync())`, pumps `PortfolioApp`, `pumpAndSettle`.

Until later tasks, each section body is a placeholder `Section` with only its title, so the shell is testable now.

- [ ] **Step 1: Write failing tests** in `test/home_page_test.dart`:

```dart
for (final w in [320.0, 375.0, 768.0, 1280.0]) {
  testWidgets('renders all sections without overflow at $w', (t) async {
    await pumpHome(t, width: w);
    expect(t.takeException(), isNull);
    for (final title in ['Selected work', 'Experience', 'Skills', 'How I work', 'What clients say', "Let's work together"]) {
      await t.scrollUntilVisible(find.text(title), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(title), findsOneWidget);
    }
  });
}
testWidgets('desktop nav scrolls to Experience', (t) async {
  await pumpHome(t, width: 1280);
  await t.tap(find.descendant(of: find.byType(NavBar), matching: find.text('Experience')));
  await t.pumpAndSettle();
  expect(find.text('Experience').hitTestable(), findsWidgets);
});
testWidgets('mobile nav uses a menu button', (t) async {
  await pumpHome(t, width: 375);
  expect(find.byIcon(Icons.menu), findsOneWidget);
});
```

(Section titles above are fixed copy; use them verbatim.)

- [ ] **Step 2: Run** `flutter test test/home_page_test.dart` — Expected: FAIL.
- [ ] **Step 3: Implement theme, helpers, widgets, shell; delete old `lib/` files listed above.**
- [ ] **Step 4: Run** `flutter analyze && flutter test` — Expected: no issues, all PASS.
- [ ] **Step 5: Commit** — `git add -A lib test && git commit -m "feat: new app shell, theme and nav; remove old portfolio code and visitor tracking"`

---

### Task 3: Hero and stats

**Files:**
- Create: `lib/sections/hero_section.dart`, `lib/sections/stats_strip.dart`
- Modify: `lib/home_page.dart` (replace hero placeholder)
- Test: `test/sections/hero_section_test.dart`

**Interfaces:**
- Consumes: `Profile`, `Stat`, `LinkButton`, `AppColors`, `screenSizeOf`.
- Produces: `HeroSection({required Profile profile, required VoidCallback onContact})`, `StatsStrip({required List<Stat> stats})`.

Layout: desktop = text left, circular `profile.photoAsset` right; mobile = photo above text, centered. Name in heroGradient text (`ShaderMask`), title + " · 8 years" muted, pitch large, core stack joined with " · ", buttons "Download résumé" (`LinkButton`, primary, url `resumeUrl`) and "Get in touch" (calls `onContact`, scrolls to contact). Stat values in `highlight`, labels muted; 4 across on desktop/tablet, 2×2 on mobile. Hero fades/slides in on first frame.

- [ ] **Step 1: Write failing tests:**

```dart
testWidgets('hero shows title, pitch and stats', (t) async {
  await pumpHome(t);
  expect(find.textContaining('Full Stack Flutter Developer'), findsWidgets);
  expect(find.text('I build and ship production Flutter apps — from real-time ride-hailing to offline-first kiosks.'), findsOneWidget);
  expect(find.text('8+'), findsOneWidget);
  expect(find.text('Get in touch'), findsOneWidget);
});
testWidgets('résumé button hidden when resumeUrl empty', (t) async {
  await pumpHome(t); // real JSON has resumeUrl ''
  expect(find.text('Download résumé'), findsNothing);
});
testWidgets('résumé button shown when resumeUrl set', (t) async {
  await pumpHome(t, content: contentWith(resumeUrl: 'resume.pdf'));
  expect(find.text('Download résumé'), findsWidgets);
});
```

Add `PortfolioContent contentWith({String? resumeUrl, String? linkedinUrl})` to `test/test_helpers.dart` (real JSON with those profile fields overridden; add a `copyWith` on `Profile` and `PortfolioContent` to support it).

- [ ] **Step 2: Run** `flutter test test/sections/hero_section_test.dart` — Expected: FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4: Run** `flutter test` — Expected: all PASS (including 320px smoke test).
- [ ] **Step 5: Commit** — `git commit -am "feat: hero and stats strip"` (add new files first).

---

### Task 4: Selected work (case studies, diagram, more work)

**Files:**
- Create: `lib/sections/work_section.dart`, `lib/sections/project_card.dart`
- Create: `assets/images/swyft_architecture.svg` (hand-written SVG, palette colors, transparent bg: boxes "Rider app (Flutter)", "Driver app (Flutter)", "Admin panel (React)", center "Cloud Firestore + REST API (Node.js)", side "Stripe", "Google Maps"; arrows rider↔backend↔driver, admin↔backend)
- Modify: `lib/home_page.dart`; set `"diagramAsset": "assets/images/swyft_architecture.svg"` on swyft in `portfolio.json`; add `assets/images/` stays declared
- Test: `test/sections/work_section_test.dart`

**Interfaces:**
- Consumes: `Project`, `MoreWork`, `TagChip`, `HoverCard`, `LinkButton`, `RevealOnScroll`.
- Produces: `WorkSection({required List<Project> projects, required List<MoreWork> moreWork})`, `ProjectCard({required Project project})`.

Card collapsed: badge (highlight pill if non-empty), name, subtitle, period, `problem` (1–2 lines), tags. Tap "Read case study" toggles expanded: "What I built" bullets, "Result", diagram (`SvgPicture.asset`, only if `diagramAsset` non-empty), store/website `LinkButton`s (each hidden if empty). Grid: 2 columns desktop, 1 column below. Swyft card spans full width on desktop. "More work" = compact row/list below the grid.

- [ ] **Step 1: Write failing tests:**

```dart
testWidgets('all six projects and more work listed', (t) async {
  await pumpHome(t);
  for (final n in ['Swyft', 'Food Hunt', 'Torno', 'Sahl']) {
    await t.scrollUntilVisible(find.textContaining(n).first, 300, scrollable: find.byType(Scrollable).first);
  }
  expect(find.text('Featured'), findsOneWidget);
});
testWidgets('expanding Food Hunt shows store links; Torno has none', (t) async {
  await t.pumpWidget(wrap(ProjectCard(project: foodHunt)));
  await t.tap(find.text('Read case study')); await t.pumpAndSettle();
  expect(find.text('Google Play'), findsOneWidget);
  expect(find.text('App Store'), findsOneWidget);
  await t.pumpWidget(wrap(ProjectCard(project: torno)));
  await t.tap(find.text('Read case study')); await t.pumpAndSettle();
  expect(find.text('Google Play'), findsNothing);
});
testWidgets('Swyft expanded shows diagram', (t) async {
  await t.pumpWidget(wrap(ProjectCard(project: swyft)));
  await t.tap(find.text('Read case study')); await t.pumpAndSettle();
  expect(find.byType(SvgPicture), findsOneWidget);
});
```

(`wrap(Widget)` = `MaterialApp(theme: buildAppTheme(), home: Scaffold(body: SingleChildScrollView(child: w)))`; `foodHunt`/`torno`/`swyft` looked up by id from real JSON — add both to `test/test_helpers.dart`.)

- [ ] **Step 2: Run** `flutter test test/sections/work_section_test.dart` — Expected: FAIL.
- [ ] **Step 3: Implement + SVG.**
- [ ] **Step 4: Run** `flutter test` — Expected: all PASS.
- [ ] **Step 5: Commit** — `git add -A lib assets test && git commit -m "feat: selected work case studies with Swyft architecture diagram"`

---

### Task 5: Experience timeline and skills

**Files:**
- Create: `lib/sections/experience_section.dart`, `lib/sections/skills_section.dart`
- Modify: `lib/home_page.dart`
- Test: `test/sections/experience_skills_test.dart`

**Interfaces:**
- Consumes: `Experience`, `SkillGroup`, `earlyCareer`, `education`, `TagChip`, `RevealOnScroll`.
- Produces: `ExperienceSection({required List<Experience> experience, required String earlyCareer, required String education})`, `SkillsSection({required List<SkillGroup> skills})`.

Timeline: vertical line in `border` color with accent dots; each entry role (bold), company · location, period (muted), summary, highlights bullets. After entries: `earlyCareer` line and `education` line. Skills: groups as cards in a wrap (3 columns desktop, 2 tablet, 1 mobile), skills as `TagChip`s.

- [ ] **Step 1: Write failing tests:** first experience entry's `company` is visible after scrolling; `earlyCareer` and `education` text found; every `SkillGroup.name` from JSON found; `findsNothing` for `'S.S.C'`.
- [ ] **Step 2: Run** — Expected: FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4: Run** `flutter test` — Expected: all PASS.
- [ ] **Step 5: Commit** — `git add -A lib test && git commit -m "feat: experience timeline and skills"`

---

### Task 6: How I work, testimonials, contact and footer

**Files:**
- Create: `lib/sections/how_i_work_section.dart`, `lib/sections/testimonials_section.dart`, `lib/sections/contact_section.dart`
- Modify: `lib/home_page.dart` (contact key target for "Get in touch")
- Test: `test/sections/about_contact_test.dart`

**Interfaces:**
- Consumes: `WorkPrinciple`, `Testimonial`, `Profile`, `LinkButton`, `HoverCard`.
- Produces: `HowIWorkSection({required List<WorkPrinciple> principles})`, `TestimonialsSection({required List<Testimonial> testimonials})`, `ContactSection({required Profile profile})`.

How I work: 4 numbered cards (number in highlight). Testimonials: grid of cards (3 across desktop, 1 column mobile — builder may switch mobile to a horizontal `PageView`); large highlight quote mark, `pullQuote` bold in textPrimary, full `quote` muted below, name + project. Contact: heading `Let's work together`, one line "Open to full-time remote roles and freelance projects.", buttons Email (`mailto:`), LinkedIn, GitHub, Upwork (each hidden when empty). Footer: "© 2026 Nikesh Nayak · Built with Flutter".

- [ ] **Step 1: Write failing tests:**

```dart
testWidgets('pull quotes and contact links', (t) async {
  await pumpHome(t);
  await t.scrollUntilVisible(find.text("Let's work together"), 300, scrollable: find.byType(Scrollable).first);
  expect(find.textContaining('always on the line if we needed him'), findsWidgets);
  expect(find.text('Email'), findsOneWidget);
  expect(find.text('Upwork'), findsOneWidget);
  expect(find.text('LinkedIn'), findsNothing); // empty in JSON
  expect(find.textContaining('Built with Flutter'), findsOneWidget);
});
testWidgets('LinkedIn appears when set', (t) async {
  await pumpHome(t, content: contentWith(linkedinUrl: 'https://linkedin.com/in/x'));
  await t.scrollUntilVisible(find.text("Let's work together"), 300, scrollable: find.byType(Scrollable).first);
  expect(find.text('LinkedIn'), findsOneWidget);
});
testWidgets('Get in touch scrolls to contact', (t) async {
  await pumpHome(t);
  await t.tap(find.text('Get in touch')); await t.pumpAndSettle();
  expect(find.text("Let's work together").hitTestable(), findsOneWidget);
});
```

- [ ] **Step 2: Run** — Expected: FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4: Run** `flutter analyze && flutter test` — Expected: clean, all PASS.
- [ ] **Step 5: Commit** — `git add -A lib test && git commit -m "feat: how I work, testimonials, contact and footer"`

---

### Task 7: Prune unused assets

**Files:**
- Delete: images in `assets/images/` not referenced by `portfolio.json` or `lib/` (expected keep: `profile_pic.png`, `pontus_calais.jpeg`, `profile_avatar.png`, `swyft_architecture.svg`; verify with grep before deleting).

- [ ] **Step 1: List unreferenced files:** `for f in assets/images/*; do b=$(basename "$f"); grep -rq "$b" lib assets/content web || echo "$f"; done`
- [ ] **Step 2: `git rm` the listed files.**
- [ ] **Step 3: Run** `flutter test && flutter build web --release` — Expected: PASS, build succeeds with no missing-asset errors.
- [ ] **Step 4: Commit** — `git commit -m "chore: remove unused images"`

---

### Task 8: Web shell (SEO, link preview, splash) and GitHub Pages deploy

**Files:**
- Modify: `web/index.html`, `web/manifest.json`
- Create: `tool/og_image.html`, `web/og-image.png` (1200×630)
- Create: `.github/workflows/deploy.yml`
- Modify: `README.md` (what the site is, how to edit `assets/content/portfolio.json`, how to run, how deploy works, one-time setup)

**index.html requirements:** `<title>Nikesh Nayak — Full Stack Flutter Developer</title>`; `meta description` = pitch + "8+ years, Android, iOS, Web."; `og:title`, `og:description`, `og:type=website`, `og:url=https://nikeshnayak.github.io/`, `og:image=https://nikeshnayak.github.io/og-image.png`, `twitter:card=summary_large_image`; `<meta name="theme-color" content="#061732">`; body background `#061732`; inline-CSS splash (name + title + small pulsing accent bar, palette colors) inside `<div id="splash">`, removed on Flutter's first frame (listen for `flutter-first-frame` window event). `manifest.json`: name/short_name/background_color/theme_color updated.

**OG image:** `tool/og_image.html` is a 1200×630 page in the palette (gradient name, title, pitch). Generate: `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --hide-scrollbars --window-size=1200,630 --screenshot=web/og-image.png tool/og_image.html`.

**Workflow:** on push to `main` + `workflow_dispatch`; permissions `pages: write`, `id-token: write`, `contents: read`; jobs: checkout → `subosito/flutter-action@v2` (`channel: stable`) → `flutter pub get` → `flutter test` → `flutter build web --release --base-href /` → `cp build/web/index.html build/web/404.html` → `actions/upload-pages-artifact` (`path: build/web`) → `actions/deploy-pages`.

- [ ] **Step 1: Implement index.html, manifest, OG image, workflow, README.**
- [ ] **Step 2: Verify build:** `flutter build web --release --base-href / && cp build/web/index.html build/web/404.html && grep -c 'og:image' build/web/index.html` — Expected: build succeeds, count ≥ 1.
- [ ] **Step 3: Verify in browser:** `cd build/web && python3 -m http.server 8080`; open `http://localhost:8080` and `http://localhost:8080/does-not-exist` — splash appears then the site; no console errors; at 375/768/1280px widths no overflow; nav, "Get in touch", and external links work. Run Lighthouse (Chrome DevTools) and record the scores in the PR/handoff.
- [ ] **Step 4: Validate workflow syntax** — `gh workflow view` not available pre-push; instead run `npx --yes action-validator .github/workflows/deploy.yml` if available, else review against the steps above.
- [ ] **Step 5: Commit** — `git add -A web tool .github README.md && git commit -m "feat: SEO/link-preview shell, splash and GitHub Pages deploy workflow"`

**Handoff (Nikesh, not the implementer):** rename/push repo as `nikeshnayak.github.io`, set Settings → Pages → Source = GitHub Actions, merge `redesign` into `main`; supply LinkedIn URL and public résumé PDF (`web/resume.pdf` + set `resumeUrl: "resume.pdf"`).
