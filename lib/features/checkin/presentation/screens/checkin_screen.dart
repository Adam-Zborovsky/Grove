import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/checkin/domain/entities/check_in.dart';
import 'package:grove/features/checkin/presentation/providers/check_in_providers.dart';

class CheckInScreen extends ConsumerStatefulWidget {
  const CheckInScreen({super.key});

  @override
  ConsumerState<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends ConsumerState<CheckInScreen> {
  String? _selectedMood;
  double _energyLevel = 7.0;
  String _sleepQuality = 'Okay';
  bool _isSaving = false;

  Future<void> _saveCheckIn() async {
    final user = ref.read(authStateChangesProvider).value;
    if (user == null || _selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a mood before saving.')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final checkIn = CheckIn(
        id: '', // Database will generate
        userId: user.id,
        date: DateTime.now(),
        mood: _selectedMood!.toLowerCase(),
        energyLevel: _energyLevel.round(),
        sleepQuality: _sleepQuality.toLowerCase(),
        createdAt: DateTime.now(),
      );

      await ref.read(checkInRepositoryProvider).saveCheckIn(checkIn);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your garden has been watered! 🌱'),
            backgroundColor: AppColors.groveGreen,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save check-in: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Daily Check-In',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimaryLight,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Skip',
              style: GoogleFonts.plusJakartaSans(
                color: AppColors.textTertiaryLight,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // Top Illustration Placeholder
            const SizedBox(height: 20),
            Center(
              child: Icon(
                Icons.opacity,
                size: 80,
                color: AppColors.skyBlue.withValues(alpha: 0.3),
              ),
            ),
            const SizedBox(height: 32),
            
            // Mood Card
            _CheckInCard(
              title: 'How are you feeling?',
              isTitleSerif: true,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MoodIcon(
                    label: 'Radiant',
                    icon: Icons.wb_sunny,
                    color: AppColors.groveGreen,
                    isSelected: _selectedMood == 'Radiant',
                    onTap: () => setState(() => _selectedMood = 'Radiant'),
                  ),
                  _MoodIcon(
                    label: 'Good',
                    icon: Icons.sentiment_satisfied_alt,
                    color: AppColors.leafLight,
                    isSelected: _selectedMood == 'Good',
                    onTap: () => setState(() => _selectedMood = 'Good'),
                  ),
                  _MoodIcon(
                    label: 'Okay',
                    icon: Icons.sentiment_neutral,
                    color: AppColors.sunbeamGold,
                    isSelected: _selectedMood == 'Okay',
                    onTap: () => setState(() => _selectedMood = 'Okay'),
                  ),
                  _MoodIcon(
                    label: 'Low',
                    icon: Icons.sentiment_dissatisfied,
                    color: AppColors.warmAmber,
                    isSelected: _selectedMood == 'Low',
                    onTap: () => setState(() => _selectedMood = 'Low'),
                  ),
                  _MoodIcon(
                    label: 'Struggling',
                    icon: Icons.cloud_outlined,
                    color: AppColors.lavenderDusk,
                    isSelected: _selectedMood == 'Struggling',
                    onTap: () => setState(() => _selectedMood = 'Struggling'),
                  ),
                ],
              ),
            ),
            
            // Energy Card
            _CheckInCard(
              title: "How's your energy?",
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Running on empty', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppColors.textTertiaryLight)),
                      Text('Fully charged', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: AppColors.textTertiaryLight)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.groveGreen,
                      inactiveTrackColor: AppColors.surfaceLight,
                      thumbColor: Colors.white,
                      overlayColor: AppColors.groveGreen.withValues(alpha: 0.1),
                    ),
                    child: Slider(
                      value: _energyLevel,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: _energyLevel.round().toString(),
                      onChanged: (val) => setState(() => _energyLevel = val),
                    ),
                  ),
                  Text(
                    _energyLevel.round().toString(),
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimaryLight,
                    ),
                  ),
                ],
              ),
            ),
            
            // Sleep Card
            _CheckInCard(
              title: 'How did you sleep?',
              child: Row(
                children: [
                  _OptionPill(
                    label: 'Poorly',
                    isSelected: _sleepQuality == 'Poorly',
                    onTap: () => setState(() => _sleepQuality = 'Poorly'),
                  ),
                  const SizedBox(width: 8),
                  _OptionPill(
                    label: 'Okay',
                    isSelected: _sleepQuality == 'Okay',
                    onTap: () => setState(() => _sleepQuality = 'Okay'),
                  ),
                  const SizedBox(width: 8),
                  _OptionPill(
                    label: 'Great',
                    isSelected: _sleepQuality == 'Great',
                    onTap: () => setState(() => _sleepQuality = 'Great'),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _isSaving ? null : _saveCheckIn,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_isSaving)
                    const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  else
                    const Icon(Icons.eco, size: 20),
                  const SizedBox(width: 8),
                  const Text('Water Your Garden'),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _CheckInCard extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isTitleSerif;

  const _CheckInCard({
    required this.title,
    required this.child,
    this.isTitleSerif = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: isTitleSerif
                ? GoogleFonts.dmSerifDisplay(fontSize: 20, color: AppColors.textPrimaryLight)
                : GoogleFonts.plusJakartaSans(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimaryLight),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _MoodIcon extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodIcon({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? color.withValues(alpha: 0.1) : Colors.transparent,
              border: Border.all(
                color: isSelected ? color : AppColors.borderLight,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Icon(icon, color: isSelected ? color : AppColors.textTertiaryLight, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              color: isSelected ? AppColors.textPrimaryLight : AppColors.textTertiaryLight,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.lavenderDusk : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? Colors.white : AppColors.textSecondaryLight,
            ),
          ),
        ),
      ),
    );
  }
}
