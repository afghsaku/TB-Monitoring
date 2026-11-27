import '../../domain/entities/stock_entry_entity.dart';
import '../../../../core/local/stock_entry_table.dart';

class SyncStockRequestDto {
  final List<StockEntryRequestItemDto> entries;

  const SyncStockRequestDto({required this.entries});

  Map<String, dynamic> toJson() {
    return {
      'entries': entries.map((e) => e.toJson()).toList(),
    };
  }
}

class StockEntryRequestItemDto {
  final int userId;
  final int districtId;
  final String localId;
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

  const StockEntryRequestItemDto({
    required this.userId,
    required this.districtId,
    required this.localId,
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
  });

  factory StockEntryRequestItemDto.fromEntity(StockEntryEntity entity) {
    return StockEntryRequestItemDto(
      userId: entity.userId,
      districtId: entity.districtId,
      localId: entity.localId,
      reportDate: entity.reportDate,
      facilityName: entity.facilityName,
      attDrugName: entity.attDrugName,
      openingBalance: entity.openingBalance,
      qtyReceivedNtp: entity.qtyReceivedNtp,
      qtyReceivedDomestic: entity.qtyReceivedDomestic,
      utilityDispensed: entity.utilityDispensed,
      returnToCoordinator: entity.returnToCoordinator,
      expiredDiscarded: entity.expiredDiscarded,
      closingBalance: entity.closingBalance,
      shortWithin3Months: _formatYesNo(entity.shortWithin3Months),
      shortageReviewQuarterly: _formatYesNo(entity.shortageReviewQuarterly),
      shortageDays: entity.shortageDays,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'district_id': districtId,
      'local_id': localId,
      'report_date': reportDate,
      'facility_name': facilityName,
      'att_drug_name': attDrugName,
      'opening_balance': openingBalance,
      'qty_received_ntp': qtyReceivedNtp,
      'qty_received_domestic': qtyReceivedDomestic,
      'utility_dispensed': utilityDispensed,
      'return_to_coordinator': returnToCoordinator,
      'expired_discarded': expiredDiscarded,
      'closing_balance': closingBalance,
      'short_within_3_months': shortWithin3Months,
      'shortage_review_quarterly': shortageReviewQuarterly,
      'shortage_days': shortageDays,
    };
  }

  static String _formatYesNo(String val) {
    final lower = val.toLowerCase().trim();
    if (lower == 'yes' || lower == 'true' || lower == '1') return 'Yes';
    return 'No';
  }
}

class SyncStockResponseDto {
  final int statusCode;
  final int status;
  final String message;
  final List<StockEntryResponseItemDto> data;

  const SyncStockResponseDto({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory SyncStockResponseDto.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    List<StockEntryResponseItemDto> items = [];
    if (rawData is List) {
      items = rawData
          .whereType<Map<String, dynamic>>()
          .map((item) => StockEntryResponseItemDto.fromJson(item))
          .toList();
    }

    return SyncStockResponseDto(
      statusCode: _parseInt(json['status_code'], fallback: 200),
      status: _parseInt(json['status'], fallback: 1),
      message: json['message']?.toString() ?? '',
      data: items,
    );
  }
}

class StockEntryResponseItemDto {
  final int id;
  final int userId;
  final String localId;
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
  final bool shortWithin3Months;
  final bool shortageReviewQuarterly;
  final int shortageDays;
  final String? updatedAt;
  final String? createdAt;

  const StockEntryResponseItemDto({
    required this.id,
    required this.userId,
    required this.localId,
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
    this.updatedAt,
    this.createdAt,
  });

