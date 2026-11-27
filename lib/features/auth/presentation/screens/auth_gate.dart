import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/tb_logo.dart';
import '../../../../core/widgets/wave_background.dart';
import '../../../dashboard/presentation/screens/dashboard_screen.dart';
import '../controllers/login_controller.dart';
import 'login_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authCheck = ref.watch(initialAuthCheckProvider);

    return authCheck.when(
      data: (user) {
        if (user != null) {
          return const DashboardScreen();
        }
        return const LoginScreen();
      },
      loading: () => Scaffold(
        body: WaveBackground(
          showHospitalBuilding: true,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),

                    // Splash Branding Logo
                    const TbHdlLogo(iconSize: 64),

                    const Spacer(),

                    // Loading Indicator & Subtitle
                    const CircularProgressIndicator(
                      color: AppTheme.blueColor,
                      strokeWidth: 3,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Checking authentication...',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.greyColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      error: (err, stack) => const LoginScreen(),
    );
  }
}
