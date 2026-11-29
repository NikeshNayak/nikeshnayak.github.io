# Portfolio Redesign — Design


## Context / why
Nikesh is a Senior Flutter Developer (8 yrs mobile, 6 yrs Flutter) whose current Flutter-web portfolio is stale (latest project 2021, "Expert Mobile App Developer", Covid/Udemy About story) and doesn't surface his strongest recent work (Swyft ride-hailing platform, offline-first Windows kiosk, BiteBet, Torno, Swyft Ledger). He'll share the link in job applications first, Upwork second. Goal: within ~30 seconds a recruiter sees seniority, real shipped work, and clear communication — and can download the résumé or make contact.

## Decisions made with Nikesh
- **Primary audience: recruiters.** Upwork clients served lower on the page.
- **Proof available:** live store links + text. No client screenshots (NDA-safe).
- **Communication shown by:** a "How I work" section, testimonial pull-quotes, and confident writing throughout. No video.
- **Hosting:** GitHub Pages only.
- **Approach: A — clean Flutter web rebuild** in this repo.
- **Positioning title: "Full Stack Flutter Developer"** (not "Senior Flutter Developer") — used in hero, `<title>`, OG tags, nav/footer. Copy should present Flutter as the core with Node.js/MongoDB/React backend & web as the "full stack" half.
- **Future migration:** in a few days/weeks the site will be moved to React.js / Next.js. So all content must be framework-neutral (JSON, see Technical design) and the Flutter build should not lean on anything that can't be reproduced on the web stack.

## Approaches considered
| | Trade-off | Outcome |
|---|---|---|
| A. Flutter web rebuild | Site itself proves Flutter skill; slower first load, weak SEO (mitigated) | **Chosen** |
| B. Static HTML/Astro | Fastest + best SEO; doesn't showcase Flutter, off-stack | Rejected |
| C. Static landing + Flutter showcase | Best of both; ~2× build & upkeep | Rejected |

## Goals / non-goals / anti-goals
- **Goals:** recruiter-first narrative; up-to-date content from the résumé; modern, eye-catching but professional look; responsive (mobile is where links get opened); content editable in one data file; auto-deploy to GitHub Pages.
- **Non-goals:** blog, CMS, backend, contact form with server, multi-language, analytics beyond optional privacy-friendly one later.
- **Anti-goals:** looking like a template; walls of tech-tag soup; exposing private info; slow blank screen on first load; showing client NDA material.

## Content: show vs. hide
**Show:** title + years, one-line pitch, core stack, featured projects as case studies, experience timeline, grouped skills, How I work, testimonials, contact (email, LinkedIn, GitHub, Upwork), résumé download.
**Hide from public site:** date of birth, home address, phone number, SSC/HSC, hobbies, declaration, the visitor-tracking code. Trainer roles (2018–2019) collapse to one "Early career" line. Education → degree only, one line.

## Page structure (single page, sticky top nav)
```
[Nav] NN  Work  Experience  Skills  About  Contact      [Résumé ↓]
──────────────────────────────────────────────────────────────────
HERO   Full Stack Flutter Developer · 8 years
       "I build and ship production Flutter apps — from real-time
        ride-hailing to offline-first kiosks."
       Flutter · Dart · BLoC · Clean Architecture · Firebase · Node.js
       [Download résumé]  [Get in touch]          (profile photo)
STATS  8+ yrs mobile | 6+ yrs Flutter | Clients in 4 countries | Android·iOS·Web·Windows
WORK   Featured case studies (cards → expandable detail)
EXPERIENCE  vertical timeline
SKILLS  grouped chips
HOW I WORK  4 points
TESTIMONIALS  pull-quote carousel/grid
CONTACT + footer ("Built with Flutter" badge)
```

### Featured projects (in order) — format: problem → what I built → result/impact, ≤6 tech tags
1. **Swyft** — Rider + Driver apps + React admin. Includes an architecture diagram (Rider app ↔ Firestore/REST ↔ Driver app ↔ Admin panel, Stripe, Google Maps). Badge: Featured.
2. **Event kiosk (Volley Biz-Tech)** — offline-first Windows kiosk, Isar, AMQP sync, printing in Dart isolates.
3. **BiteBet (Maize Lab)** — full-stack: Node/Mongo backend, WebSockets, AWS/Docker.
4. **Food Hunt** — 3 apps + admin, live Play/App Store links, tied to Biren Patel testimonial.
5. **Torno (One Game)** — led mobile team, Unity/HTML games embedded.
6. **Swyft Ledger** — current, full-stack React/Node, OCR. Badge: Current.
"More work" compact list: Sahl, Repair Pro, Mataji Fashion.

