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
```

## Phase 1

The detection core now uses a pure Dart `CalibrateScamVerdict` use case, exercised against every row in `seed/mock_scam_examples.json`. The mock repository remains the provider default so tests and local development stay offline.

The Supabase Edge Function scaffold lives at `supabase/functions/analyze-content/index.ts`. It reads `ANTHROPIC_API_KEY` only from Edge Function environment variables, validates Claude JSON, retries once on malformed output, and degrades to a cautious `suspicious` verdict instead of failing open.
