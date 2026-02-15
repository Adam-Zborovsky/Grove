import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';

class GardenPreviewScreen extends StatelessWidget {
  const GardenPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE0F2FE), AppColors.backgroundLight],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                'Your garden is ready',
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 32,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "We've planted the seeds for your Body, Mind, and Rest. They'll grow as you do.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Preview Illustration
              Center(
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.5),
                    border: Border.all(color: Colors.white, width: 8),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.park_outlined,
                        size: 120,
                        color: AppColors.groveGreen.withValues(alpha: 0.4),
                      ),
                      Positioned(
                        bottom: 60,
                        left: 60,
                        child: Icon(Icons.spa, color: AppColors.lavenderDusk.withValues(alpha: 0.6), size: 40),
                      ),
                      Positioned(
                        top: 60,
                        right: 60,
                        child: Icon(Icons.wb_sunny, color: AppColors.sunbeamGold.withValues(alpha: 0.6), size: 40),
                      ),
                    ],
                  ),
                ),
              ),
              
              const Spacer(),
              
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => context.goNamed(RouteNames.garden),
                      child: const Text('Enter Your Garden'),
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Dot(isActive: false),
                        _Dot(isActive: false),
                        _Dot(isActive: false),
                        _Dot(isActive: true),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool isActive;
  const _Dot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.groveGreen : AppColors.borderLight,
        border: isActive ? null : Border.all(color: AppColors.borderLight),
      ),
    );
  }
}
