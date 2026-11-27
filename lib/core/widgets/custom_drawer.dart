import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../routes/app_router.dart';
import '../theme/app_theme.dart';
import '../../features/auth/presentation/controllers/login_controller.dart';
import 'tb_logo.dart';

class CustomDrawer extends ConsumerWidget {
  final String currentRoute;

  const CustomDrawer({
    super.key,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    final userName = currentUser?.name.isNotEmpty == true
        ? currentUser!.name
        : 'Uzair Qureshi';
    final userDesignation = currentUser?.designation.isNotEmpty == true
        ? currentUser!.designation
        : 'District Coordinator';

    return Drawer(
      child: Column(
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TbHdlLogo(iconSize: 36, showSubtitle: false),
                const SizedBox(height: 20),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppTheme.blueColor.withValues(alpha: 0.1),
                      child: const Icon(
                        Icons.person,
                        size: 32,
                        color: AppTheme.blueColor,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.blackColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            userDesignation,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.greyColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Menu list items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              children: [
                _buildDrawerTile(
                  context,
                  icon: Icons.home_rounded,
                  title: 'Dashboard',
                  isSelected: currentRoute == 'dashboard',
                  onTap: () {
                    Navigator.pop(context);
                    if (currentRoute != 'dashboard') {
                      context.go(AppRoutes.dashboard);
                    }
                  },
                ),
                _buildDrawerTile(
                  context,
                  icon: Icons.inventory_2_outlined,
                  title: 'Stock Entries',
                  isSelected: currentRoute == 'stock_entries',
                  onTap: () {
                    Navigator.pop(context);
                    if (currentRoute != 'stock_entries') {
                      context.go(AppRoutes.stockEntries);
                    }
                  },
                ),
                _buildDrawerTile(
                  context,
                  icon: Icons.sync_rounded,
                  title: 'Sync Data',
                  isSelected: currentRoute == 'sync_data',
                  onTap: () {
                    Navigator.pop(context);
                    context.push(AppRoutes.syncStatus);
                  },
                ),
                _buildDrawerTile(
                  context,
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  isSelected: currentRoute == 'settings',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Settings Screen')),
                    );
                  },
                ),
                _buildDrawerTile(
                  context,
                  icon: Icons.info_outline,
                  title: 'About',
                  isSelected: currentRoute == 'about',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('TB HDL v1.0.0')),
                    );
                  },
                ),
              ],
            ),
          ),

          // Logout button at bottom
          const Divider(height: 1),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            leading: const Icon(Icons.logout_rounded, color: AppTheme.redColor),
            title: const Text(
              'Logout',
              style: TextStyle(
                color: AppTheme.redColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () async {
              await ref.read(loginControllerProvider.notifier).logout();
              if (context.mounted) {
                Navigator.pop(context);
                context.go(AppRoutes.login);
              }
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildDrawerTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? AppTheme.blueColor.withValues(alpha: 0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? AppTheme.blueColor : AppTheme.greyColor,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? AppTheme.blueColor : AppTheme.blackColor,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
