import 'package:hive/hive.dart';

class EntityCacheService<TCache, TDomain> {
  EntityCacheService({
    required Box<TCache> box,
    required String Function(TDomain item) keyBuilder,
    required TCache Function(TDomain item) toCache,
    required TDomain Function(TCache cache) fromCache,
  })  : _box = box,
        _keyBuilder = keyBuilder,
        _toCache = toCache,
        _fromCache = fromCache;

  final Box<TCache> _box;
  final String Function(TDomain item) _keyBuilder;
  final TCache Function(TDomain item) _toCache;
  final TDomain Function(TCache cache) _fromCache;

  Future<void> saveAll(List<TDomain> items) async {
    final newEntries = <String, TCache>{
      for (final item in items) _keyBuilder(item): _toCache(item),
    };

    final keysToDelete = <String>[];
    for (final key in _box.keys.cast<String>()) {
      if (!newEntries.containsKey(key)) {
        keysToDelete.add(key);
      }
    }

    final entriesToPut = <String, TCache>{};
    for (final MapEntry<String, TCache>(key: key, value: newValue) in newEntries.entries) {
      final existing = _box.get(key);
      if (existing != newValue) {
        entriesToPut[key] = newValue;
      }
    }

    if (keysToDelete.isEmpty && entriesToPut.isEmpty) {
      return;
    }

    if (keysToDelete.isNotEmpty) {
      await _box.deleteAll(keysToDelete);
    }
    if (entriesToPut.isNotEmpty) {
      await _box.putAll(entriesToPut);
    }
  }

  List<TDomain> loadAll() => _box.values.map(_fromCache).toList(growable: false);
}

