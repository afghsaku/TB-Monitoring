import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TbHdlLogo extends StatelessWidget {
  final double iconSize;
  final bool showSubtitle;

  const TbHdlLogo({
    super.key,
    this.iconSize = 48.0,
    this.showSubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Custom Lung Icon (Red)
            Icon(
              Icons.health_and_safety_rounded,
              size: iconSize,
              color: AppTheme.redColor,
            ),
            const SizedBox(width: 8),
            // Logo Text (Blue)
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'TB ',
                    style: TextStyle(
                      fontSize: iconSize * 0.6,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.redColor,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  TextSpan(
                    text: 'Monitoring',
                    style: TextStyle(
                      fontSize: iconSize * 0.65,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.blueColor,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 6),
          const Text(
            'District Coordinator',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.blackColor,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Stock Management',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppTheme.greyColor,
            ),
          ),
        ],
      ],
    );
  }
}
