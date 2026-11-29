# Nikesh Nayak — Portfolio

Personal portfolio of **Nikesh Nayak, Full Stack Flutter Developer**, built with Flutter web and hosted on GitHub Pages at **https://nikeshnayak.github.io**.

## Editing content

All content lives in **`assets/content/portfolio.json`**: profile, stats, projects, experience, skills, "How I work", testimonials, contact copy and links. Edit that file and push; no Dart changes needed. (Only section headings like "Selected work" and button labels live in the Dart code.)

- An empty string for an optional link (`linkedinUrl`, `resumeUrl`, `playStoreUrl`, `appStoreUrl`, `websiteUrl`) hides that button.
- **Résumé:** put a *public* PDF (without date of birth, home address or phone) at `web/resume.pdf`, then set `"resumeUrl": "resume.pdf"`.
- Keep project `tags` to 6 or fewer.
- The JSON is framework-neutral so it can be reused unchanged in a future React/Next.js version.

`test/data/content_repository_test.dart` fails if private details (DOB, address, phone, school results) ever get into the content.

## Run locally

```bash
flutter pub get
flutter test
flutter run -d chrome
```

## Deploy

Every push to `main` runs `.github/workflows/deploy.yml`: analyze → test → `flutter build web --release --base-href /` → publish `build/web` to GitHub Pages (with a `404.html` copy of the app).

One-time setup:
1. The GitHub repository must be named `nikeshnayak.github.io` (the workflow skips deploying from any other repo name, because the build assumes the site is served from `/`).
2. Repository **Settings → Pages → Source: GitHub Actions**.

## Link-preview image

`web/og-image.png` (1200×630) is generated from `tool/og_image.html`:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --hide-scrollbars \
  --window-size=1200,630 --screenshot="$PWD/web/og-image.png" "file://$PWD/tool/og_image.html"
```

## Favicon and app icons

`web/favicon.png` and `web/icons/*` are your whole profile photo in a ringed circle, generated from `tool/favicon.html`:

```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
OPTS="--headless --force-device-scale-factor=1 --hide-scrollbars --default-background-color=00000000 --window-size=512,512"
"$CHROME" $OPTS --screenshot=/tmp/icon.png "file://$PWD/tool/favicon.html"
"$CHROME" $OPTS --screenshot=/tmp/icon-mask.png "file://$PWD/tool/favicon.html?maskable"
sips -z 64 64 /tmp/icon.png --out web/favicon.png
sips -z 192 192 /tmp/icon.png --out web/icons/Icon-192.png && cp /tmp/icon.png web/icons/Icon-512.png
sips -z 192 192 /tmp/icon-mask.png --out web/icons/Icon-maskable-192.png && cp /tmp/icon-mask.png web/icons/Icon-maskable-512.png
```
