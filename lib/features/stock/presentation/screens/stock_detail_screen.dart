import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/stock_entry_entity.dart';
import '../controllers/stock_controller.dart';

class StockDetailScreen extends ConsumerWidget {
  final StockEntryEntity entry;

  const StockDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Entry Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Facility & Drug Header Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7E6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.inventory_2_rounded,
                      size: 36,
                      color: Color(0xFFE5A638),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.facilityName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.blackColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Drug: ${entry.attDrugName} | Local ID: ${entry.localId}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.greyColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Detailed Properties Container
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    icon: Icons.calendar_month_outlined,
                    label: 'Report Date',
                    value: entry.reportDate,
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.unarchive_outlined,
                    label: 'Opening Balance',
                    value: '${entry.openingBalance}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.add_circle_outline,
                    label: 'Qty Received (NTP)',
                    value: '${entry.qtyReceivedNtp}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.add_circle_outline,
                    label: 'Qty Received (Domestic)',
                    value: '${entry.qtyReceivedDomestic}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.remove_circle_outline,
                    label: 'Utility Dispensed',
                    value: '${entry.utilityDispensed}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.keyboard_return,
                    label: 'Return to Coordinator',
                    value: '${entry.returnToCoordinator}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.delete_sweep_outlined,
                    label: 'Expired / Discarded',
                    value: '${entry.expiredDiscarded}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Closing Balance',
                    value: '${entry.closingBalance}',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.warning_amber_rounded,
                    label: 'Short Within 3 Months',
                    value: entry.shortWithin3Months,
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.rate_review_outlined,
                    label: 'Shortage Review Quarterly',
                    value: entry.shortageReviewQuarterly,
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.event_busy_outlined,
                    label: 'Shortage Days',
                    value: '${entry.shortageDays} Days',
                  ),
                  const Divider(height: 1),
                  _buildDetailRow(
                    icon: Icons.cloud_done_outlined,
                    label: 'Sync Status',
                    value: entry.isSynced ? 'Synced (ID: ${entry.remoteId ?? "-"})' : 'Pending Local Sync',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Delete Entry'),
                          content: const Text('Are you sure you want to delete this stock entry?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context, true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.redColor,
                              ),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        await ref
                            .read(stockControllerProvider.notifier)
                            .deleteEntry(entry.localId);
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                    icon: const Icon(Icons.delete_outline, color: AppTheme.redColor),
                    label: const Text('Delete'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.redColor,
                      side: const BorderSide(color: AppTheme.redColor),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.greyColor),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.greyColor,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppTheme.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}
