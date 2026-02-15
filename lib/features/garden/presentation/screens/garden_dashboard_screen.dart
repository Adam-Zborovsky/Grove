import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/features/activities/presentation/providers/activity_providers.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/garden/presentation/providers/garden_providers.dart';
import 'package:grove/features/garden/presentation/widgets/care_card.dart';
import 'package:grove/shared/widgets/grove_bottom_nav.dart';

class GardenDashboardScreen extends ConsumerStatefulWidget {
  const GardenDashboardScreen({super.key});

  @override
  ConsumerState<GardenDashboardScreen> createState() => _GardenDashboardScreenState();
}

class _GardenDashboardScreenState extends ConsumerState<GardenDashboardScreen> {
  final Set<String> _completedTasks = {};

  void _toggleTask(String title) {
    setState(() {
      if (_completedTasks.contains(title)) {
        _completedTasks.remove(title);
      } else {
        _completedTasks.add(title);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(authStateChangesProvider).value;
    final plantsAsync = ref.watch(userPlantsProvider);
    final activitiesAsync = ref.watch(todayActivitiesProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Background: Gradient sky
          Container(
            height: MediaQuery.of(context).size.height * 0.65,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFE0F2FE), // pale warm blue
                  AppColors.backgroundLight,
                ],
              ),
            ),
          ),
          
          // Garden Area (Illustrations)
          Positioned(
            top: MediaQuery.of(context).padding.top + 60,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: GestureDetector(
              onTap: () => context.pushNamed(
                RouteNames.plantDetail,
                pathParameters: {'category': 'Body'},
              ),
              child: Center(
                child: Opacity(
                  opacity: 0.6,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.park_outlined,
                        size: 160,
                        color: AppColors.groveGreen.withValues(alpha: 0.5),
                      ),
                      Text(
                        plantsAsync.when(
                          data: (plants) => plants.isEmpty ? 'Start your garden!' : 'Your garden is growing',
                          loading: () => 'Loading garden...',
                          error: (_, __) => 'Error loading garden',
                        ),
                        style: GoogleFonts.plusJakartaSans(
                          color: AppColors.textSecondaryLight.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Floating Header
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning, ${profile?.displayName ?? 'Gardener'}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimaryLight,
                      ),
                    ),
                    Text(
                      'Your garden is thriving',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.notifications_outlined, color: AppColors.textSecondaryLight),
                    const SizedBox(width: 16),
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.surfaceLight,
                      backgroundImage: profile?.avatarUrl != null ? NetworkImage(profile!.avatarUrl!) : null,
                      child: profile?.avatarUrl == null ? const Icon(Icons.person, color: AppColors.textTertiaryLight) : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Scrollable Panel
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.45,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textPrimaryLight.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  children: [
                    // Drag handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.borderLight,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Today's Care Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Today's Care",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimaryLight,
                            ),
                          ),
                          Text(
                            'See all',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.groveGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Care Cards Row
                    SizedBox(
                      height: 160,
                      child: activitiesAsync.when(
                        data: (activities) {
                          if (activities.isEmpty) {
                            return Center(
                              child: Text(
                                'No care tasks today',
                                style: GoogleFonts.plusJakartaSans(color: AppColors.textTertiaryLight),
                              ),
                            );
                          }
                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: activities.length,
                            itemBuilder: (context, index) {
                              final act = activities[index];
                              final categoryColors = {
                                'body': AppColors.categoryBody,
                                'mind': AppColors.categoryMind,
                                'learn': AppColors.categoryLearn,
                                'connect': AppColors.categoryConnect,
                                'create': AppColors.categoryCreate,
                                'rest': AppColors.categoryRest,
                              };
                              final categoryIcons = {
                                'body': Icons.directions_walk,
                                'mind': Icons.self_improvement,
                                'learn': Icons.auto_stories,
                                'connect': Icons.phone_android,
                                'create': Icons.palette,
                                'rest': Icons.nights_stay,
                              };

                              return CareCard(
                                title: act.name,
                                duration: act.defaultDuration != null ? '${act.defaultDuration! ~/ 60} min' : 'Daily',
                                category: act.category[0].toUpperCase() + act.category.substring(1),
                                categoryColor: categoryColors[act.category.toLowerCase()] ?? AppColors.groveGreen,
                                icon: categoryIcons[act.category.toLowerCase()] ?? Icons.eco,
                                isCompleted: _completedTasks.contains(act.id),
                                onToggle: () => _toggleTask(act.id),
                              );
                            },
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (_, __) => const Center(child: Text('Error loading tasks')),
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Garden Health Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Garden Health',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 16),
                          plantsAsync.when(
                            data: (plants) {
                              final categories = ['Body', 'Mind', 'Learn', 'Connect', 'Rest'];
                              final categoryColors = {
                                'Body': AppColors.categoryBody,
                                'Mind': AppColors.categoryMind,
                                'Learn': AppColors.categoryLearn,
                                'Connect': AppColors.categoryConnect,
                                'Rest': AppColors.categoryRest,
                              };

                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: categories.map((cat) {
                                  final plant = plants.where((p) => p.category.toLowerCase() == cat.toLowerCase()).firstOrNull;
                                  return _StatusIndicator(
                                    label: cat,
                                    color: categoryColors[cat]!,
                                    needsCare: plant != null && plant.healthScore < 60,
                                    onTap: () => context.pushNamed(
                                      RouteNames.plantDetail,
                                      pathParameters: {'category': cat},
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                            loading: () => const Center(child: CircularProgressIndicator()),
                            error: (_, __) => const Text('Error loading plants'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: GroveBottomNav(
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) return;
          switch (index) {
            case 1:
              context.pushNamed(RouteNames.checkin);
            case 2:
              context.goNamed(RouteNames.routines);
            case 3:
              context.goNamed(RouteNames.insights);
            case 4:
              context.goNamed(RouteNames.profile);
          }
        },
      ),
    );
  }
}

class _StatusIndicator extends StatelessWidget {
  final String label;
  final Color color;
  final bool needsCare;
  final VoidCallback onTap;

  const _StatusIndicator({
    required this.label,
    required this.color,
    this.needsCare = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: needsCare ? AppColors.sunbeamGold : color,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Icon(Icons.eco, color: color, size: 24),
                ),
              ),
              if (needsCare)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.sunbeamGold,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              color: AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
