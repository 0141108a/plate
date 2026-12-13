# TEAM

Final Project: PLATE — meal suggestions and a weekly plan for students,
by budget, schedule and free time. One GitHub repository per pair,
two Releases (v1.0.0 week 15, v1.1.0 or later in the exam session).
PLATE is not a calorie tracker: it suggests and plans, it never
claims to know what the user ate.

## Owners (R1/F1)

| Area | Owner | Reviewer |
| --- | --- | --- |
| `lib/features/dishes/**` (catalogue, search, file cache, detail) | Aiganym Bakyt | Yeleussizova Zhannur |
| `lib/features/preferences/**` (onboarding, settings, about, theme) | Aiganym Bakyt | Yeleussizova Zhannur |
| `lib/features/auth/**` (login gate, token, 401 → login) | Yeleussizova Zhannur | Aiganym Bakyt |
| `lib/features/planner/**` (today, week plan, form, adapt) | Yeleussizova Zhannur | Aiganym Bakyt |
| `lib/core/**` (`api`, `storage`, `ui`, `env`, `routes`) | Aiganym Bakyt | Yeleussizova Zhannur |
| `lib/main.dart` composition root, `lib/app.dart`, `lib/home_screen.dart` | both | both |
| `test/**` for dishes + preferences | Aiganym Bakyt | Yeleussizova Zhannur |
| `test/**` for auth + planner, auth-gate widget test | Yeleussizova Zhannur | Aiganym Bakyt |
| Release (signing, obfuscation, symbols, GitHub Releases) | both | both |

Every folder under `lib/` and `test/` is covered above. Each person
owns two features end-to-end (model → repository → notifier → screens
→ tests) and demos them; each must also answer one defence question
about the partner's area, which PR review is for.

## Workflow (R2)

- Work on `feature/<owner>-<area>` branches; merge only through a
  pull request reviewed by the other person. No direct commits to
  `main` except release bumps agreed by both.
- `main` must always pass `flutter analyze`, `dart format` check and
  `flutter test` offline with fakes.
- Commit subjects follow the course style (`feat(planner): …`,
  `fix(dishes): …`, `test(auth): …`, `docs: …`), never "wip"/"final".

## Contributions (R3)

Measured at submission; neither name may be below 35%:

```
$ git shortlog -sn --all
<filled in for the final release>
```

## Backend (R8/F8)

- **Catalogue:** TheMealDB `https://themealdb.com/api/json/v1/1`
  (keyless). Search: `search.php?s=<query>`, detail:
  `lookup.php?i=<id>`. No-match answers `{"meals": null}`. Sample:
  `docs/api_mealdb_sample.json`. The API publishes no cost or cooking
  time, so those fields are nullable and shown as "not estimated".
- **Authentication:** DummyJSON `https://dummyjson.com`,
  `POST /auth/login` (course test account; fake mode uses
  `demo / demo`). Token stored only via `flutter_secure_storage`;
  a 401 from any API expires the session back to the login gate.
- **Collection (CRUD):** MockAPI.io project `plate`, resource
  `plans`, base URL
  `https://6b1df3fc7933f61bef1bcb99.mockapi.io/api/v1`
  (`--dart-define=COLLECTION_HOST=6b1df3fc7933f61bef1bcb99.mockapi.io`;
  fields: dishId, dishTitle, dishCategory,
  thumbnailUrl, weekday, slot, timeLabel, estimatedCostKzt, note,
  status). Create it per `docs/SETUP.md`; a local json-server
  fallback (`tool/mock-db.json`, debug http on the emulator) runs
  the same contract offline. Sample: `docs/api_plans_sample.json`.

Only our own Lab 2 `core/` is reused (api client, sealed exceptions,
secure storage, layer script) — no other Lab 2 code, no backend SDKs;
HTTP goes through `ApiClient` and the repositories only
(`tool/check_layers.sh`).

## Storage

| Value | Where |
| --- | --- |
| Auth token | `flutter_secure_storage` |
| User preferences (budget, diet, busy blocks), theme | `shared_preferences` |
| Last catalogue responses + saved-at time | file cache in app documents |
| Week plan | CRUD backend (`plans` resource); last load kept visible offline with the last error |

## Decisions

See `docs/decisions.md` (owner + rejected alternative per line).
