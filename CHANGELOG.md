# Changelog

All notable changes follow Keep a Changelog. Version bumps land in
`pubspec.yaml` between releases.

## [Unreleased]

### Added

- Full Russian localization alongside English (ARB + gen-l10n),
  with a persisted Language picker (system / English / Русский).
- Pink theme, custom plate launcher icon (incl. adaptive icon)
  and a pink native splash generated from the same artwork.

## [1.0.0] - week 15 milestone

### Added

- PLATE app shell with login gate (fake `demo/demo` or DummyJSON),
  first-launch onboarding (budget, diet, allergies, kitchen, meal
  times, busy blocks), and settings with theme + sign-out.
- Dish catalogue against TheMealDB: debounced search-as-you-type,
  diet filter chips, dish detail with copy-as-text, offline file
  cache with stale banner and cache age.
- Today screen: today's planned meals, estimated week cost vs the
  weekly budget, and ranked dish ideas by budget/diet/cooking time.
- Weekly plan CRUD (MockAPI `plans`, fake and json-server fallback),
  plan form with a slot-dependent time validator, and the Adapt flow
  that suggests swaps when busy blocks or free minutes change.
- About screen (version, mode, environment, hosts), sealed
  `ApiException` mapping on every screen, 401 back to the login gate.
- Deterministic fakes for every repository (`USE_FAKES=true` runs
  the whole app offline) and the offline test suite.
