import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/env.dart';
import '../../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<PackageInfo> _load() => PackageInfo.fromPlatform();

  Widget _row(AppLocalizations l, String label, String value, IconData icon) =>
      ListTile(leading: Icon(icon), title: Text(label), subtitle: Text(value));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.aboutPlate)),
      body: FutureBuilder<PackageInfo>(
        future: _load(),
        builder: (context, snapshot) {
          final info = snapshot.data;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: scheme.primary,
                child: Icon(
                  Icons.restaurant_menu,
                  size: 40,
                  color: scheme.onPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l.appTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(l.aboutBody),
              const SizedBox(height: 16),
              _row(
                l,
                l.aboutVersion,
                info?.version ?? '…',
                Icons.new_releases_outlined,
              ),
              _row(
                l,
                l.aboutBuild,
                info?.buildNumber ?? '…',
                Icons.build_outlined,
              ),
              _row(
                l,
                l.aboutMode,
                Env.useFakes ? l.modeFakes : l.modeReal,
                Env.useFakes ? Icons.cloud_off_outlined : Icons.cloud_outlined,
              ),
              _row(l, l.aboutEnvironment, Env.name, Icons.public_outlined),
              _row(
                l,
                l.aboutCatalogueHost,
                Env.catalogueHost,
                Icons.restaurant_outlined,
              ),
              _row(
                l,
                l.aboutCollectionHost,
                Env.collectionHost,
                Icons.calendar_month_outlined,
              ),
              _row(l, l.aboutAuthHost, Env.authHost, Icons.lock_outline),
            ],
          );
        },
      ),
    );
  }
}
