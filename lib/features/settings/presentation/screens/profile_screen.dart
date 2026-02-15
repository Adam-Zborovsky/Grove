import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/core/routing/route_names.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/garden/presentation/providers/garden_providers.dart';
import 'package:grove/shared/widgets/grove_bottom_nav.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(authStateChangesProvider).value;
    final plants = ref.watch(userPlantsProvider).value ?? [];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Area with Banner
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFECFDF5), AppColors.backgroundLight],
                    ),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.surfaceLight,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.textPrimaryLight.withValues(alpha: 0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: profile?.avatarUrl != null 
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: Image.network(profile!.avatarUrl!, fit: BoxFit.cover),
                            )
                          : const Icon(Icons.person, color: AppColors.textTertiaryLight, size: 40),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 52),
            
            // Name & Level
            Text(
              profile?.displayName ?? 'Gardener',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimaryLight,
              ),
            ),
            Text(
              'Growing since ${profile?.createdAt != null ? "${profile!.createdAt.month}/${profile!.createdAt.year}" : "March 2025"}',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                color: AppColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.eco, color: AppColors.groveGreen, size: 14),
                const SizedBox(width: 4),
                Text(
                  'Level ${profile?.gardenerLevel ?? 1} Gardener',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.groveGreen,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Stats Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _StatBlock(label: 'Days Active', value: '147'),
                  _VerticalDivider(),
                  const _StatBlock(label: 'Current Streak', value: '12', hasIcon: true),
                  _VerticalDivider(),
                  _StatBlock(label: 'Plants', value: '${plants.length}', color: AppColors.groveGreen),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Menu Sections
            const _MenuSection(
              title: 'My Garden',
              items: [
                _MenuItem(label: 'Garden Preferences', icon: Icons.tune),
                _MenuItem(label: 'Notification Schedule', icon: Icons.notifications_none),
                _MenuItem(label: 'Routines', icon: Icons.play_circle_outline),
                _MenuItem(label: 'Connected Apps', icon: Icons.link, badge: '2'),
              ],
            ),
            
            const _MenuSection(
              title: 'Account',
              items: [
                _MenuItem(label: 'Edit Profile', icon: Icons.person_outline),
                _MenuItem(label: 'Subscription', icon: Icons.workspace_premium_outlined, subtitle: 'Free Plan'),
                _MenuItem(label: 'Data & Privacy', icon: Icons.shield_outlined),
              ],
            ),
            
            const _MenuSection(
              title: 'Support',
              items: [
                _MenuItem(label: 'Help Center', icon: Icons.help_outline),
                _MenuItem(label: 'Send Feedback', icon: Icons.chat_bubble_outline),
                _MenuItem(label: 'Rate Grove', icon: Icons.favorite_outline, color: AppColors.petalRose),
              ],
            ),
            
            const SizedBox(height: 12),
            TextButton(
              onPressed: () async {
                await ref.read(authRepositoryProvider).signOut();
                if (mounted) {
                  context.goNamed(RouteNames.welcome);
                }
              },
              child: Text(
                'Log Out',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.redAccent,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: GroveBottomNav(
        currentIndex: 4,
        onTap: (index) {
          if (index == 4) return;
          switch (index) {
            case 0:
              context.goNamed(RouteNames.garden);
            case 1:
              context.pushNamed(RouteNames.checkin);
            case 2:
              context.goNamed(RouteNames.routines);
            case 3:
              context.goNamed(RouteNames.insights);
          }
        },
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;
  final bool hasIcon;
  final Color? color;

  const _StatBlock({required this.label, required this.value, this.hasIcon = false, this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasIcon) ...[
              const Icon(Icons.whatshot, color: Colors.orange, size: 16),
              const SizedBox(width: 4),
            ],
            Text(
              value,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color ?? AppColors.textPrimaryLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            color: AppColors.textTertiaryLight,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 24, color: AppColors.borderLight);
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textTertiaryLight,
              letterSpacing: 1.0,
            ),
          ),
        ),
        ...items,
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final String? subtitle;
  final IconData icon;
  final String? badge;
  final Color? color;

  const _MenuItem({
    required this.label,
    this.subtitle,
    required this.icon,
    this.badge,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderLight.withValues(alpha: 0.5))),
      ),
      child: Row(
        children: [
          Icon(icon, color: color ?? AppColors.textSecondaryLight, size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: AppColors.textPrimaryLight,
              ),
            ),
          ),
          if (subtitle != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.sunbeamGold.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                subtitle!,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.warmAmber,
                ),
              ),
            ),
          if (badge != null)
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: AppColors.groveGreen,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                badge!,
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: AppColors.borderLight, size: 20),
        ],
      ),
    );
  }
}
