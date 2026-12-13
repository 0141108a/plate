import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'dish.dart';

class CachedDishes {
  const CachedDishes({required this.dishes, required this.savedAt});

  final List<Dish> dishes;
  final DateTime savedAt;
}

abstract interface class DishCache {
  Future<CachedDishes?> read(String query);

  Future<void> write(String query, List<Dish> dishes, DateTime savedAt);
}

class MemoryDishCache implements DishCache {
  final Map<String, CachedDishes> _entries = {};

  @override
  Future<CachedDishes?> read(String query) async => _entries[query];

  @override
  Future<void> write(String query, List<Dish> dishes, DateTime savedAt) async {
    _entries[query] = CachedDishes(dishes: dishes, savedAt: savedAt);
  }
}

/// Last good catalogue response per query, in the application documents
/// directory (survives restarts, unlike temp). The saved-at timestamp is
/// written with the data and parsed back for the stale banner.
class FileDishCache implements DishCache {
  FileDishCache([Future<Directory> Function()? directoryOf])
    : _directoryOf = directoryOf ?? getApplicationDocumentsDirectory;

  static const _fileName = 'plate_dishes_cache.json';

  final Future<Directory> Function() _directoryOf;

  Future<File> _file() async {
    final dir = await _directoryOf();
    return File('${dir.path}${Platform.pathSeparator}$_fileName');
  }

  Future<Map<String, dynamic>> _readAll() async {
    try {
      final file = await _file();
      if (!await file.exists()) {
        return {};
      }
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map<String, dynamic> ? decoded : {};
    } on FormatException {
      return {};
    } on FileSystemException {
      return {};
    }
  }

  @override
  Future<CachedDishes?> read(String query) async {
    final all = await _readAll();
    final entry = all[query];
    if (entry is! Map<String, dynamic>) {
      return null;
    }
    final savedAt = DateTime.tryParse(entry['savedAt']?.toString() ?? '');
    final rawDishes = entry['dishes'];
    if (savedAt == null || rawDishes is! List) {
      return null;
    }
    return CachedDishes(
      savedAt: savedAt,
      dishes: rawDishes
          .whereType<Map<String, dynamic>>()
          .map(Dish.fromJson)
          .toList(),
    );
  }

  @override
  Future<void> write(String query, List<Dish> dishes, DateTime savedAt) async {
    final all = await _readAll();
    all[query] = {
      'savedAt': savedAt.toIso8601String(),
      'dishes': dishes.map((d) => d.toJson()).toList(),
    };
    final file = await _file();
    await file.writeAsString(jsonEncode(all), flush: true);
  }
}
