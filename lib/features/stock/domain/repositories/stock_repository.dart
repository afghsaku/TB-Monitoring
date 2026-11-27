import '../entities/stock_entry_entity.dart';

abstract class StockRepository {
  Future<List<StockEntryEntity>> getStockEntries();
  Future<void> addStockEntry(StockEntryEntity entry);
  Future<void> syncPendingEntries();
  Future<void> deleteStockEntry(String localId);
}
