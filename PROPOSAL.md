# PLATE — Proposal

**Status: awaiting instructor approval (week 12).** Nothing in the scope
may change after approval except by a written entry in "Scope changes"
below. This is a new app; only our own `core/` from Lab 2 is reused
(API client, sealed exceptions, secure storage, layer script).

## The user and the sentence

A KBTU student who has classes, a dorm kitchen (or only a microwave),
and a limited weekly budget finds dishes they can actually cook in the
free time they have, and keeps a week plan that adapts when the day
changes.

> PLATE gives a student meal suggestions that fit one weekly budget,
> a set of busy blocks and a real kitchen — once, up front — and then
> keeps the week plan honest when plans change.

PLATE is **not** a calorie tracker. It never asks the user to log what
they ate and never claims to know what they ate. A plan item is a
suggestion with a user-chosen status (`planned / swapped / dropped`);
there is no nutrition field in any model.

## Features (each a folder under `lib/features/`, one owner)

| Feature | Owner | What it does |
| --- | --- | --- |
| `dishes` | Aiganym Bakyt | Public catalogue of meals: search-as-you-type against the API query (debounced), offline file cache with a stale banner, dish detail with copy-as-text |
| `preferences` | Aiganym Bakyt | One-time setup (weekly budget, diet, allergies, cooking-time limit, kitchen access, meal times, busy blocks), settings, theme, about |
| `auth` | Yeleussizova Zhannur | Login gate: fake or real sign-in, token in secure storage, sign-out, 401 from any API returns to login |
| `planner` | Yeleussizova Zhannur | Today screen with ranked ideas, weekly plan CRUD on the backend, plan form, and the Adapt flow that suggests swaps when busy blocks or free minutes change |

## Screens (7+)

1. **Login** — username/password form, validators beside fields, demo hint in fake mode.
2. **Onboarding / Edit preferences** — first-launch setup; loading-free form that survives the keyboard; later reachable from Settings.
3. **Today** — today's planned meals + budget left + ranked ideas; layout changes at 600 px.
4. **Dishes list** — search (debounced), diet filter chips, offline stale banner, grid from 600 px; loading / error / empty / data states.
5. **Dish detail** — photo, facts (cost/time shown only when known), ingredients, instructions, copy-as-text, "Add to my plan".
6. **My plan (week)** — Mon–Sun grouped CRUD list joined with catalogue dishes, estimated total vs budget, offline banner, destructive actions ask first.
7. **Plan form** — add/edit meal; the time validator depends on the chosen slot (breakfast at 19:00 is flagged beside the field).
8. **Adapt today** — free-minutes picker; suggestions for items clashing with busy blocks; accepting a swap is the user's explicit tap.
9. **Settings** — preferences summary, edit entry point, theme (system/light/dark), sign out with confirmation.
10. **About** — version, build, mode (FAKES/REAL), environment, catalogue/collection/auth hosts.

## Data

- **Catalogue (public API, no key):** TheMealDB,
  `https://themealdb.com/api/json/v1/1` — `search.php?s=` (own query,
  debounced; growth requirement) and `lookup.php?i=`.
  `Dish(idMeal→id, strMeal→title, strCategory, strArea?,
  strMealThumb?, strInstructions?, strIngredient1..20→ingredients,
  strTags?)`. TheMealDB returns `{"meals": null}` on no match.
  It publishes **no cost and no cooking time**, so
  `estimatedCostKzt?` / `cookMinutes?` stay null for API dishes and
  the UI says "not estimated" instead of inventing values.
- **Auth (public API):** DummyJSON `POST /auth/login` (course test
  account), token → secure storage. Fake mode: `demo / demo`.
- **Collection (CRUD backend):** MockAPI.io project for PLATE,
  resource `plans`, base URL from `--dart-define=COLLECTION_HOST`
  (see TEAM.md/SETUP.md). `MealPlanItem(id, dishId, dishTitle,
  dishCategory, thumbnailUrl?, weekday 1..7, slot, timeLabel,
  estimatedCostKzt?, note, status)` — the dish snapshot is stored so
  the plan renders offline; the join with the live catalogue dish is
  a model (`PlannedMeal.join`) with a test. Local fallback:
  json-server with `tool/mock-db.json` in debug.
- **Models with nested/nullable fields:** `UserPreferences` holds a
  list of nested `BusySlot(weekday, start, end, label)`; `Dish` and
  `MealPlanItem` nullable fields are listed above.

## Storage and device

- Token → `flutter_secure_storage`; preferences + theme →
  `shared_preferences` (JSON under one key each); last catalogue
  responses → file cache in app documents, saved-at timestamp written
  with the data for the stale banner ("saved 2 h ago").
- Plan → the CRUD backend; offline the last loaded plan stays visible
  with the last error named.
- One device feature: **copy/share as text** — a dish summary and the
  whole week plan copy to the clipboard as plain text.

## Split

| Area | Owner | Reviewer |
| --- | --- | --- |
| `features/dishes`, `features/preferences`, `lib/core` | Aiganym Bakyt | Yeleussizova Zhannur |
| `features/auth`, `features/planner` | Yeleussizova Zhannur | Aiganym Bakyt |
| `main.dart` composition root, TEAM.md, releases | both (reviewed) | both |

Aiganym demos dishes + preferences/onboarding. Zhannur demos the
auth gate + planner (today, week plan, adapt). Each reviews the
other's pull requests; neither name may drop below 35% of commits
(`git shortlog -sn`).

## Risks

1. **TheMealDB has no cost/cooking-time and may rate-limit** →
   nullable estimates shown honestly; fake catalogue (deterministic,
   full estimates) is the defence path with `USE_FAKES=true`;
   file cache keeps the last good response offline.
2. **MockAPI project limits / downtime** → the same repository
   contract runs against a local json-server in debug
   (`tool/mock-db.json`), and fake mode covers the exam machine with
   no network at all.

## Scope changes after approval

| Date | Change | Agreed with |
| --- | --- | --- |
| — | (none yet) | — |
