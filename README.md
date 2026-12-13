# PLATE

A KBTU student who has classes, a dorm kitchen (or only a microwave),
and a limited weekly budget finds dishes they can actually cook in the
free time they have, and keeps a week plan that adapts when the day
changes.

PLATE gives a student meal suggestions that fit one weekly budget,
a set of busy blocks and a real kitchen — set up once — and then
keeps the week plan honest when plans change. The interface is in
English and Russian (Settings → Language). It is **not** a calorie
tracker: it never asks what was eaten and never claims to know.

Screenshots from the Pixel_7 emulator (fake mode, `USE_FAKES=true`).
The signed-release About screenshot is captured for the final
release (see the checklist below):

![Today](docs/screenshot_today.png) ![Dishes](docs/screenshot_dishes.png)

![Week plan](docs/screenshot_plan.png) ![Dish detail](docs/screenshot_dish.png)

## Run

```
flutter pub get
flutter run --dart-define=USE_FAKES=true   # full app, no network; demo / demo
flutter run --dart-define=COLLECTION_HOST=6b1df3fc7933f61bef1bcb99.mockapi.io
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols/1.0.0 --dart-define-from-file=env/prod.json
```

Backend setup, the local json-server fallback and signing are in
[docs/SETUP.md](docs/SETUP.md). A two-minute screen recording of the
main flow belongs in `docs/` (or linked from here) for the final
release.

## Architecture

- `lib/core/`: ApiClient (https, timeouts, bearer token), sealed
  ApiException, secure-storage + shared-preferences helpers, shared
  loading/error/empty/banner views. Reused from our Lab 2.
- `lib/features/<name>/`: `data/` (model, repository interface,
  Fake + Http), `state/` (one ChangeNotifier per feature), `ui/`
  (screens). Features: `auth`, `preferences`, `dishes`, `planner`.
- `main.dart` is the only composition root; `--dart-define=USE_FAKES=true`
  swaps every repository for a deterministic fake.
- `tool/check_layers.sh` keeps `package:http` inside core/api and
  the repositories.

## Quality

```
flutter analyze     # 0 issues
flutter test        # offline suite (see the count below)
bash tool/check_layers.sh   # silent
```

Test count is stated in the release notes for each version; the
suite runs offline against fakes/MockClient in well under 15 s.

## Team

| Area | Owner |
| --- | --- |
| dishes, preferences, core | Aiganym Bakyt |
| auth, planner | Yeleussizova Zhannur |

Full owner/reviewer table: [TEAM.md](TEAM.md). Proposal (approved
scope): [PROPOSAL.md](PROPOSAL.md).

## Decisions

Ten-plus one-line decisions with owners and rejected alternatives:
[docs/decisions.md](docs/decisions.md).

## Pre-release checklist (final release)

Ticked for the release APK that goes to the defence (F16/F17):

- [ ] `flutter analyze`: 0 issues
- [ ] `dart format .`: no diff
- [ ] `flutter test`: all green, offline, under 15 seconds
- [ ] `bash tool/check_layers.sh` prints nothing
- [ ] No `print()`, no bare `!`, no `catch (e) {}` (grep over `lib/`)
- [ ] Version bumped in `pubspec.yaml` and CHANGELOG.md entry added
- [ ] applicationId, icon, splash and app name are ours (`PLATE`)
- [ ] `key.properties` / `*.jks` not in git history (gitignored)
- [ ] Release signed; built with `--obfuscate --split-debug-info`,
      symbols archived per version
- [ ] INTERNET permission in the main Android manifest
- [ ] Installed from the signed release APK on a real phone over
      mobile data and walked through end to end
- [ ] About shows version, mode, environment and hosts;
      `docs/screenshot_about_release.png` captured from it
- [ ] Four current screenshots + screen recording in `docs/`
- [ ] README test count/team table updated; TEAM.md shortlog filled (both ≥ 35%)
