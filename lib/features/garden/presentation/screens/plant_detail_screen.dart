import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';

class PlantDetailScreen extends StatelessWidget {
  final String category;
  final Color categoryColor;

  const PlantDetailScreen({
    super.key,
    this.category = 'Body',
    this.categoryColor = AppColors.categoryBody,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimaryLight),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          category,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimaryLight,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.textPrimaryLight),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Health Ring
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.borderLight,
                        width: 4,
                      ),
                    ),
                    child: CircularProgressIndicator(
                      value: 0.78,
                      strokeWidth: 4,
                      color: categoryColor,
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                  // Illustrated Plant Placeholder
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.park,
                        size: 140,
                        color: categoryColor,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Thriving',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: categoryColor,
                        ),
                      ),
                      Text(
                        'Level 12 Oak',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Growth Timeline
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((day) {
                  final isToday = day == 'Sun';
                  return Column(
                    children: [
                      Container(
                        width: 4,
                        height: 32 + (['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].indexOf(day) * 4),
                        decoration: BoxDecoration(
                          color: isToday ? categoryColor : AppColors.borderLight,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        day,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          color: isToday ? AppColors.textPrimaryLight : AppColors.textTertiaryLight,
                          fontWeight: isToday ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
            
            // Content Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(title: "This Week's Growth"),
                  const SizedBox(height: 16),
                  Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Icon(Icons.show_chart, color: categoryColor.withValues(alpha: 0.3), size: 60),
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  _SectionHeader(title: 'Recent Activities'),
                  const SizedBox(height: 12),
                  _ActivityRow(
                    title: 'Morning Run — 3.2 miles',
                    time: 'Today, 7:30 AM',
                    points: '+12',
                    color: categoryColor,
                    icon: Icons.directions_run,
                  ),
                  _ActivityRow(
                    title: 'Healthy Lunch Logged',
                    time: 'Yesterday, 12:45 PM',
                    points: '+8',
                    color: categoryColor,
                    icon: Icons.restaurant,
                  ),
                  _ActivityRow(
                    title: 'Evening Stretch',
                    time: 'Feb 13, 9:00 PM',
                    points: '+10',
                    color: categoryColor,
                    icon: Icons.accessibility_new,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  _SectionHeader(title: 'Milestones'),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _MilestoneBadge(icon: Icons.workspace_premium, color: categoryColor),
                        _MilestoneBadge(icon: Icons.military_tech, color: categoryColor),
                        _MilestoneBadge(icon: Icons.emoji_events, color: categoryColor),
                        _MilestoneBadge(icon: Icons.stars, color: AppColors.borderLight, isLocked: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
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

class _ActivityRow extends StatelessWidget {
  final String title;
  final String time;
  final String points;
  final Color color;
  final IconData icon;

  const _ActivityRow({
    required this.title,
    required this.time,
    required this.points,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                Text(
                  time,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: AppColors.textTertiaryLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFD1FAE5),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              points,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.groveGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestoneBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isLocked;

  const _MilestoneBadge({required this.icon, required this.color, this.isLocked = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isLocked ? AppColors.surfaceLight : color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: isLocked ? AppColors.textTertiaryLight : color, size: 28),
    );
  }
}
