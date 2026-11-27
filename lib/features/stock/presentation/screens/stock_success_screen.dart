import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/wave_background.dart';

class StockSuccessScreen extends StatelessWidget {
  const StockSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WaveBackground(
        showHospitalBuilding: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Green Circle with Checkmark
                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color(0xFF4CAF50),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 64,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 24),

                // Stock Entry Saved Header
                const Text(
                  'Stock Entry Saved!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.blackColor,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Your data has been saved\nsuccessfully.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.greyColor,
                    height: 1.4,
                  ),
                ),

                const Spacer(),

                // OK Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.go(AppRoutes.stockEntries);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.blueColor,
                    ),
                    child: const Text('OK', style: TextStyle(fontSize: 16)),
                  ),
                ),

                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
