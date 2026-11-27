import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/custom_drawer.dart';
import '../../../../core/widgets/tb_logo.dart';
import '../../../auth/presentation/controllers/login_controller.dart';
import '../../../stock/presentation/controllers/stock_controller.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider);
    final userName = currentUser?.name.isNotEmpty == true
        ? currentUser!.name
        : '--XXXX--';
    final userDesignation = currentUser?.designation.isNotEmpty == true
        ? currentUser!.designation
        : '--XXXX--';

    // Dynamic metrics computed from Floor SQLite Database
    final totalStock = ref.watch(totalStockUnitsProvider);
    final stockEntriesCount = ref.watch(stockEntriesCount30DaysProvider);
    final pendingSyncCount = ref.watch(pendingSyncCountProvider);
    final syncStatusText = ref.watch(syncStatusTextProvider);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(currentRoute: AppRoutes.dashboard),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dynamic User Greeting
            Text(
              'Hello, $userName',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.blackColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              userDesignation,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.greyColor,
              ),
            ),
            const SizedBox(height: 20),

            // Dynamic Total Stock Big Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7E6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.inventory_2_rounded,
                      size: 46,
                      color: Color(0xFFE5A638),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Stock',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.greyColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$totalStock',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.blueColor,
                        ),
                      ),
                      const Text(
                        'Units',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.greyColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 2x2 Grid Cards with Real DB Computed Metrics
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.25,
              children: [
                _buildMetricCard(
                  icon: Icons.all_inbox_rounded,
                  iconColor: AppTheme.blueColor,
                  title: 'Stock Entries\n(Last 30 Days)',
                  value: '$stockEntriesCount',
                ),
                _buildMetricCard(
                  icon: Icons.check_circle_rounded,
                  iconColor: pendingSyncCount == 0 ? const Color(0xFF4CAF50) : Colors.amber.shade800,
                  title: 'Pending Sync',
                  value: '$pendingSyncCount',
                  valueColor: pendingSyncCount == 0 ? AppTheme.blackColor : Colors.amber.shade900,
                ),
                _buildMetricCard(
                  icon: Icons.calendar_month_rounded,
                  iconColor: AppTheme.blueColor,
                  title: 'Last Updated',
                  value: 'Today, ${_formattedTime()}',
                  valueColor: AppTheme.blueColor,
                  isSmallText: true,
                ),
                _buildMetricCard(
                  icon: Icons.sync_rounded,
                  iconColor: pendingSyncCount == 0 ? const Color(0xFF4CAF50) : Colors.amber.shade800,
                  title: 'Sync Status',
                  value: syncStatusText,
                  valueColor: pendingSyncCount == 0 ? const Color(0xFF4CAF50) : Colors.amber.shade800,
                  isSmallText: true,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Add Stock Entry Pill Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.push(AppRoutes.addStock);
                },
                icon: const Icon(Icons.add, color: AppTheme.whiteColor),
                label: const Text(
                  'Add Stock Entry',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.blueColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppTheme.blueColor,
        unselectedItemColor: AppTheme.greyColor,
        onTap: (index) {
          if (index == 1) {
            context.go(AppRoutes.stockEntries);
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

  String _formattedTime() {
    final now = DateTime.now();
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    Color? valueColor,
    bool isSmallText = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: AppTheme.greyColor,
              height: 1.2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isSmallText ? 12 : 20,
              fontWeight: FontWeight.bold,
              color: valueColor ?? AppTheme.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}
