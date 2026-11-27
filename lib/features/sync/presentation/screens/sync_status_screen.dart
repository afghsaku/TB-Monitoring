import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/wave_background.dart';
import '../../../stock/presentation/controllers/stock_controller.dart';

class SyncStatusScreen extends ConsumerStatefulWidget {
  const SyncStatusScreen({super.key});

  @override
  ConsumerState<SyncStatusScreen> createState() => _SyncStatusScreenState();
}

class _SyncStatusScreenState extends ConsumerState<SyncStatusScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _handleSyncAll() async {
    setState(() {
      _isSyncing = true;
    });
    _rotationController.repeat();

    try {
      await ref.read(stockControllerProvider.notifier).syncPending();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.syncSuccessMessage),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppStrings.syncFailedMessage}: ${e.toString().replaceAll("Exception: ", "")}'),
            backgroundColor: AppTheme.redColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        _rotationController.stop();
        _rotationController.reset();
        setState(() {
          _isSyncing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingEntries = ref.watch(unsyncedStockEntriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.syncStatus),
        centerTitle: true,
      ),
      body: WaveBackground(
        showHospitalBuilding: true,
        child: SafeArea(
          child: pendingEntries.isEmpty
              ? _buildEmptyPendingState()
              : _buildPendingEntriesList(pendingEntries),
        ),
      ),
    );
  }

  /// Empty state displayed when there are NO pending/unsynced entries
  Widget _buildEmptyPendingState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                size: 72,
                color: Color(0xFF4CAF50),
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              AppStrings.noPendingEntriesTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.blackColor,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              AppStrings.noPendingEntriesSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.greyColor,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// List of pending unsynced entries with a "Sync All" action button
  Widget _buildPendingEntriesList(dynamic pendingEntries) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${AppStrings.pendingSyncEntries} (${pendingEntries.length})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.blackColor,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade700),
                ),
                child: Text(
                  '${pendingEntries.length} Pending',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Scrollable List of Pending Rows
          Expanded(
            child: ListView.builder(
              itemCount: pendingEntries.length,
              itemBuilder: (context, index) {
                final item = pendingEntries[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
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
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.sync_problem_rounded,
                        size: 28,
                        color: Colors.amber.shade800,
                      ),
                    ),
                    title: Text(
                      '${item.facilityName} - ${item.attDrugName}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.blackColor,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        'Report Date: ${item.reportDate}\nClosing Balance: ${item.closingBalance} Units | ID: ${item.localId}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.greyColor,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Sync All Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isSyncing ? null : _handleSyncAll,
              icon: RotationTransition(
                turns: _rotationController,
                child: const Icon(Icons.sync_rounded, color: AppTheme.whiteColor),
              ),
              label: Text(
                _isSyncing ? AppStrings.syncingInProgress : AppStrings.syncAllPending,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.blueColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
