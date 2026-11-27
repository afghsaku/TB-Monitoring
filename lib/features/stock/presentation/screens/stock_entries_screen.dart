import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/custom_drawer.dart';
import '../../../../core/widgets/tb_logo.dart';
import '../controllers/stock_controller.dart';
import 'filter_bottom_sheet.dart';

class StockEntriesScreen extends ConsumerStatefulWidget {
  const StockEntriesScreen({super.key});

  @override
  ConsumerState<StockEntriesScreen> createState() => _StockEntriesScreenState();
}

class _StockEntriesScreenState extends ConsumerState<StockEntriesScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(filteredStockEntriesProvider);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(currentRoute: 'stock_entries'),
      appBar: AppBar(
        backgroundColor: AppTheme.blueColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppTheme.whiteColor),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: const TbHdlLogo(iconSize: 28, showSubtitle: false),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppTheme.whiteColor),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Stock Entries',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.blackColor,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.sync, color: AppTheme.blueColor),
                  tooltip: 'Sync Pending Entries',
                  onPressed: () async {
                    await ref.read(stockControllerProvider.notifier).syncPending();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Sync completed!')),
                      );
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Search Bar with Filter Icon Button
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) {
                        ref.read(searchQueryProvider.notifier).state = val;
                      },
                      decoration: const InputDecoration(
                        hintText: 'Search by Facility or Drug...',
                        prefixIcon: Icon(Icons.search, color: AppTheme.greyColor),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.filter_alt_outlined, color: AppTheme.blueColor, size: 28),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const FilterBottomSheet(),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // List of Stock Entries
            Expanded(
              child: entries.isEmpty
                  ? const Center(
                      child: Text(
                        'No stock entries found in local database.',
                        style: TextStyle(color: AppTheme.greyColor),
                      ),
                    )
                  : ListView.builder(
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final item = entries[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            leading: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF7E6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.inventory_2_rounded,
                                size: 28,
                                color: Color(0xFFE5A638),
                              ),
                            ),
                            title: Text(
                              '${item.facilityName} - ${item.attDrugName}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppTheme.blackColor,
                              ),
                            ),
                            subtitle: Text(
                              'Closing Balance: ${item.closingBalance} Units\nDate: ${item.reportDate}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.greyColor,
                              ),
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Icon(
                                  item.isSynced
                                      ? Icons.check_circle
                                      : Icons.sync_problem_rounded,
                                  size: 20,
                                  color: item.isSynced ? Colors.green : Colors.amber.shade800,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.isSynced ? 'Synced' : 'Pending',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: item.isSynced ? Colors.green : Colors.amber.shade800,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              context.push(AppRoutes.stockDetail, extra: item);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: AppTheme.blueColor,
        unselectedItemColor: AppTheme.greyColor,
        onTap: (index) {
          if (index == 0) {
            context.go(AppRoutes.dashboard);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            activeIcon: Icon(Icons.history),
            label: 'History',
          ),
        ],
      ),
    );
  }
}
