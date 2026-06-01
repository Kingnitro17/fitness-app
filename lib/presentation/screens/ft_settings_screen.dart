import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';
import '../../core/theme/theme_controller.dart';

class FtSettingsScreen extends ConsumerWidget {
  const FtSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ftTheme;
    final mode = ref.watch(themeControllerProvider);
    return Scaffold(
      backgroundColor: t.background,
      appBar: AppBar(
        title: Text('Settings', style: TextStyle(color: t.text, fontWeight: FontWeight.w900)),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_rounded),
          ),
          IconButton(
            tooltip: 'Search',
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 100),
        children: [
          _Card(
            t: t,
            child: ListTile(
              title: Text('Theme', style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
              subtitle: Text(
                'Current: ${mode.name}',
                style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w700),
              ),
              trailing: Icon(Icons.palette_rounded, color: t.yellowButton),
              onTap: () => context.go('/theme-selection'),
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            t: t,
            child: SwitchListTile(
              value: mode == ThemeMode.dark,
              onChanged: (v) => ref.read(themeControllerProvider.notifier).setThemeMode(v ? ThemeMode.dark : ThemeMode.light),
              title: Text('Dark mode', style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
              subtitle: Text('Persists via shared_preferences', style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w700)),
              activeColor: t.yellowButton,
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.t, required this.child});
  final FtTheme t;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

