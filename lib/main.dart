import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:developer' as developer;
import 'core/theme/ft_theme.dart';
import 'core/theme/theme_controller.dart';
import 'injection_container.dart';
import 'presentation/screens/landing_page.dart';
import 'presentation/screens/gym_splash_screen.dart';
// Using features/profile/presentation/pages/profile_screen.dart instead
import 'presentation/screens/gender_selection_page.dart';
import 'presentation/screens/goal_selection_page.dart';
import 'presentation/screens/focus_area_page.dart';
import 'presentation/screens/age_selection_screen.dart';
import 'presentation/screens/height_selection_screen.dart';
import 'presentation/screens/body_type_selection_screen.dart';
import 'presentation/screens/fitness_level_selection_screen.dart';
import 'presentation/screens/experience_selection_screen.dart';
import 'presentation/screens/walking_selection_screen.dart';
import 'presentation/screens/knee_pain_selection_screen.dart';
import 'presentation/screens/bad_habits_selection_screen.dart';
import 'presentation/screens/sleep_selection_screen.dart';
import 'presentation/screens/motivation_selection_screen.dart';
import 'presentation/screens/help_life_screen.dart';
import 'presentation/screens/ai_adaptation_screen.dart';
import 'presentation/screens/training_days_screen.dart';
import 'presentation/screens/nutrition_choices_screen.dart';
import 'presentation/screens/food_type_selection_screen.dart';
import 'presentation/screens/plans_results_screen.dart';
import 'presentation/screens/tired_lunchtime_screen.dart';
import 'presentation/screens/name_entry_screen.dart';
import 'features/bot/presentation/screens/fitness_bot_screen.dart';
import 'features/workouts/presentation/screens/workout_generator_screen.dart';
import 'features/progress/presentation/screens/progress_tracking_screen.dart';
import 'features/booking/presentation/screens/class_booking_screen.dart';
import 'features/membership/presentation/screens/membership_screen.dart';
import 'features/youtube/presentation/screens/youtube_workouts_screen.dart';
import 'presentation/screens/auth_screen.dart';

import 'presentation/screens/theme_selection_screen.dart';
import 'presentation/screens/loading_progress_screen.dart';
import 'presentation/screens/ft_shell_screen.dart';
import 'presentation/screens/ft_home_dashboard_screen.dart';
import 'presentation/screens/ft_workouts_screen.dart';
import 'presentation/screens/ft_profile_screen.dart';
import 'presentation/screens/ft_settings_screen.dart';
import 'presentation/screens/ft_plan_ready_screen.dart';
import 'presentation/screens/ft_food_screen.dart';
import 'presentation/screens/cookies_consent_screen.dart';
import 'features/progress/presentation/pages/progress_screen.dart';

