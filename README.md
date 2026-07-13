# Scam Shield

Scam Shield is a Flutter safety app for checking suspicious texts, links,
phone numbers, and call notes before the user acts. It is built with a
feature-first clean architecture, mock-first local repositories, Supabase Edge
Function boundaries for server-only secrets, and premium iOS-inspired UI
surfaces.

The app now opens directly to the safety check console so the first screen is
usable, not a marketing page.

## Current Experience

- Premium warm visual system with large Apple-style radii, soft gradients,
  glowing outlines, glassy cards, and high-contrast/large-text hooks.
- Compact check-type chips for Text, Link, Screenshot, Phone, and Call inputs.
- Smaller fast paths for common checks instead of oversized dashboard tiles.
- Plain-language verdicts with confidence, red flags, reputation signals, and
  next steps.
- Review-first report drafting that the user edits and copies manually.
- Consent-scoped Family Guardian invitations, links, alerts, and dashboard
  state.
- Protection status screen for platform capabilities and setup state.
- Community awareness feed for anonymized scam-pattern education.
- Free, Pro, and Family monetization plumbing through a mock RevenueCat service.

## Architecture

```text
lib/
  app/                  # router, providers, theme
  core/                 # constants, errors, network, shared widgets
  services/             # auth, analytics, billing, notifications, config, crash
  features/
    check/              # detection input, verdicts, recent checks
    reports/            # editable report drafts
    guardian/           # family consent and alert flows
    protection/         # platform capability setup
    community/          # awareness feed and mock reports
    paywall/            # subscription state
    settings/           # accessibility, privacy, and app controls
```

Domain entities and use cases stay pure Dart. Presentation depends on domain
through Riverpod controllers. Data repositories are mock-first for local
development and tests.

## Security Boundary

Client-side code must not contain live Claude, reputation-provider, Supabase
service-role, RevenueCat, or signing secrets.

Server-only work is scaffolded under `supabase/functions/`:

- `analyze-content`
- `check-link-reputation`
- `check-phone-reputation`
- `draft-report`
- `notify-guardian`

Run `bash scripts/security_audit.sh` before release-oriented work.

## Platform Protection

See `docs/platform-protection.md` for the honest OS capability boundaries.

- Android SMS and call-screening classes are scaffolded but disabled by default.
- iOS SMS Filter and Call Directory source folders exist, but release wiring
  still requires targets, entitlements, App Groups, provisioning, and synced
  data flows.

## Development

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter build apk --debug
bash scripts/security_audit.sh
```

For iOS simulator work on this Mac, use the full Xcode developer path:

```bash
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer \
  /Users/maliks/Flutter/flutter/bin/flutter run \
  -d 15E7F8FE-45DE-4DEB-ABB6-8F524E09B378
```

The current verified simulator target is iPhone 17 Pro.

## Verification Status

Latest local checks:

- `flutter analyze`
- `flutter test`
- `flutter test integration_test/app_smoke_test.dart -d iPhone 17 Pro`
- iPhone 17 Pro simulator launch

## Project Phases

- Phase 0: Flutter scaffold, dependencies, clean architecture, Supabase schema,
  CI, and security-audit baseline.
- Phase 1: Calibrated pure-Dart detection core and Claude Edge Function
  boundary.
- Phases 2-5: Home, verdicts, reputation checks, report drafting, and Guardian
  flows.
- Phases 6-7: Platform protection scaffolds, community awareness, and
  monetization plumbing.
- Phase 8: Hardening, deletion, accessibility settings, CI checks, and premium
  UI/UX revamp.
