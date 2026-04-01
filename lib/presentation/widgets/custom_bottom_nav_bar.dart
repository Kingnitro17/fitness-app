import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
          tooltip: 'Dashboard',
        ),
        NavigationDestination(
          icon: Icon(Icons.fitness_center),
          label: 'Workouts',
          tooltip: 'Workouts',
        ),
        NavigationDestination(
          icon: Icon(Icons.smart_toy),
          label: 'AI Bot',
          tooltip: 'Fitness Bot',
        ),
        NavigationDestination(
          icon: Icon(Icons.trending_up),
          label: 'Progress',
          tooltip: 'Progress',
        ),
        NavigationDestination(
          icon: Icon(Icons.person),
          label: 'Profile',
          tooltip: 'Profile',
        ),
      ],
      selectedIndex: _calculateSelectedIndex(context),
      onDestinationSelected: (index) => _onItemTapped(index, context),
      backgroundColor: Colors.transparent,
      indicatorColor: AppColors.primary.withOpacity(0.2),
      surfaceTintColor: Colors.transparent,
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final state = GoRouterState.of(context);
    final location = state.matchedLocation;
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/workouts')) return 1;
    if (location.startsWith('/fitness-bot') || location.startsWith('/workout-generator') || location.startsWith('/youtube-workouts')) return 2;
    if (location.startsWith('/progress')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/workouts');
        break;
      case 2:
        context.go('/fitness-bot');
        break;
      case 3:
        context.go('/progress');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }
}