### How I work (communication proof)
1. Requirements first — I talk directly with clients/PMs and turn goals into a scoped plan.
2. Visible progress — regular demos, async written updates, Jira/GitHub workflow.
3. Across time zones — shipped remotely for teams in the US, Canada and Dubai.
4. Clean, maintainable code — Clean Architecture, BLoC, tests, code reviews; mentored juniors.

### Testimonials
Keep all 3; render one bolded pull-quote line per card ("always on the line if we needed him", "understood our vision for the application fast", "apps are successfully running on the market"). Fix grammar lightly only in surrounding UI, never inside quotes.

## Visual direction (chosen by Claude at Nikesh's request)
Palette "Midnight + Sky + Amber": deep navy base, a cool sky-blue accent for actions and links (reads as Flutter/tech), and a small warm amber highlight for numbers and badges so key facts pop. High contrast everywhere (text ≥ 7:1 on background).

| Token | Hex | Use |
|---|---|---|
| background | `#061732` | page (existing brand navy) |
| surface | `#0B2447` | cards, nav on scroll |
| surfaceHigh | `#12305C` | hovered cards, chips |
| border | `#1E3A5F` | card outlines, dividers |
| textPrimary | `#F1F5F9` | headings, body |
| textMuted | `#94A3B8` | secondary text |
| accent | `#38BDF8` | primary buttons, links, active nav |
| accentStrong | `#0EA5E9` | button hover |
| onAccent | `#061732` | text on accent buttons |
| highlight | `#FBBF24` | stat numbers, Featured/Current badges, quote marks |
| heroGradient | `#38BDF8 → #818CF8` | name/title gradient text in hero only |

Poppins headings + Work Sans body (fonts already in `assets/fonts`). Subtle motion: hero fade/slide-in, scroll-reveal on sections, hover lift on cards; disabled when the OS asks for reduced motion. Generous whitespace, max content width 1100px. Light mode not in v1.

## Technical design
- Upgrade project to current stable Flutter 3.x / Dart 3; update `pubspec.yaml` SDK constraint; drop `http` dependency; keep `url_launcher`.
- **Rewrite `lib/`** (old code removed): `main.dart`, `theme/` (colors, text styles), `data/content_repository.dart` that loads **`assets/content/portfolio.json`** (all copy, projects, experience, skills, how-I-work, testimonials, links) into typed models via `fromJson`. The JSON is the single source of truth and is reused unchanged by the later React/Next.js version; the Swyft diagram is a static SVG in `assets/` for the same reason, `models/`, `sections/` (one widget per section), `widgets/` (shared: section header, tag chip, card, reveal-on-scroll), `responsive.dart` (breakpoints, reuse logic from `lib/sections/responsive_layout.dart`).
- Wrap app in `SelectionArea` so text is selectable.
- Remove visitor tracking (`getVisitorInfo`/`visitApi` in `lib/home_screen.dart`) and the exposed ipinfo token.
- **`web/index.html`:** proper `<title>`, meta description, Open Graph + Twitter card tags with a static preview image (`web/og-image.png`), and a lightweight HTML/CSS splash shown until Flutter's first frame.
- **Résumé:** served as a static file from `web/` and linked from nav + hero.
- Prune unused images from `assets/images`.
- **Deploy:** GitHub Actions workflow (`.github/workflows/deploy.yml`) — on push to `main`: setup Flutter, `flutter build web --release --base-href /`, publish `build/web` to Pages. **Target URL: `https://nikeshnayak.github.io`** — a user site, so the GitHub repo must be named `nikeshnayak.github.io` (rename/push this repo there; Nikesh does the rename/remote change, or approves it). Pages source = GitHub Actions. Add `404.html` copy of index.

## Left to the builder
Exact spacing/animation timings, card component design, carousel vs. grid for testimonials at each breakpoint, which unused assets to delete.

## Open items for Nikesh (needed before/while building)
1. A **public résumé PDF** without DOB/home address/phone (the current one has them).
2. ~~Repo/URL~~ — decided: `nikeshnayak.github.io`. (Custom domain `nikeshnayak.com` not in scope.)
3. LinkedIn, GitHub and Upwork profile URLs (will reuse any found in current `socal_card.dart`).
4. Confirm the "15+ apps" figure if he wants it in the stats strip.

## Verification
- `flutter analyze` clean; `flutter test` with a smoke widget test that pumps the home page at mobile/tablet/desktop widths and finds each section header.
- `flutter build web --release` succeeds; serve `build/web` locally and check in Chrome at 375px, 768px, 1280px.
- Check: all links open (store links, mailto, résumé download), no console errors, splash shows then disappears.
- Lighthouse run for performance/SEO baseline; validate OG preview with a link-preview checker after deploy.
- After first Actions run, open the live GitHub Pages URL and re-check on a real phone.
