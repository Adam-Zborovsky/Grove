import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/shared/widgets/grove_bottom_nav.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Text(
                'Insights',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 24),
              
              // Highlight Summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.canopyDark, AppColors.groveGreen],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Week Summary',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your garden is 12% more vibrant than last week.',
                      style: GoogleFonts.dmSerifDisplay(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              _SectionHeader(title: 'Activity Balance'),
              const SizedBox(height: 16),
              const _InsightCard(
                child: SizedBox(
                  height: 180,
                  child: Center(
                    child: Text('Chart Placeholder: Radar/Bar Chart of Categories'),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              _SectionHeader(title: 'Wellness Patterns'),
              const SizedBox(height: 16),
              _PatternCard(
                color: const Color(0xFFECFDF5),
                iconColor: AppColors.groveGreen,
                icon: Icons.lightbulb_outline,
                text: 'You sleep 23% better on days you complete your Evening Wind-Down routine.',
              ),
              _PatternCard(
                color: const Color(0xFFEDE9FE),
                iconColor: AppColors.lavenderDusk,
                icon: Icons.psychology_outlined,
                text: 'Your focus peaks between 9-11 AM. Consider scheduling Learn activities then.',
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: GroveBottomNav(
        currentIndex: 3,
        onTap: (index) {
          if (index == 3) return;
          switch (index) {
            case 0:
              context.goNamed(RouteNames.garden);
            case 1:
              context.pushNamed(RouteNames.checkin);
            case 2:
              context.goNamed(RouteNames.routines);
            case 4:
              context.goNamed(RouteNames.profile);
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

class _InsightCard extends StatelessWidget {
  final Widget child;
  const _InsightCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: child,
    );
  }
}

class _PatternCard extends StatelessWidget {
  final Color color;
  final Color iconColor;
  final IconData icon;
  final String text;

  const _PatternCard({
    required this.color,
    required this.iconColor,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: AppColors.textPrimaryLight,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
