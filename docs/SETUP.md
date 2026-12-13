# Setup

## Run (fake mode — the defence path, no network)

```
flutter pub get
flutter run --dart-define=USE_FAKES=true
```

Fake sign-in: `demo` / `demo`. Suddenly dropping the network changes
nothing in this mode: the fake catalogue, fake auth and fake plan
cover every screen.

## Run (real APIs)

Catalogue and auth need no setup (TheMealDB and DummyJSON are
keyless). Create the collection backend once:

1. Create a MockAPI.io project named `plate`.
2. Add a resource `plans` with fields: `dishId`, `dishTitle`,
   `dishCategory`, `thumbnailUrl`, `weekday`, `slot`, `timeLabel`,
   `estimatedCostKzt`, `note`, `status` (all strings/numbers as in
   `docs/api_plans_sample.json`).
3. Run with its host:

```
flutter run --dart-define=COLLECTION_HOST=6b1df3fc7933f61bef1bcb99.mockapi.io
```

The live project was created and verified end to end (GET/POST/PUT/
DELETE on `/api/v1/plans`) on 2026-12-13; base URL:
`https://6b1df3fc7933f61bef1bcb99.mockapi.io/api/v1`.

Week-12 evidence: take Postman screenshots of one successful call to
each API (TheMealDB search, DummyJSON login, MockAPI plans GET/POST)
into `docs/`.

### Local fallback instead of MockAPI (debug only)

```
npx json-server tool/mock-db.json --port 3000
flutter run --dart-define=COLLECTION_HOST=10.0.2.2 \
  --dart-define=COLLECTION_SCHEME=http --dart-define=COLLECTION_PORT=3000
```

Emulator only; `http` is refused in release builds by `ApiClient`.

## Build the signed release

Create the upload keystore once (keep it and `android/key.properties`
out of git — both are gitignored; never commit them):

```
keytool -genkey -v -keystore upload-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Point `android/key.properties` at it, then per release version:

```
flutter build apk --release --split-per-abi --obfuscate \
  --split-debug-info=build/symbols/<version> \
  --dart-define-from-file=env/prod.json
```

Archive `build/symbols/<version>` with each GitHub Release next to
the arm64 APK. About shows version/build/mode/environment/hosts —
capture `docs/screenshot_about_release.png` from the release build.

## Quality gates

```
flutter analyze
dart format --output=none --set-exit-if-changed .
flutter test
bash tool/check_layers.sh
```

`http` may appear only in `lib/core/api/` and `*_repository.dart`.
