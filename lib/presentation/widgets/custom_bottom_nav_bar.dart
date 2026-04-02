import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final selectedIndex = _indexFor(location);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            height: 68,
            decoration: BoxDecoration(
              color: FTColors.navyCard.withOpacity(0.9),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: FTColors.blue.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: FTColors.blue.withOpacity(0.1),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Home',
                  selected: selectedIndex == 0,
                  onTap: () => context.go('/dashboard'),
                ),
                _NavItem(
                  icon: Icons.fitness_center_rounded,
                  label: 'Workouts',
                  selected: selectedIndex == 1,
                  onTap: () => context.go('/workouts'),
                ),
                _NavItem(
                  icon: Icons.smart_toy_rounded,
                  label: 'AI Bot',
                  selected: selectedIndex == 2,
                  onTap: () => context.go('/fitness-bot'),
                  isPrimary: true,
                ),
                _NavItem(
                  icon: Icons.trending_up_rounded,
                  label: 'Progress',
                  selected: selectedIndex == 3,
                  onTap: () => context.go('/progress'),
                ),
                _NavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  selected: selectedIndex == 4,
                  onTap: () => context.go('/profile'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int _indexFor(String location) {
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/workouts')) return 1;
    if (location.startsWith('/fitness-bot')) return 2;
    if (location.startsWith('/progress')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isPrimary;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isPrimary) {
      // Centre "AI Bot" gets special floating pill treatment
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: selected
                ? FTColors.blueGradient
                : LinearGradient(
                    colors: [
                      FTColors.blue.withOpacity(0.3),
                      FTColors.blue.withOpacity(0.15),
                    ],
                  ),
            shape: BoxShape.circle,
            border: Border.all(
              color: FTColors.blue.withOpacity(selected ? 0.8 : 0.4),
              width: 2,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.5),
                      blurRadius: 16,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 26,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? FTColors.blue.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: selected ? FTColors.blue : FTColors.textMuted,
              size: 22,
            ),
            const SizedBox(height: 3),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: GoogleFonts.inter(
                color: selected ? FTColors.blue : FTColors.textMuted,
                fontSize: 10,
                fontWeight:
                    selected ? FontWeight.w700 : FontWeight.w500,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
