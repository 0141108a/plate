import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/api/api_client.dart';
import 'core/env.dart';
import 'core/storage/flutter_secure_store.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/data/fake_auth_repository.dart';
import 'features/auth/data/http_auth_repository.dart';
import 'features/auth/state/auth_notifier.dart';
import 'features/dishes/data/dish_cache.dart';
import 'features/dishes/data/dish_repository.dart';
import 'features/dishes/data/fake_dish_repository.dart';
import 'features/dishes/data/http_dish_repository.dart';
import 'features/dishes/state/dish_notifier.dart';
import 'features/planner/data/fake_plan_repository.dart';
import 'features/planner/data/http_plan_repository.dart';
import 'features/planner/data/plan_repository.dart';
import 'features/planner/state/plan_notifier.dart';
import 'features/preferences/data/preferences_repository.dart';
import 'features/preferences/state/preferences_notifier.dart';
import 'features/preferences/state/settings_notifier.dart';

/// Composition root: the only place that knows which repository
/// implementation (fake or HTTP) backs each feature.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final store = FlutterSecureStore();

  final AuthRepository authRepository;
  final DishRepository dishRepository;
  final PlanRepository planRepository;
  if (Env.useFakes) {
    authRepository = FakeAuthRepository(store);
    dishRepository = FakeDishRepository();
    planRepository = FakePlanRepository();
  } else {
    final loginClient = ApiClient.live(
      host: Env.authHost,
      store: store,
      authenticated: false,
    );
    final catalogueClient = ApiClient.live(
      host: Env.catalogueHost,
      store: store,
      authenticated: false,
    );
    final collectionClient = ApiClient.live(
      host: Env.collectionHost,
      store: store,
      scheme: Env.collectionScheme,
      port: Env.collectionPort > 0 ? Env.collectionPort : null,
    );
    authRepository = HttpAuthRepository(loginClient, store);
    dishRepository = HttpDishRepository(
      catalogueClient,
      FileDishCache(),
      basePath: Env.catalogueBasePath,
    );
    planRepository = HttpPlanRepository(
      collectionClient,
      basePath: Env.collectionBasePath,
    );
  }

  final settings = SettingsNotifier(prefs);
  final preferences = PreferencesNotifier(SharedPreferencesRepository(prefs));
  await preferences.load();
  final auth = AuthNotifier(authRepository);
  await auth.restore();

  // 401 from either API must land back on the login gate (F3).
  final dishNotifier = DishNotifier(
    dishRepository,
    onUnauthorized: auth.expireSession,
  )..loadInitial();
  final planNotifier = PlanNotifier(
    planRepository,
    onUnauthorized: auth.expireSession,
  )..load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: preferences),
        ChangeNotifierProvider.value(value: auth),
        ChangeNotifierProvider.value(value: dishNotifier),
        ChangeNotifierProvider.value(value: planNotifier),
      ],
      child: const App(),
    ),
  );
}
