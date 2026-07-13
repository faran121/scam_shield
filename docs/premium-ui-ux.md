# Premium UI/UX Notes

Scam Shield should feel like a premium iOS utility: calm, warm, protective, and
easy to understand at a glance.

## Product Principles

- The first screen is the working safety check console, not a landing page.
- One obvious primary action should exist on the main screen: `Check safety`.
- Fast paths are secondary shortcuts and must stay compact.
- Copy should explain risk in plain language, without security jargon.
- Users should never wonder whether the app sent something automatically:
  report drafting is review-first and copy-only.

## Visual Direction

- Use warm off-white, peach, bronze, and safety-teal accents.
- Prefer large radii in the 24-38 px range for primary cards and controls.
- Use soft gradient surfaces and subtle glowing outlines for premium depth.
- Avoid dense flat grids for primary actions.
- Avoid text-heavy segmented controls in narrow cards. Use wrapping chips or
  horizontal scrolling where labels can grow.
- Keep cards un-nested. Use cards for actual grouped tools and repeated items.

## Home Screen

The home screen is organized as:

1. Hero: short trust promise and private-check signal.
2. Safety check panel: type chips, paste field, and primary CTA.
3. Fast paths: compact list actions for link, call, phone, and Guardian.
4. Recent checks: local history preview.

The type selector must wrap cleanly on iPhone-width screens. The fast path list
must not dominate the first viewport.

## Accessibility

- Large text and high contrast settings must remain wired through app theme
  providers.
- Text must fit inside buttons and chips without clipping.
- The main flow should remain usable when labels wrap.
- Icons should clarify action type but never replace critical text labels.

## Verification

Before accepting a visual revamp:

```bash
flutter analyze
flutter test
flutter test integration_test/app_smoke_test.dart -d <simulator-id>
```

Then launch on the iPhone simulator and capture the home screen to check:

- no tab or chip overflow;
- fast paths remain compact;
- primary action is easy to find;
- cards have consistent radii, outlines, and spacing;
- text does not collide with the Dynamic Island or safe areas.
