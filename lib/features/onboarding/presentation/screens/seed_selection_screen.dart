import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:grove/features/onboarding/presentation/widgets/seed_card.dart';

class SeedSelectionScreen extends ConsumerWidget {
  const SeedSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSeeds = ref.watch(selectedSeedsProvider);

    final categories = [
      (
        title: 'Body',
        subtitle: 'Fitness, movement, nutrition',
        icon: Icons.park_outlined,
        color: AppColors.categoryBody
      ),
      (
        title: 'Mind',
        subtitle: 'Calm, meditation, breathing',
        icon: Icons.spa_outlined,
        color: AppColors.categoryMind
      ),
      (
        title: 'Learn',
        subtitle: 'Reading, skills, curiosity',
        icon: Icons.auto_stories_outlined,
        color: AppColors.categoryLearn
      ),
      (
        title: 'Connect',
        subtitle: 'Relationships, family, community',
        icon: Icons.favorite_border_outlined,
        color: AppColors.categoryConnect
      ),
      (
        title: 'Create',
        subtitle: 'Art, writing, music, building',
        icon: Icons.palette_outlined,
        color: AppColors.categoryCreate
      ),
      (
        title: 'Rest',
        subtitle: 'Sleep, recovery, downtime',
        icon: Icons.nights_stay_outlined,
        color: AppColors.categoryRest
      ),
    ];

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
                    'What do you want to grow?',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 28,
                      color: AppColors.textPrimaryLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose the areas of life you want to nurture. You can always add more later.',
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
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedSeeds.contains(cat.title);

                  return SeedCard(
                    title: cat.title,
                    subtitle: cat.subtitle,
                    icon: cat.icon,
                    color: cat.color,
                    isSelected: isSelected,
                    onTap: () {
                      final newSet = Set<String>.from(selectedSeeds);
                      if (isSelected) {
                        newSet.remove(cat.title);
                      } else {
                        newSet.add(cat.title);
                      }
                      ref.read(selectedSeedsProvider.notifier).state = newSet;
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: selectedSeeds.isEmpty
                        ? null
                        : () => context.pushNamed(RouteNames.rhythm),
                    child: const Text('Continue'),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(isActive: false),
                      _Dot(isActive: true),
                      _Dot(isActive: false),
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
