import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';

class JournalEntryScreen extends StatefulWidget {
  const JournalEntryScreen({super.key});

  @override
  State<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends State<JournalEntryScreen> {
  final TextEditingController _contentController = TextEditingController();
  bool _showPrompt = true;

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
          'February 15, 2026',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondaryLight,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Journal entry saved to your garden! 📖'),
                  backgroundColor: AppColors.groveGreen,
                ),
              );
              Navigator.pop(context);
            },
            child: const Text(
              'Save',
              style: TextStyle(
                color: AppColors.groveGreen,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Top Mood Strip
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.wb_sunny, color: AppColors.sunbeamGold, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Good · Energy: 7/10',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          if (_showPrompt)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBEB), // light gold
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.auto_awesome, color: AppColors.warmAmber, size: 18),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "What's one small thing that brought you joy today?",
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontStyle: FontStyle.italic,
                          color: AppColors.bark,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _showPrompt = false),
                      child: const Icon(Icons.close, color: AppColors.bark, size: 16),
                    ),
                  ],
                ),
              ),
            ),
          
          // Writing Area
          Expanded(
            child: TextField(
              controller: _contentController,
              maxLines: null,
              expands: true,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                color: AppColors.textPrimaryLight,
                height: 1.7,
              ),
              decoration: InputDecoration(
                hintText: 'Start writing...',
                hintStyle: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  color: AppColors.textTertiaryLight,
                  fontStyle: FontStyle.italic,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              ),
            ),
          ),
          
          // Tags Row
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              children: [
                _TagChip(label: 'Mind', color: AppColors.categoryMind),
                SizedBox(width: 8),
                _TagChip(label: 'Connect', color: AppColors.categoryConnect),
              ],
            ),
          ),
          
          // Toolbar
          Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom + 8,
              top: 8,
              left: 24,
              right: 24,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.borderLight)),
            ),
            child: const Row(
              children: [
                _ToolbarIcon(icon: Icons.format_bold),
                _ToolbarIcon(icon: Icons.format_italic),
                _ToolbarIcon(icon: Icons.camera_alt_outlined),
                _ToolbarIcon(icon: Icons.local_offer_outlined),
                Spacer(),
                _ToolbarIcon(icon: Icons.auto_awesome_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TagChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _ToolbarIcon extends StatelessWidget {
  final IconData icon;
  const _ToolbarIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Icon(icon, color: AppColors.textSecondaryLight, size: 24),
    );
  }
}
