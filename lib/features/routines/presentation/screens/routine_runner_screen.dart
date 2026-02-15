import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grove/core/constants/app_colors.dart';
import 'package:grove/features/auth/presentation/providers/auth_providers.dart';
import 'package:grove/features/activities/domain/entities/activity_log.dart';
import 'package:grove/features/routines/presentation/providers/routine_providers.dart';
import 'package:grove/features/routines/domain/entities/routine.dart';

class RoutineRunnerScreen extends ConsumerStatefulWidget {
  final String routineId;
  const RoutineRunnerScreen({super.key, required this.routineId});

  @override
  ConsumerState<RoutineRunnerScreen> createState() => _RoutineRunnerScreenState();
}

class _RoutineRunnerScreenState extends ConsumerState<RoutineRunnerScreen> {
  int _secondsRemaining = 0;
  bool _isPlaying = false;
  Timer? _timer;
  int _currentStepIndex = 0;
  Routine? _routine;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRoutine();
  }

  Future<void> _loadRoutine() async {
    final routines = await ref.read(userRoutinesProvider.future);
    final routine = routines.where((r) => r.id == widget.routineId).firstOrNull;
    
    if (mounted) {
      setState(() {
        _routine = routine;
        _isLoading = false;
        if (routine != null && routine.steps.isNotEmpty) {
          _secondsRemaining = routine.steps[0].durationSeconds;
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isPlaying) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsRemaining > 0) {
          setState(() => _secondsRemaining--);
        } else {
          timer.cancel();
          _completeStep();
        }
      });
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  Future<void> _completeStep() async {
    if (_routine == null) return;
    
    final step = _routine!.steps[_currentStepIndex];
    final user = ref.read(authStateChangesProvider).value;
    
    if (user != null) {
      final log = ActivityLog(
        id: '', // Database will generate
        userId: user.id,
        activityId: step.activityId ?? '',
        completedAt: DateTime.now(),
        duration: step.durationSeconds - _secondsRemaining,
        routineId: _routine!.id,
        growthPointsEarned: 10, // Default for now
      );
      
      await ref.read(routineRepositoryProvider).logActivity(log);
    }

    if (_currentStepIndex < _routine!.steps.length - 1) {
      setState(() {
        _currentStepIndex++;
        _secondsRemaining = _routine!.steps[_currentStepIndex].durationSeconds;
        _isPlaying = false;
        _timer?.cancel();
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Step completed! Next: ${_routine!.steps[_currentStepIndex].name}')),
        );
      }
    } else {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Routine finished! Great job! 🎉'), backgroundColor: AppColors.groveGreen),
        );
      }
    }
  }

  String _formatTime(int seconds) {
    final mins = (seconds / 60).floor();
    final secs = seconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_routine == null || _routine!.steps.isEmpty) {
      return const Scaffold(body: Center(child: Text('Routine not found or has no steps.')));
    }

    final currentStep = _routine!.steps[_currentStepIndex];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundLight,
              Color(0xFFECFDF5), // light green tint
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: AppColors.textSecondaryLight),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      _routine!.name,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimaryLight,
                      ),
                    ),
                    Text(
                      '${_currentStepIndex + 1} of ${_routine!.steps.length}',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Progress Bar
              Container(
                width: double.infinity,
                height: 3,
                color: AppColors.borderLight,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: MediaQuery.of(context).size.width * ((_currentStepIndex + 1) / _routine!.steps.length),
                    height: 3,
                    color: AppColors.groveGreen,
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Current Step Main Content
              Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD1FAE5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.self_improvement,
                      size: 60,
                      color: AppColors.groveGreen,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    currentStep.name,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 24,
                      color: AppColors.textPrimaryLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      currentStep.description ?? 'Take a moment for yourself.',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        color: AppColors.textSecondaryLight,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Timer
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: CircularProgressIndicator(
                      value: currentStep.durationSeconds > 0 ? _secondsRemaining / currentStep.durationSeconds : 1.0,
                      strokeWidth: 5,
                      color: AppColors.groveGreen,
                      backgroundColor: AppColors.borderLight,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTime(_secondsRemaining),
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimaryLight,
                        ),
                      ),
                      Text(
                        'remaining',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          color: AppColors.textTertiaryLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const _ControlButton(icon: Icons.skip_previous, size: 44),
                  const SizedBox(width: 24),
                  GestureDetector(
                    onTap: _toggleTimer,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: AppColors.groveGreen,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 32),
                    ),
                  ),
                  const SizedBox(width: 24),
                  const _ControlButton(icon: Icons.skip_next, size: 44),
                ],
              ),
              
              const Spacer(),
              
              // Complete Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: ElevatedButton(
                  onPressed: _completeStep,
                  child: const Text('Complete Step'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final double size;

  const _ControlButton({required this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.textSecondaryLight),
    );
  }
}
