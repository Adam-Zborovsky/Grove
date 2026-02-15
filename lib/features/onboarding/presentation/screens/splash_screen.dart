import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      context.goNamed(RouteNames.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Subtle radial gradient background
          Center(
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.honeyGlow.withValues(alpha: 0.05),
                    AppColors.backgroundLight,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Minimal CSS-based logo cluster
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _TreeShape(
                      height: 40,
                      width: 12,
                      color: AppColors.leafLight,
                    ),
                    SizedBox(width: 8),
                    _TreeShape(
                      height: 60,
                      width: 16,
                      color: AppColors.groveGreen,
                    ),
                    SizedBox(width: 8),
                    _TreeShape(
                      height: 45,
                      width: 14,
                      color: AppColors.canopyDark,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Grove',
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 36,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                Text(
                  'your living wellness garden',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: AppColors.textSecondaryLight,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TreeShape extends StatelessWidget {
  final double height;
  final double width;
  final Color color;

  const _TreeShape({
    required this.height,
    required this.width,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(width),
          topRight: Radius.circular(width),
          bottomLeft: const Radius.circular(2),
          bottomRight: const Radius.circular(2),
        ),
      ),
    );
  }
}
