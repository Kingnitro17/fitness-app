import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:future_times_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Future Times Fitness E2E Tests', () {
    testWidgets('Complete user journey: Auth → Onboarding → Dashboard → Workout', (tester) async {
      // Launch app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify splash screen
      expect(find.text('FUTURE TIMES'), findsOneWidget);
      
      // Wait for splash to complete
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Verify landing page
      expect(find.text('FITNESS HUB'), findsOneWidget);

      // Navigate to gender selection
      await tester.tap(find.text('START YOUR JOURNEY'));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Onboarding flow would continue here
      // Gender selection
      expect(find.text('What is your gender?'), findsOneWidget);
      
      // Complete onboarding flow
      // ... (more onboarding steps)

      // Verify dashboard
      expect(find.byType(DashboardScreen), findsOneWidget);
      
      // Navigate to workouts
      await tester.tap(find.text('Workouts'));
      await tester.pumpAndSettle();

      // Start a workout
      await tester.tap(find.text('Quick Start'));
      await tester.pumpAndSettle();

      // Verify workout session started
      expect(find.text('Workout in Progress'), findsOneWidget);
    });

    testWidgets('Bot interaction flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to bot
      await tester.tap(find.byIcon(Icons.chat));
      await tester.pumpAndSettle();

      // Verify bot screen
      expect(find.text('Future Fit Bot'), findsOneWidget);

      // Type a message
      await tester.enterText(find.byType(TextField), 'Give me a workout plan');
      await tester.testTextInput.receiveAction(TextInputAction.send);
      await tester.pumpAndSettle();

      // Verify bot response
      expect(find.textContaining('workout'), findsWidgets);
    });

    testWidgets('Class booking flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to booking
      await tester.tap(find.byIcon(Icons.calendar_today));
      await tester.pumpAndSettle();

      // Verify booking screen
      expect(find.text('Class Schedule'), findsOneWidget);

      // Select a date
      await tester.tap(find.byType(TableCalendar));
      await tester.pumpAndSettle();

      // Book a class
      await tester.tap(find.text('Book Class').first);
      await tester.pumpAndSettle();

      // Verify booking confirmation
      expect(find.textContaining('Successfully booked'), findsOneWidget);
    });

    testWidgets('Membership upgrade flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to membership
      await tester.tap(find.byIcon(Icons.card_membership));
      await tester.pumpAndSettle();

      // Verify membership screen
      expect(find.text('days left'), findsOneWidget);

      // Select Premium tier
      await tester.tap(find.text('Premium'));
      await tester.pumpAndSettle();

      // Toggle yearly billing
      await tester.tap(find.text('Yearly'));
      await tester.pumpAndSettle();

      // Verify price updated
      expect(find.textContaining('/year'), findsOneWidget);
    });

    testWidgets('Progress tracking flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to progress
      await tester.tap(find.byIcon(Icons.trending_up));
      await tester.pumpAndSettle();

      // Verify progress screen
      expect(find.text('Progress Tracking'), findsOneWidget);

      // Switch to stats tab
      await tester.tap(find.text('Stats'));
      await tester.pumpAndSettle();

      // Verify stats displayed
      expect(find.text('Total Workouts'), findsOneWidget);
      expect(find.text('Current Streak'), findsOneWidget);

      // Switch to achievements tab
      await tester.tap(find.text('Achievements'));
      await tester.pumpAndSettle();

      // Verify achievements
      expect(find.textContaining('Unlocked'), findsOneWidget);
    });

    testWidgets('YouTube video player flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to YouTube workouts
      await tester.tap(find.byIcon(Icons.play_circle_outline));
      await tester.pumpAndSettle();

      // Verify YouTube screen
      expect(find.text('Video Workouts'), findsOneWidget);

      // Tap on a video
      await tester.tap(find.byType(GlassmorphismCard).first);
      await tester.pumpAndSettle();

      // Verify video player screen
      expect(find.byType(YoutubePlayer), findsOneWidget);

      // Go back
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
    });

    testWidgets('Settings and profile flow', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to profile/settings
      await tester.tap(find.byIcon(Icons.person));
      await tester.pumpAndSettle();

      // Verify profile screen
      expect(find.text('Profile'), findsOneWidget);

      // Edit profile
      await tester.tap(find.byIcon(Icons.edit));
      await tester.pumpAndSettle();

      // Update name
      await tester.enterText(find.byType(TextField).first, 'John Doe');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // Verify save success
      expect(find.text('Profile updated'), findsOneWidget);
    });
  });
}