void main() async {
  try {
    developer.log('Starting Future Times App initialization...', name: 'FutureTimes.Main');
    WidgetsFlutterBinding.ensureInitialized();
    
    await init(); // DI setup
    developer.log('Dependency injection initialized', name: 'FutureTimes.Main');

    // Initialize Supabase
    await Supabase.initialize(
      url: 'https://qvxjhucflhaauicgowrd.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF2eGhodWNmbGhhYXVpY2dvd3JkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzEzMTU1NDYsImV4cCI6MjA4Njg5MTU0Nn0.9itY6CEby9GVAWmphPb1wUD85zwMwoScO0_J-mQhXs8',
      authOptions: const FlutterAuthClientOptions(authFlowType: AuthFlowType.pkce),
    );
    developer.log('Supabase initialized', name: 'FutureTimes.Main');

    // Initialize Firebase for web
    if (Firebase.apps.isEmpty && kIsWeb) {
      try {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: "your-web-api-key",
            authDomain: "your-project.firebaseapp.com",
            projectId: "your-project-id",
            storageBucket: "your-project.appspot.com",
            messagingSenderId: "123456789",
            appId: "your-web-app-id",
          ),
        );
        developer.log('Firebase initialized for web', name: 'FutureTimes.Main');
      } catch (e) {
        developer.log('Firebase initialization failed (using placeholder config): $e', 
                      name: 'FutureTimes.Main');
      }
    }

    runApp(const ProviderScope(child: FutureTimesApp()));
  } catch (e, stackTrace) {
    developer.log('Fatal error during app initialization: $e', 
                  name: 'FutureTimes.Main', 
                  error: e, 
                  stackTrace: stackTrace);
    // Fallback UI for critical errors
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Failed to initialize app: $e'),
        ),
      ),
    ));
  }
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/landing',
    routes: [
      GoRoute(
        path: '/landing',
        builder: (context, state) => const LandingPage(),
      ),
      GoRoute(
        path: '/cookies',
        builder: (context, state) => const CookiesConsentScreen(),
      ),
      GoRoute(
        path: '/gender-selection',
        builder: (context, state) => const GenderSelectionPage(),
      ),
      GoRoute(
        path: '/goal-selection',
        builder: (context, state) => const GoalSelectionPage(),
      ),
      GoRoute(
        path: '/focus-area',
        builder: (context, state) => const FocusAreaPage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => SplashScreen(
          onComplete: () => context.go('/landing'),
        ),
      ),
      GoRoute(
        path: '/age-selection',
        builder: (context, state) => const AgeSelectionScreen(),
      ),
      GoRoute(
        path: '/height-selection',
        builder: (context, state) => const HeightSelectionScreen(),
      ),
      GoRoute(
        path: '/body-type-selection',
        builder: (context, state) => const BodyTypeSelectionScreen(),
      ),
      GoRoute(
        path: '/fitness-level-selection',
        builder: (context, state) => const FitnessLevelSelectionScreen(),
      ),
      GoRoute(
        path: '/experience-selection',
        builder: (context, state) => const ExperienceSelectionScreen(),
      ),
      GoRoute(
        path: '/walking-selection',
        builder: (context, state) => const WalkingSelectionScreen(),
      ),
      GoRoute(
        path: '/knee-pain-selection',
        builder: (context, state) => const KneePainSelectionScreen(),
      ),
      GoRoute(
        path: '/bad-habits-selection',
        builder: (context, state) => const BadHabitsSelectionScreen(),
      ),
      GoRoute(
        path: '/sleep-selection',
        builder: (context, state) => const SleepSelectionScreen(),
      ),
      GoRoute(
        path: '/motivation-selection',
        builder: (context, state) => const MotivationSelectionScreen(),
      ),
      GoRoute(
        path: '/help-life-screen',
        builder: (context, state) => const HelpLifeScreen(),
      ),
      GoRoute(
        path: '/name-entry',
        builder: (context, state) => const NameEntryScreen(),
      ),
      GoRoute(
        path: '/ai-adaptation',
        builder: (context, state) => const AiAdaptationScreen(),
      ),
      GoRoute(
        path: '/training-days',
        builder: (context, state) => const TrainingDaysScreen(),
      ),
      GoRoute(
        path: '/nutrition-choices',
        builder: (context, state) => const NutritionChoicesScreen(),
      ),
      GoRoute(
        path: '/food-type-selection',
        builder: (context, state) => const FoodTypeSelectionScreen(),
      ),
      GoRoute(
        path: '/plans-results',
        builder: (context, state) => const PlansResultsScreen(),
      ),
      GoRoute(
        path: '/tired-lunchtime',
        builder: (context, state) => const TiredLunchtimeScreen(),
      ),
      GoRoute(
        path: '/fitness-bot',
        builder: (context, state) => const FitnessBotScreen(),
      ),
      GoRoute(
        path: '/workout-generator',
        builder: (context, state) => const WorkoutGeneratorScreen(),
      ),
      GoRoute(
        path: '/progress-tracking',
        builder: (context, state) => const ProgressTrackingScreen(),
      ),
      GoRoute(
        path: '/class-booking',
        builder: (context, state) => const ClassBookingScreen(),
      ),
      GoRoute(
        path: '/membership',
        builder: (context, state) => const MembershipScreen(),
      ),
      GoRoute(
        path: '/youtube-workouts',
        builder: (context, state) => const YoutubeWorkoutsScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/theme-selection',
        builder: (context, state) => const ThemeSelectionScreen(),
      ),
      GoRoute(
        path: '/loading',
        builder: (context, state) => const LoadingProgressScreen(),
      ),
      GoRoute(
        path: '/plan-ready',
        builder: (context, state) => const FtPlanReadyScreen(),
      ),
      GoRoute(
        path: '/ft-settings',
        builder: (context, state) => const FtSettingsScreen(),
      ),
      GoRoute(
        path: '/ft-progress',
        builder: (context, state) => const ProgressScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => FtShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const FtHomeDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ft-workouts',
                builder: (context, state) => const FtWorkoutsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ft-food',
                builder: (context, state) => const FtFoodScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ft-profile',
                builder: (context, state) => const FtProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class FutureTimesApp extends ConsumerWidget {
  const FutureTimesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final themeMode = ref.watch(themeControllerProvider);
    return MaterialApp.router(
      title: 'Future Times Gym',
      theme: FtAppTheme.light(),
      darkTheme: FtAppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

