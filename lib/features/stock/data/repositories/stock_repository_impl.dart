import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/stock_entry_entity.dart';
import '../../domain/repositories/stock_repository.dart';
import '../datasources/stock_local_data_source.dart';
import '../datasources/stock_remote_data_source.dart';
import '../models/stock_entry_dto.dart';

final stockRepositoryProvider = Provider<StockRepository>((ref) {
  final remoteDataSource = ref.watch(stockRemoteDataSourceProvider);
  final localDataSource = ref.watch(stockLocalDataSourceProvider);
  return StockRepositoryImpl(remoteDataSource, localDataSource);
});

class StockRepositoryImpl implements StockRepository {
  final StockRemoteDataSource _remoteDataSource;
  final StockLocalDataSource _localDataSource;

  StockRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<List<StockEntryEntity>> getStockEntries() async {
    final tables = await _localDataSource.getAllEntries();
    return tables.map((t) => t.toEntity()).toList();
  }

  @override
  Future<void> addStockEntry(StockEntryEntity entry) async {
    // 1. Save locally first in Floor SQLite Database
    await _localDataSource.saveEntry(entry.toTable());

    // 2. Try syncing immediately with remote API
    try {
      await syncPendingEntries();
    } catch (_) {
      // Offline fallback: saved locally; sync will retry when connected
    }
  }

  @override
  Future<void> syncPendingEntries() async {
    final unsyncedTables = await _localDataSource.getUnsyncedEntries();
    if (unsyncedTables.isEmpty) return;

    final requestItems = unsyncedTables
        .map((t) => StockEntryRequestItemDto.fromEntity(t.toEntity()))
        .toList();

    final responseDto = await _remoteDataSource.syncStockEntries(
      SyncStockRequestDto(entries: requestItems),
    );

    if (responseDto.status == 1 && responseDto.data.isNotEmpty) {
      for (final item in responseDto.data) {
        final syncedEntity = item.toEntity();
        await _localDataSource.saveEntry(syncedEntity.toTable());
      }
    }
  }

  @override
  Future<void> deleteStockEntry(String localId) async {
    await _localDataSource.deleteEntry(localId);
  }
}
