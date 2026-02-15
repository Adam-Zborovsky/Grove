import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/features/routines/presentation/providers/routine_providers.dart';
import 'package:grove/shared/widgets/grove_bottom_nav.dart';

class RoutinesScreen extends ConsumerStatefulWidget {
  const RoutinesScreen({super.key});

  @override
  ConsumerState<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends ConsumerState<RoutinesScreen> {
  @override
  Widget build(BuildContext context) {
    final routinesAsync = ref.watch(userRoutinesProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: routinesAsync.when(
          data: (routines) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Routines',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimaryLight,
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: AppColors.groveGreen),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionHeader(title: 'Active Routines'),
                const SizedBox(height: 12),
                if (routines.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'No routines found. Create one to get started!',
                        style: GoogleFonts.plusJakartaSans(color: AppColors.textTertiaryLight),
                      ),
                    ),
                  )
                else
                  ...routines.map((routine) => _RoutineCard(
                        id: routine.id,
                        title: routine.name,
                        steps: '${routine.steps.length} steps · ~${routine.estimatedMinutes} min',
                        accentColor: AppColors.sunbeamGold,
                        categories: routine.steps.map((s) => s.category).toSet().toList(),
                        progress: 0,
                        totalSteps: routine.steps.length,
                      )),
                const SizedBox(height: 32),
                _SectionHeader(title: 'Suggested For You'),
                const SizedBox(height: 16),
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      _SuggestedCard(
                        title: 'Deep Work Sprint',
                        category: 'Learn',
                        duration: '45 min',
                      ),
                      _SuggestedCard(
                        title: 'Gratitude Walk',
                        category: 'Body',
                        duration: '15 min',
                      ),
                      _SuggestedCard(
                        title: 'Creative Hour',
                        category: 'Create',
                        duration: '60 min',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
      bottomNavigationBar: GroveBottomNav(
        currentIndex: 2,
        onTap: (index) {
          if (index == 2) return;
          switch (index) {
            case 0:
              context.goNamed(RouteNames.garden);
              break;
            case 1:
              context.pushNamed(RouteNames.checkin);
              break;
            case 3:
              context.goNamed(RouteNames.insights);
              break;
            case 4:
              context.goNamed(RouteNames.profile);
              break;
          }
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimaryLight,
      ),
    );
  }
}

class _RoutineCard extends StatelessWidget {
  final String id;
  final String title;
  final String steps;
  final Color accentColor;
  final List<String> categories;
  final int progress;
  final int totalSteps;
  final bool isScheduled;
  final String? scheduledTime;

  const _RoutineCard({
    required this.id,
    required this.title,
    required this.steps,
    required this.accentColor,
    required this.categories,
    required this.progress,
    required this.totalSteps,
    this.isScheduled = false,
    this.scheduledTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 60,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  steps,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: List.generate(totalSteps, (index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index < progress ? AppColors.groveGreen : AppColors.borderLight,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
                Row(
                  children: categories.map((cat) {
                    return Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        cat,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          Column(
            children: [
              if (isScheduled)
                Text(
                  scheduledTime!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    color: AppColors.textTertiaryLight,
                  ),
                ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => context.pushNamed(
                  RouteNames.routines + '-runner',
                  pathParameters: {'routineId': id},
                ),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: AppColors.groveGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuggestedCard extends StatelessWidget {
  final String title;
  final String category;
  final String duration;

  const _SuggestedCard({
    required this.title,
    required this.category,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                duration,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: AppColors.textSecondaryLight,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  category,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 16, color: AppColors.groveGreen),
            ),
          ),
        ],
      ),
    );
  }
}
