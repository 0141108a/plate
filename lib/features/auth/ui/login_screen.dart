import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/env.dart';
import '../../../core/ui/error_message.dart';
import '../../../l10n/app_localizations.dart';
import '../../preferences/ui/language_picker.dart';
import '../state/auth_notifier.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController(text: 'demo');
  final _password = TextEditingController(text: 'demo');

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }
    await context.read<AuthNotifier>().signIn(
      _username.text.trim(),
      _password.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = context.watch<AuthNotifier>();
    final error = auth.error;
    final showError = error != null && error is! UnauthorizedException;
    return Scaffold(
      appBar: AppBar(title: Text(l.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const _Intro(),
          const SizedBox(height: 24),
          _LoginForm(
            formKey: _formKey,
            username: _username,
            password: _password,
          ),
          const SizedBox(height: 16),
          if (showError) _LoginError(message: localizedMessageFor(l, error)),
          const SizedBox(height: 16),
          _SignInButton(busy: auth.isBusy, onPressed: _submit),
          const SizedBox(height: 24),
          const LanguagePicker(),
          if (Env.useFakes) ...[
            const SizedBox(height: 16),
            Text(l.loginDemoHint, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 34,
          backgroundColor: scheme.primary,
          child: Icon(Icons.restaurant_menu, size: 34, color: scheme.onPrimary),
        ),
        const SizedBox(height: 16),
        Text(l.loginHeadline, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(l.loginIntro),
      ],
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.formKey,
    required this.username,
    required this.password,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController username;
  final TextEditingController password;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    String? required(String? value, String label) =>
        (value == null || value.trim().isEmpty) ? l.requiredField(label) : null;
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: username,
            decoration: InputDecoration(
              labelText: l.username,
              prefixIcon: const Icon(Icons.person_outline),
            ),
            validator: (v) => required(v, l.username),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: password,
            decoration: InputDecoration(
              labelText: l.password,
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            obscureText: true,
            validator: (v) => required(v, l.password),
          ),
        ],
      ),
    );
  }
}

class _LoginError extends StatelessWidget {
  const _LoginError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Text(
    message,
    style: TextStyle(color: Theme.of(context).colorScheme.error),
    textAlign: TextAlign.center,
  );
}

class _SignInButton extends StatelessWidget {
  const _SignInButton({required this.busy, required this.onPressed});

  final bool busy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: busy
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.login),
      label: Text(l.signIn),
    );
  }
}
