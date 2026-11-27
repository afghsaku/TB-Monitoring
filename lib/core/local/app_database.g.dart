// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  StockDao? _stockDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `stock_entries` (`localId` TEXT NOT NULL, `remoteId` INTEGER, `userId` INTEGER NOT NULL, `districtId` INTEGER NOT NULL, `reportDate` TEXT NOT NULL, `facilityName` TEXT NOT NULL, `attDrugName` TEXT NOT NULL, `openingBalance` INTEGER NOT NULL, `qtyReceivedNtp` INTEGER NOT NULL, `qtyReceivedDomestic` INTEGER NOT NULL, `utilityDispensed` INTEGER NOT NULL, `returnToCoordinator` INTEGER NOT NULL, `expiredDiscarded` INTEGER NOT NULL, `closingBalance` INTEGER NOT NULL, `shortWithin3Months` TEXT NOT NULL, `shortageReviewQuarterly` TEXT NOT NULL, `shortageDays` INTEGER NOT NULL, `isSynced` INTEGER NOT NULL, `createdAt` TEXT, `updatedAt` TEXT, PRIMARY KEY (`localId`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  StockDao get stockDao {
    return _stockDaoInstance ??= _$StockDao(database, changeListener);
  }
}

class _$StockDao extends StockDao {
  _$StockDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _stockEntryTableInsertionAdapter = InsertionAdapter(
            database,
            'stock_entries',
            (StockEntryTable item) => <String, Object?>{
                  'localId': item.localId,
                  'remoteId': item.remoteId,
                  'userId': item.userId,
                  'districtId': item.districtId,
                  'reportDate': item.reportDate,
                  'facilityName': item.facilityName,
                  'attDrugName': item.attDrugName,
                  'openingBalance': item.openingBalance,
                  'qtyReceivedNtp': item.qtyReceivedNtp,
                  'qtyReceivedDomestic': item.qtyReceivedDomestic,
                  'utilityDispensed': item.utilityDispensed,
                  'returnToCoordinator': item.returnToCoordinator,
                  'expiredDiscarded': item.expiredDiscarded,
                  'closingBalance': item.closingBalance,
                  'shortWithin3Months': item.shortWithin3Months,
                  'shortageReviewQuarterly': item.shortageReviewQuarterly,
                  'shortageDays': item.shortageDays,
                  'isSynced': item.isSynced ? 1 : 0,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt
                }),
        _stockEntryTableUpdateAdapter = UpdateAdapter(
            database,
            'stock_entries',
            ['localId'],
            (StockEntryTable item) => <String, Object?>{
                  'localId': item.localId,
                  'remoteId': item.remoteId,
                  'userId': item.userId,
                  'districtId': item.districtId,
                  'reportDate': item.reportDate,
                  'facilityName': item.facilityName,
                  'attDrugName': item.attDrugName,
                  'openingBalance': item.openingBalance,
                  'qtyReceivedNtp': item.qtyReceivedNtp,
                  'qtyReceivedDomestic': item.qtyReceivedDomestic,
                  'utilityDispensed': item.utilityDispensed,
                  'returnToCoordinator': item.returnToCoordinator,
                  'expiredDiscarded': item.expiredDiscarded,
                  'closingBalance': item.closingBalance,
                  'shortWithin3Months': item.shortWithin3Months,
                  'shortageReviewQuarterly': item.shortageReviewQuarterly,
                  'shortageDays': item.shortageDays,
                  'isSynced': item.isSynced ? 1 : 0,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StockEntryTable> _stockEntryTableInsertionAdapter;

  final UpdateAdapter<StockEntryTable> _stockEntryTableUpdateAdapter;

  @override
  Future<List<StockEntryTable>> getAllEntries() async {
    return _queryAdapter.queryList(
        'SELECT * FROM stock_entries ORDER BY reportDate DESC',
        mapper: (Map<String, Object?> row) => StockEntryTable(
            localId: row['localId'] as String,
            remoteId: row['remoteId'] as int?,
            userId: row['userId'] as int,
            districtId: row['districtId'] as int,
            reportDate: row['reportDate'] as String,
            facilityName: row['facilityName'] as String,
            attDrugName: row['attDrugName'] as String,
            openingBalance: row['openingBalance'] as int,
            qtyReceivedNtp: row['qtyReceivedNtp'] as int,
            qtyReceivedDomestic: row['qtyReceivedDomestic'] as int,
            utilityDispensed: row['utilityDispensed'] as int,
            returnToCoordinator: row['returnToCoordinator'] as int,
            expiredDiscarded: row['expiredDiscarded'] as int,
            closingBalance: row['closingBalance'] as int,
            shortWithin3Months: row['shortWithin3Months'] as String,
            shortageReviewQuarterly: row['shortageReviewQuarterly'] as String,
            shortageDays: row['shortageDays'] as int,
            isSynced: (row['isSynced'] as int) != 0,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?));
  }

  @override
  Future<List<StockEntryTable>> getUnsyncedEntries() async {
    return _queryAdapter.queryList(
        'SELECT * FROM stock_entries WHERE isSynced = 0',
        mapper: (Map<String, Object?> row) => StockEntryTable(
            localId: row['localId'] as String,
            remoteId: row['remoteId'] as int?,
            userId: row['userId'] as int,
            districtId: row['districtId'] as int,
            reportDate: row['reportDate'] as String,
            facilityName: row['facilityName'] as String,
            attDrugName: row['attDrugName'] as String,
            openingBalance: row['openingBalance'] as int,
            qtyReceivedNtp: row['qtyReceivedNtp'] as int,
            qtyReceivedDomestic: row['qtyReceivedDomestic'] as int,
            utilityDispensed: row['utilityDispensed'] as int,
            returnToCoordinator: row['returnToCoordinator'] as int,
            expiredDiscarded: row['expiredDiscarded'] as int,
            closingBalance: row['closingBalance'] as int,
            shortWithin3Months: row['shortWithin3Months'] as String,
            shortageReviewQuarterly: row['shortageReviewQuarterly'] as String,
            shortageDays: row['shortageDays'] as int,
            isSynced: (row['isSynced'] as int) != 0,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?));
  }

  @override
  Future<StockEntryTable?> getEntryByLocalId(String localId) async {
    return _queryAdapter.query('SELECT * FROM stock_entries WHERE localId = ?1',
        mapper: (Map<String, Object?> row) => StockEntryTable(
            localId: row['localId'] as String,
            remoteId: row['remoteId'] as int?,
            userId: row['userId'] as int,
            districtId: row['districtId'] as int,
            reportDate: row['reportDate'] as String,
            facilityName: row['facilityName'] as String,
            attDrugName: row['attDrugName'] as String,
            openingBalance: row['openingBalance'] as int,
            qtyReceivedNtp: row['qtyReceivedNtp'] as int,
            qtyReceivedDomestic: row['qtyReceivedDomestic'] as int,
            utilityDispensed: row['utilityDispensed'] as int,
            returnToCoordinator: row['returnToCoordinator'] as int,
            expiredDiscarded: row['expiredDiscarded'] as int,
            closingBalance: row['closingBalance'] as int,
            shortWithin3Months: row['shortWithin3Months'] as String,
            shortageReviewQuarterly: row['shortageReviewQuarterly'] as String,
            shortageDays: row['shortageDays'] as int,
            isSynced: (row['isSynced'] as int) != 0,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?),
        arguments: [localId]);
  }

  @override
  Future<void> deleteEntryByLocalId(String localId) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM stock_entries WHERE localId = ?1',
        arguments: [localId]);
  }

  @override
  Future<void> clearAll() async {
    await _queryAdapter.queryNoReturn('DELETE FROM stock_entries');
  }

  @override
  Future<void> insertEntry(StockEntryTable entry) async {
    await _stockEntryTableInsertionAdapter.insert(
        entry, OnConflictStrategy.replace);
  }

  @override
  Future<void> insertEntries(List<StockEntryTable> entries) async {
    await _stockEntryTableInsertionAdapter.insertList(
        entries, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateEntry(StockEntryTable entry) async {
    await _stockEntryTableUpdateAdapter.update(
        entry, OnConflictStrategy.replace);
  }
}
