import 'package:floor/floor.dart';

@Entity(tableName: 'stock_entries')
class StockEntryTable {
  @primaryKey
  final String localId; // e.g. "device-row-1" or timestamp UUID

  final int? remoteId;
  final int userId;
  final int districtId;
  final String reportDate;
  final String facilityName;
  final String attDrugName;
  final int openingBalance;
  final int qtyReceivedNtp;
  final int qtyReceivedDomestic;
  final int utilityDispensed;
  final int returnToCoordinator;
  final int expiredDiscarded;
  final int closingBalance;
  final String shortWithin3Months; // "Yes" or "No"
  final String shortageReviewQuarterly; // "Yes" or "No"
  final int shortageDays;
  final bool isSynced;
  final String? createdAt;
  final String? updatedAt;

  const StockEntryTable({
    required this.localId,
    this.remoteId,
    required this.userId,
    required this.districtId,
    required this.reportDate,
    required this.facilityName,
    required this.attDrugName,
    required this.openingBalance,
    required this.qtyReceivedNtp,
    required this.qtyReceivedDomestic,
    required this.utilityDispensed,
    required this.returnToCoordinator,
    required this.expiredDiscarded,
    required this.closingBalance,
    required this.shortWithin3Months,
    required this.shortageReviewQuarterly,
    required this.shortageDays,
    required this.isSynced,
    this.createdAt,
    this.updatedAt,
  });
}
