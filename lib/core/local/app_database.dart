import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'stock_dao.dart';
import 'stock_entry_table.dart';

part 'app_database.g.dart';

@Database(version: 1, entities: [StockEntryTable])
abstract class AppDatabase extends FloorDatabase {
  StockDao get stockDao;
}
