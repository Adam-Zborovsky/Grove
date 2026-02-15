import 'package:go_router/go_router.dart';
import 'package:grove/features/auth/presentation/screens/login_screen.dart';
import 'package:grove/features/checkin/presentation/screens/checkin_screen.dart';
import 'package:grove/features/garden/presentation/screens/garden_dashboard_screen.dart';
import 'package:grove/features/garden/presentation/screens/plant_detail_screen.dart';
import 'package:grove/features/insights/presentation/screens/insights_screen.dart';
import 'package:grove/features/journal/presentation/screens/journal_entry_screen.dart';
import 'package:grove/features/onboarding/presentation/screens/garden_preview_screen.dart';
import 'package:grove/features/onboarding/presentation/screens/rhythm_selection_screen.dart';
import 'package:grove/features/onboarding/presentation/screens/seed_selection_screen.dart';
import 'package:grove/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:grove/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:grove/features/routines/presentation/screens/routine_runner_screen.dart';
import 'package:grove/features/routines/presentation/screens/routines_screen.dart';
import 'package:grove/features/settings/presentation/screens/profile_screen.dart';
import 'route_names.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/welcome',
      name: RouteNames.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/seed-selection',
      name: RouteNames.seedSelection,
      builder: (context, state) => const SeedSelectionScreen(),
    ),
    GoRoute(
      path: '/rhythm',
      name: RouteNames.rhythm,
      builder: (context, state) => const RhythmSelectionScreen(),
    ),
    GoRoute(
      path: '/garden-preview',
      name: RouteNames.gardenPreview,
      builder: (context, state) => const GardenPreviewScreen(),
    ),
    GoRoute(
      path: '/garden',
      name: RouteNames.garden,
      builder: (context, state) => const GardenDashboardScreen(),
    ),
    GoRoute(
      path: '/garden/plant/:category',
      name: RouteNames.plantDetail,
      builder: (context, state) {
        final category = state.pathParameters['category'] ?? 'Body';
        return PlantDetailScreen(category: category);
      },
    ),
    GoRoute(
      path: '/checkin',
      name: RouteNames.checkin,
      builder: (context, state) => const CheckInScreen(),
    ),
    GoRoute(
      path: '/routines',
      name: RouteNames.routines,
      builder: (context, state) => const RoutinesScreen(),
    ),
    GoRoute(
      path: '/routine-runner/:routineId',
      name: RouteNames.routines + '-runner',
      builder: (context, state) {
        final routineId = state.pathParameters['routineId'] ?? '';
        return RoutineRunnerScreen(routineId: routineId);
      },
    ),
    GoRoute(
      path: '/insights',
      name: RouteNames.insights,
      builder: (context, state) => const InsightsScreen(),
    ),
    GoRoute(
      path: '/journal-entry',
      name: 'journal-entry',
      builder: (context, state) => const JournalEntryScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: RouteNames.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
