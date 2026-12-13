import 'package:flutter_test/flutter_test.dart';
import 'package:plate/core/storage/in_memory_secure_store.dart';
import 'package:plate/features/auth/data/fake_auth_repository.dart';
import 'package:plate/features/auth/state/auth_notifier.dart';

void main() {
  test('restore finds an existing token', () async {
    final notifier = AuthNotifier(
      FakeAuthRepository(InMemorySecureStore('tok')),
    );
    await notifier.restore();
    expect(notifier.isSignedIn, isTrue);
  });

  test('wrong demo password surfaces an error and stays signed out', () async {
    final notifier = AuthNotifier(FakeAuthRepository(InMemorySecureStore()));
    await notifier.signIn('demo', 'nope');
    expect(notifier.isSignedIn, isFalse);
    expect(notifier.error, isNotNull);
  });

  test('sign out clears the gate and expireSession forces login', () async {
    final store = InMemorySecureStore();
    final notifier = AuthNotifier(FakeAuthRepository(store));
    await notifier.signIn('demo', 'demo');
    expect(notifier.isSignedIn, isTrue);
    notifier.expireSession();
    expect(notifier.isSignedIn, isFalse);
    await notifier.signOut();
    expect(await store.readToken(), isNull);
  });
}
