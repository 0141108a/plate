abstract final class Env {
  static const name = String.fromEnvironment('ENV', defaultValue: 'dev');

  // TheMealDB public catalogue. Paths live in HttpDishRepository.
  static const catalogueHost = String.fromEnvironment(
    'CATALOGUE_HOST',
    defaultValue: 'themealdb.com',
  );

  static const catalogueBasePath = String.fromEnvironment(
    'CATALOGUE_BASE_PATH',
    defaultValue: '/api/json/v1/1',
  );

  static const authHost = String.fromEnvironment(
    'AUTH_HOST',
    defaultValue: 'dummyjson.com',
  );

  // MockAPI (or any mock CRUD service) holding the `plans` resource.
  // Create the project per docs/SETUP.md, then pass its real host with
  // --dart-define=COLLECTION_HOST=... ; the default is a placeholder.
  static const collectionHost = String.fromEnvironment(
    'COLLECTION_HOST',
    defaultValue: 'example.mockapi.io',
  );

  static const collectionBasePath = String.fromEnvironment(
    'COLLECTION_BASE_PATH',
    defaultValue: '/api/v1',
  );

  // https everywhere; http only for a local mock server in debug builds
  // (emulator reaches the laptop at 10.0.2.2 over http, debug only).
  static const collectionScheme = String.fromEnvironment(
    'COLLECTION_SCHEME',
    defaultValue: 'https',
  );

  // 0 = scheme default port (443/80); set e.g. 3000 for local json-server.
  static const collectionPort = int.fromEnvironment(
    'COLLECTION_PORT',
    defaultValue: 0,
  );

  static const useFakes = bool.fromEnvironment('USE_FAKES');
}
