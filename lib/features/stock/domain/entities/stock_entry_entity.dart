class StockEntryEntity {
  final String localId;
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

  const StockEntryEntity({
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

  StockEntryEntity copyWith({
    String? localId,
    int? remoteId,
    int? userId,
    int? districtId,
    String? reportDate,
    String? facilityName,
    String? attDrugName,
    int? openingBalance,
    int? qtyReceivedNtp,
    int? qtyReceivedDomestic,
    int? utilityDispensed,
    int? returnToCoordinator,
    int? expiredDiscarded,
    int? closingBalance,
    String? shortWithin3Months,
    String? shortageReviewQuarterly,
    int? shortageDays,
    bool? isSynced,
    String? createdAt,
    String? updatedAt,
  }) {
    return StockEntryEntity(
      localId: localId ?? this.localId,
      remoteId: remoteId ?? this.remoteId,
      userId: userId ?? this.userId,
      districtId: districtId ?? this.districtId,
      reportDate: reportDate ?? this.reportDate,
      facilityName: facilityName ?? this.facilityName,
      attDrugName: attDrugName ?? this.attDrugName,
      openingBalance: openingBalance ?? this.openingBalance,
      qtyReceivedNtp: qtyReceivedNtp ?? this.qtyReceivedNtp,
      qtyReceivedDomestic: qtyReceivedDomestic ?? this.qtyReceivedDomestic,
      utilityDispensed: utilityDispensed ?? this.utilityDispensed,
      returnToCoordinator: returnToCoordinator ?? this.returnToCoordinator,
      expiredDiscarded: expiredDiscarded ?? this.expiredDiscarded,
      closingBalance: closingBalance ?? this.closingBalance,
      shortWithin3Months: shortWithin3Months ?? this.shortWithin3Months,
      shortageReviewQuarterly: shortageReviewQuarterly ?? this.shortageReviewQuarterly,
      shortageDays: shortageDays ?? this.shortageDays,
      isSynced: isSynced ?? this.isSynced,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
