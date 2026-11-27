import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/local/app_database.dart';
import '../../../../core/local/stock_dao.dart';
import '../../../../core/local/stock_entry_table.dart';

final appDatabaseProvider = FutureProvider<AppDatabase>((ref) async {
  return await $FloorAppDatabase.databaseBuilder('tb_monitoring.db').build();
});

final stockLocalDataSourceProvider = Provider<StockLocalDataSource>((ref) {
  final asyncDb = ref.watch(appDatabaseProvider);
  final db = asyncDb.valueOrNull;
  return StockLocalDataSourceImpl(db?.stockDao);
});

abstract class StockLocalDataSource {
  Future<List<StockEntryTable>> getAllEntries();
  Future<List<StockEntryTable>> getUnsyncedEntries();
  Future<void> saveEntry(StockEntryTable entry);
  Future<void> saveEntries(List<StockEntryTable> entries);
  Future<void> deleteEntry(String localId);
}

class StockLocalDataSourceImpl implements StockLocalDataSource {
  final StockDao? _stockDao;

  StockLocalDataSourceImpl(this._stockDao);

  @override
  Future<List<StockEntryTable>> getAllEntries() async {
    final dao = _stockDao;
    if (dao == null) return [];
    return await dao.getAllEntries();
  }

  @override
  Future<List<StockEntryTable>> getUnsyncedEntries() async {
    final dao = _stockDao;
    if (dao == null) return [];
    return await dao.getUnsyncedEntries();
  }

  @override
  Future<void> saveEntry(StockEntryTable entry) async {
    final dao = _stockDao;
    if (dao == null) return;
    await dao.insertEntry(entry);
  }

  @override
  Future<void> saveEntries(List<StockEntryTable> entries) async {
    final dao = _stockDao;
    if (dao == null) return;
    await dao.insertEntries(entries);
  }

  @override
  Future<void> deleteEntry(String localId) async {
    final dao = _stockDao;
    if (dao == null) return;
    await dao.deleteEntryByLocalId(localId);
  }
}
