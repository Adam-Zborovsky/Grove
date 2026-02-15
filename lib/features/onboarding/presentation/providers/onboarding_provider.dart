import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedSeedsProvider = StateProvider<Set<String>>((ref) {
  // Default selected seeds as per spec
  return {'Body', 'Mind', 'Rest'};
});

enum RhythmType { earlyBird, steadyRiser, nightOwl }

final selectedRhythmProvider = StateProvider<RhythmType>((ref) {
  return RhythmType.steadyRiser;
});
