import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';

class FtShellScreen extends StatelessWidget {
  const FtShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      backgroundColor: t.background,
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: 66,
                decoration: BoxDecoration(
                  color: t.card.withOpacity(0.70),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: t.text.withOpacity(0.10)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavItem(
                      icon: Icons.home_rounded,
                      label: 'Home',
                      selected: navigationShell.currentIndex == 0,
                      onTap: () => navigationShell.goBranch(0, initialLocation: true),
                    ),
                    _NavItem(
                      icon: Icons.fitness_center_rounded,
                      label: 'Workouts',
                      selected: navigationShell.currentIndex == 1,
                      onTap: () => navigationShell.goBranch(1, initialLocation: true),
                    ),
                    _NavItem(
                      icon: Icons.restaurant_rounded,
                      label: 'Food',
                      selected: navigationShell.currentIndex == 2,
                      onTap: () => navigationShell.goBranch(2, initialLocation: true),
                    ),
                    _NavItem(
                      icon: Icons.person_rounded,
                      label: 'Profile',
                      selected: navigationShell.currentIndex == 3,
                      onTap: () => navigationShell.goBranch(3, initialLocation: true),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    final color = selected ? t.yellowButton : t.text.withOpacity(0.72);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? t.yellowButton.withOpacity(0.18) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

