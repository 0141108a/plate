# Decisions

One line each: decision — owner — rejected alternative.

- No calorie or nutrition field in any model; a plan item is a suggestion with a user-chosen status (`planned/swapped/dropped`), never a record of eating — Aiganym Bakyt — rejected a calorie-tracker log, which the brief forbids by product definition.
- Busy schedule is entered once as weekly busy blocks, not read from a calendar — Yeleussizova Zhannur — rejected calendar/device-calendar sync, which needs permissions PLATE does not need.
- Cost and cooking time are nullable and shown as "not estimated" for public-API dishes — Aiganym Bakyt — rejected inventing estimates from category heuristics the data cannot support.
- Diet fit for API dishes uses ingredient heuristics labelled "by ingredients" — Aiganym Bakyt — rejected claiming certified halal/vegetarian status from TheMealDB data.
- Allergy matches are hard exclusions in the recommender (substring, case-insensitive) — Yeleussizova Zhannur — rejected a soft score penalty, which could still suggest an allergen dish.
- Catalogue growth is search-as-you-type against TheMealDB `s=` with a 300 ms debounce and a request-id guard — Aiganym Bakyt — rejected fetching a whole list and filtering locally, which F4 forbids.
- Last good catalogue response per query is cached in app documents with its saved-at time for the stale banner — Aiganym Bakyt — rejected temp-directory cache, which the OS may clear.
- Plan items store a dish snapshot; `PlannedMeal.join` prefers the live catalogue dish — Yeleussizova Zhannur — rejected id-only plan items, which render blank offline and when a dish disappears.
- Adaptation only suggests swaps; accepting is an explicit user tap that sets status `swapped` — Yeleussizova Zhannur — rejected silently rewriting today's plan when busy blocks change.
- The weekly plan is a MockAPI `plans` resource behind one repository contract, with json-server fallback in debug — Yeleussizova Zhannur — rejected Firebase/Firestore, which F8 forbids (no backend SDKs outside the course).
- Auth is DummyJSON in real mode and `demo/demo` in fake mode, token only in secure storage, 401 expires to the gate — Yeleussizova Zhannur — rejected storing the token in shared_preferences next to ordinary settings.
- Fakes are deterministic and complete (`USE_FAKES=true` runs every screen offline) and the defence path — both — rejected demoing only against live APIs, which depend on exam-room Wi-Fi.
- Interface ships in English and Russian via gen-l10n ARB files with a persisted language setting (system/en/ru) — Aiganym Bakyt — rejected hardcoded per-widget ternaries and English-only UI.
- Pink seed theme with launcher/splash icons generated from one plate artwork — both — rejected the default green seed and stock Flutter icon.
