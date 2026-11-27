import 'package:floor/floor.dart';
import 'stock_entry_table.dart';

@dao
abstract class StockDao {
  @Query('SELECT * FROM stock_entries ORDER BY reportDate DESC')
  Future<List<StockEntryTable>> getAllEntries();

  @Query('SELECT * FROM stock_entries WHERE isSynced = 0')
  Future<List<StockEntryTable>> getUnsyncedEntries();

  @Query('SELECT * FROM stock_entries WHERE localId = :localId')
  Future<StockEntryTable?> getEntryByLocalId(String localId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertEntry(StockEntryTable entry);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertEntries(List<StockEntryTable> entries);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateEntry(StockEntryTable entry);

  @Query('DELETE FROM stock_entries WHERE localId = :localId')
  Future<void> deleteEntryByLocalId(String localId);

  @Query('DELETE FROM stock_entries')
  Future<void> clearAll();
}
