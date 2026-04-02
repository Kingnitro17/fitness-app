import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/gym_theme.dart';
import 'shared/widgets/glass_widgets.dart';
import 'presentation/screens/gym_splash_screen.dart';
import 'presentation/screens/gym_auth_screens.dart';
import 'presentation/screens/gym_home_screen.dart';
import 'presentation/screens/workout_plans_screen.dart';
import 'presentation/screens/exercise_library_screen.dart';
import 'presentation/screens/progress_tracker_screen.dart';
import 'presentation/screens/profile_screen.dart';
import 'presentation/widgets/gym_sections.dart';
import 'features/bot/presentation/screens/fitness_bot_screen.dart';

/// Future Times Gym - Main Entry Point
/// Complete Flutter app with WhatsApp button, animations, and all features

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const FutureTimesGymApp());
}

class FutureTimesGymApp extends StatelessWidget {
  const FutureTimesGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Future Times Gym',
      debugShowCheckedModeBanner: false,
      theme: GymTheme.lightTheme,
      darkTheme: GymTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const GymAppEntry(),
    );
  }
}

/// App Entry with Splash Screen flow
class GymAppEntry extends StatefulWidget {
  const GymAppEntry({super.key});

  @override
  State<GymAppEntry> createState() => _GymAppEntryState();
}

class _GymAppEntryState extends State<GymAppEntry> {
  bool _showSplash = true;

  void _onSplashComplete() {
    setState(() {
      _showSplash = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return SplashScreen(onComplete: _onSplashComplete);
    }
    return const LoginScreen();
  }
}

/// Main App Structure with Bottom Navigation and WhatsApp Button
class GymMainApp extends StatefulWidget {
  const GymMainApp({super.key});

  @override
  State<GymMainApp> createState() => _GymMainAppState();
}

class _GymMainAppState extends State<GymMainApp> {
  int _selectedIndex = 0;
  bool _isDarkMode = false;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const GymHomeScreen(),
      const WorkoutPlansScreen(),
      const FitnessBotScreen(),
      const ProgressTrackerScreen(),
      const ProfileScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Future Times Gym',
      debugShowCheckedModeBanner: false,
      theme: GymTheme.lightTheme,
      darkTheme: GymTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),
        bottomNavigationBar: FloatingGlassNav(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            NavItem(icon: Icons.home, label: 'Home'),
            NavItem(icon: Icons.fitness_center, label: 'Workouts'),
            NavItem(icon: Icons.smart_toy, label: 'Bot'),
            NavItem(icon: Icons.trending_up, label: 'Progress'),
            NavItem(icon: Icons.person, label: 'Profile'),
          ],
        ),
        floatingActionButton: const WhatsAppButton(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final isDark = _isDarkMode;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgPrimary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.fitness_center, 'Workouts', 1),
              _buildNavItem(Icons.sports_gymnastics, 'Exercises', 2),
              _buildNavItem(Icons.trending_up, 'Progress', 3),
              _buildNavItem(Icons.person, 'Profile', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    final isDark = _isDarkMode;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected ? GymColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? GymColors.dark
                  : (isDark
                      ? GymColors.darkTextSecondary
                      : GymColors.textSecondary),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? GymColors.dark
                    : (isDark
                        ? GymColors.darkTextSecondary
                        : GymColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildFloatingButtons() {
    return Stack(
      children: [
        // Theme Toggle Button (top right)
        Positioned(
          right: 20,
          top: 50,
          child: FloatingActionButton.small(
            onPressed: _toggleTheme,
            backgroundColor:
                _isDarkMode ? GymColors.darkBgSecondary : GymColors.bgSecondary,
            child: Icon(
              _isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: _isDarkMode
                  ? GymColors.darkTextPrimary
                  : GymColors.textPrimary,
            ),
          ),
        ),

        // WhatsApp Button (bottom right, above nav bar)
        const Positioned(
          right: 20,
          bottom: 100,
          child: WhatsAppButton(),
        ),
      ],
    );
  }
}

/// Simple WhatsApp Button Widget (standalone version)
class WhatsAppButton extends StatefulWidget {
  const WhatsAppButton({super.key});

  @override
  State<WhatsAppButton> createState() => _WhatsAppButtonState();
}

class _WhatsAppButtonState extends State<WhatsAppButton> {
  bool _isExpanded = false;

  void _launchWhatsApp({bool isCall = false}) async {
    // Replace with your actual WhatsApp number
    const phone = '263771234567';
    final url = isCall
        ? 'tel:$phone'
        : 'https://wa.me/$phone?text=Hello%20Future%20Times%20Gym!';

    // For demo purposes, show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isCall
            ? 'Calling Future Times Gym at $phone...'
            : 'Opening WhatsApp chat...'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_isExpanded) ...[
          _buildActionButton(
            icon: Icons.chat,
            label: 'Chat',
            color: const Color(0xFF25D366),
            onTap: () => _launchWhatsApp(),
          ),
          const SizedBox(height: 10),
          _buildActionButton(
            icon: Icons.phone,
            label: 'Call',
            color: GymColors.blue,
            onTap: () => _launchWhatsApp(isCall: true),
          ),
          const SizedBox(height: 10),
        ],
        FloatingActionButton(
          onPressed: () => setState(() => _isExpanded = !_isExpanded),
          backgroundColor: const Color(0xFF25D366), // WhatsApp green
          child: AnimatedRotation(
            turns: _isExpanded ? 0.125 : 0,
            duration: const Duration(milliseconds: 300),
            child: const Icon(
              Icons.message,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: GymColors.dark,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
