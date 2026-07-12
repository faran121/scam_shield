# Scam Shield

Phase 0 Flutter scaffold for Scam Shield.

The project has read and carries `docs/flutter-app-coding-standards.md`. Phase 0 applies the standards sections for:

- feature-first layered architecture with pure Dart domain entities and use cases;
- mock-first provider defaults;
- Riverpod, go_router, Dio, Supabase, RevenueCat, Firebase, and notification dependencies;
- security boundaries that keep Claude and reputation provider secrets out of the app;
- theme-token based UI with large text and high-contrast hooks;
- Supabase schema and RLS for profiles, checks, reports, guardian links, community reports, and protection status.

Run:

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter build apk --debug
bash scripts/security_audit.sh
```

## Phase 1

The detection core now uses a pure Dart `CalibrateScamVerdict` use case, exercised against every row in `seed/mock_scam_examples.json`. The mock repository remains the provider default so tests and local development stay offline.

The Supabase Edge Function scaffold lives at `supabase/functions/analyze-content/index.ts`. It reads `ANTHROPIC_API_KEY` only from Edge Function environment variables, validates Claude JSON, retries once on malformed output, and degrades to a cautious `suspicious` verdict instead of failing open.

## Phases 2-5

- Phase 2: Home, Verdict, recent checks, loading/error states, and readable scam guidance now work against the detection core.
- Phase 3: Link, phone, and call-log paths are wired through mock reputation signals and matching Edge Function stubs.
- Phase 4: Report drafting is review-first and copy-only; the app never auto-sends anything.
- Phase 5: Guardian invitations, consent acceptance, summary/detail sharing, alerts, and dashboard state are mock-backed and privacy-scoped.

## Phases 6-7

- Phase 6: Protection status now has interactive setup state, Android SMS/call-screening stubs, and iOS SMS Filter / Call Directory source scaffolds. See `docs/platform-protection.md`.
- Phase 7: Community awareness feed, anonymized mock reports, and Free/Pro/Family monetization plumbing are mock-backed. Live RevenueCat keys are not stored in the app.

## Phase 8

- Check history deletion is wired through the clean architecture layers.
- Large-text and high-contrast settings now affect app rendering.
- CI runs format, analyze, tests, Android debug build, and the local security audit.
- `scripts/security_audit.sh` checks that server-only secret markers do not appear in client-side source and runs gitleaks/osv/actionlint when available.
