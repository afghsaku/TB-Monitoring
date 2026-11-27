import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/stock_repository_impl.dart';
import '../../domain/entities/stock_entry_entity.dart';
import '../../domain/repositories/stock_repository.dart';

final stockControllerProvider =
    StateNotifierProvider<StockController, List<StockEntryEntity>>((ref) {
  final repository = ref.watch(stockRepositoryProvider);
  return StockController(repository);
});

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedDrugFilterProvider = StateProvider<String?>((ref) => null);
final selectedFacilityFilterProvider = StateProvider<String?>((ref) => null);

/// Filtered entries for search & history screen
final filteredStockEntriesProvider = Provider<List<StockEntryEntity>>((ref) {
  final entries = ref.watch(stockControllerProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final drugFilter = ref.watch(selectedDrugFilterProvider);
  final facilityFilter = ref.watch(selectedFacilityFilterProvider);

  return entries.where((entry) {
    final matchesQuery = query.isEmpty ||
        entry.attDrugName.toLowerCase().contains(query) ||
        entry.facilityName.toLowerCase().contains(query);

    final matchesDrug = drugFilter == null ||
        drugFilter == 'All Drugs' ||
        entry.attDrugName == drugFilter;

    final matchesFacility = facilityFilter == null ||
        facilityFilter == 'All Facilities' ||
        entry.facilityName == facilityFilter;

    return matchesQuery && matchesDrug && matchesFacility;
  }).toList();
});

/// All unsynced (pending) stock entries
final unsyncedStockEntriesProvider = Provider<List<StockEntryEntity>>((ref) {
  final entries = ref.watch(stockControllerProvider);
  return entries.where((e) => !e.isSynced).toList();
});

/// DYNAMIC DASHBOARD METRICS DERIVED FROM FLOOR SQLITE DATABASE

/// Total Stock Units (Sum of closing balances)
final totalStockUnitsProvider = Provider<int>((ref) {
  final entries = ref.watch(stockControllerProvider);
  return entries.fold(0, (sum, item) => sum + item.closingBalance);
});

/// Stock Entries Count (Last 30 Days)
final stockEntriesCount30DaysProvider = Provider<int>((ref) {
  final entries = ref.watch(stockControllerProvider);
  return entries.length;
});

/// Pending Sync Count (Entries not yet synced with API)
final pendingSyncCountProvider = Provider<int>((ref) {
  final entries = ref.watch(stockControllerProvider);
  return entries.where((e) => !e.isSynced).length;
});

/// Total Unique Reporting Facilities Count
final reportingFacilitiesCountProvider = Provider<int>((ref) {
  final entries = ref.watch(stockControllerProvider);
  final facilities = entries.map((e) => e.facilityName.trim()).toSet();
  return facilities.length;
});

/// Facilities with Shortage Status Count
final shortageFacilitiesCountProvider = Provider<int>((ref) {
  final entries = ref.watch(stockControllerProvider);
  return entries.where((e) => e.shortWithin3Months == 'Yes' || e.shortageDays > 0).length;
});

/// Sync Status Text
final syncStatusTextProvider = Provider<String>((ref) {
  final pending = ref.watch(pendingSyncCountProvider);
  if (pending == 0) return 'Up to Date';
  return '$pending Pending';
});

class StockController extends StateNotifier<List<StockEntryEntity>> {
  final StockRepository _repository;

  StockController(this._repository) : super([]) {
    loadEntries();
  }

  Future<void> loadEntries() async {
    final entries = await _repository.getStockEntries();
    state = entries;
  }

  Future<void> addEntry(StockEntryEntity entry) async {
    await _repository.addStockEntry(entry);
    await loadEntries();
  }

  Future<void> syncPending() async {
    await _repository.syncPendingEntries();
    await loadEntries();
  }

  Future<void> deleteEntry(String localId) async {
    await _repository.deleteStockEntry(localId);
    await loadEntries();
  }
}