  factory StockEntryResponseItemDto.fromJson(Map<String, dynamic> json) {
    return StockEntryResponseItemDto(
      id: _parseInt(json['id']),
      userId: _parseInt(json['user_id']),
      localId: json['local_id']?.toString() ?? '',
      districtId: _parseInt(json['district_id']),
      reportDate: json['report_date']?.toString() ?? '',
      facilityName: json['facility_name']?.toString() ?? '',
      attDrugName: json['att_drug_name']?.toString() ?? '',
      openingBalance: _parseInt(json['opening_balance']),
      qtyReceivedNtp: _parseInt(json['qty_received_ntp']),
      qtyReceivedDomestic: _parseInt(json['qty_received_domestic']),
      utilityDispensed: _parseInt(json['utility_dispensed']),
      returnToCoordinator: _parseInt(json['return_to_coordinator']),
      expiredDiscarded: _parseInt(json['expired_discarded']),
      closingBalance: _parseInt(json['closing_balance']),
      shortWithin3Months: _parseBool(json['short_within_3_months']),
      shortageReviewQuarterly: _parseBool(json['shortage_review_quarterly']),
      shortageDays: _parseInt(json['shortage_days']),
      updatedAt: json['updated_at']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }

  /// Convert Response Item to Domain Entity
  StockEntryEntity toEntity() {
    return StockEntryEntity(
      localId: localId,
      remoteId: id,
      userId: userId,
      districtId: districtId,
      reportDate: reportDate,
      facilityName: facilityName,
      attDrugName: attDrugName,
      openingBalance: openingBalance,
      qtyReceivedNtp: qtyReceivedNtp,
      qtyReceivedDomestic: qtyReceivedDomestic,
      utilityDispensed: utilityDispensed,
      returnToCoordinator: returnToCoordinator,
      expiredDiscarded: expiredDiscarded,
      closingBalance: closingBalance,
      shortWithin3Months: shortWithin3Months ? 'Yes' : 'No',
      shortageReviewQuarterly: shortageReviewQuarterly ? 'Yes' : 'No',
      shortageDays: shortageDays,
      isSynced: true,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

/// Helper methods for robust type parsing
int _parseInt(dynamic val, {int fallback = 0}) {
  if (val is int) return val;
  if (val is double) return val.toInt();
  if (val is String) return int.tryParse(val) ?? fallback;
  return fallback;
}

bool _parseBool(dynamic val) {
  if (val is bool) return val;
  if (val is int) return val == 1;
  if (val is String) {
    final lower = val.toLowerCase().trim();
    return lower == 'yes' || lower == 'true' || lower == '1';
  }
  return false;
}

/// Extensions to convert between Table, Entity, and DTO
extension StockEntryTableX on StockEntryTable {
  StockEntryEntity toEntity() {
    return StockEntryEntity(
      localId: localId,
      remoteId: remoteId,
      userId: userId,
      districtId: districtId,
      reportDate: reportDate,
      facilityName: facilityName,
      attDrugName: attDrugName,
      openingBalance: openingBalance,
      qtyReceivedNtp: qtyReceivedNtp,
      qtyReceivedDomestic: qtyReceivedDomestic,
      utilityDispensed: utilityDispensed,
      returnToCoordinator: returnToCoordinator,
      expiredDiscarded: expiredDiscarded,
      closingBalance: closingBalance,
      shortWithin3Months: shortWithin3Months,
      shortageReviewQuarterly: shortageReviewQuarterly,
      shortageDays: shortageDays,
      isSynced: isSynced,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension StockEntryEntityX on StockEntryEntity {
  StockEntryTable toTable() {
    return StockEntryTable(
      localId: localId,
      remoteId: remoteId,
      userId: userId,
      districtId: districtId,
      reportDate: reportDate,
      facilityName: facilityName,
      attDrugName: attDrugName,
      openingBalance: openingBalance,
      qtyReceivedNtp: qtyReceivedNtp,
      qtyReceivedDomestic: qtyReceivedDomestic,
      utilityDispensed: utilityDispensed,
      returnToCoordinator: returnToCoordinator,
      expiredDiscarded: expiredDiscarded,
      closingBalance: closingBalance,
      shortWithin3Months: shortWithin3Months,
      shortageReviewQuarterly: shortageReviewQuarterly,
      shortageDays: shortageDays,
      isSynced: isSynced,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
