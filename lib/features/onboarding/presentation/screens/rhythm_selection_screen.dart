import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/features/onboarding/presentation/providers/onboarding_provider.dart';

class RhythmSelectionScreen extends ConsumerWidget {
  const RhythmSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRhythm = ref.watch(selectedRhythmProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    'When does your day bloom?',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 28,
                      color: AppColors.textPrimaryLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "We'll tailor your routines and reminders to match your natural rhythm.",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: AppColors.textSecondaryLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _RhythmCard(
                    title: 'Early Bird',
                    description: "I'm up before 7am and at my best in the morning",
                    timeRange: '5:00 – 6:30 AM',
                    icon: Icons.wb_twilight_outlined,
                    isSelected: selectedRhythm == RhythmType.earlyBird,
                    onTap: () => ref.read(selectedRhythmProvider.notifier).state =
                        RhythmType.earlyBird,
                  ),
                  const SizedBox(height: 12),
                  _RhythmCard(
                    title: 'Steady Riser',
                    description: 'I wake between 7-9am and hit my stride mid-morning',
                    timeRange: '7:00 – 9:00 AM',
                    icon: Icons.wb_sunny_outlined,
                    isSelected: selectedRhythm == RhythmType.steadyRiser,
                    onTap: () => ref.read(selectedRhythmProvider.notifier).state =
                        RhythmType.steadyRiser,
                  ),
                  const SizedBox(height: 12),
                  _RhythmCard(
                    title: 'Night Owl',
                    description: 'Mornings are rough. I come alive later in the day.',
                    timeRange: '9:00 – 11:00 AM',
                    icon: Icons.dark_mode_outlined,
                    isSelected: selectedRhythm == RhythmType.nightOwl,
                    onTap: () => ref.read(selectedRhythmProvider.notifier).state =
                        RhythmType.nightOwl,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => context.pushNamed(RouteNames.gardenPreview),
                    child: const Text('Continue'),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(isActive: false),
                      _Dot(isActive: false),
                      _Dot(isActive: true),
                      _Dot(isActive: false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RhythmCard extends StatelessWidget {
  final String title;
  final String description;
  final String timeRange;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RhythmCard({
    required this.title,
    required this.description,
    required this.timeRange,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.groveGreen.withValues(alpha: 0.05) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.groveGreen : AppColors.borderLight,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.sunbeamGold),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      timeRange,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
