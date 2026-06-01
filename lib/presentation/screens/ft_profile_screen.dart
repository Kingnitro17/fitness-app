import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';

class FtProfileScreen extends StatelessWidget {
  const FtProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      backgroundColor: t.background,
      appBar: AppBar(
        title: Text('Profile', style: TextStyle(color: t.text, fontWeight: FontWeight.w900)),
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
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 110),
        children: [
          _ProfileHeaderCard(t: t),
          const SizedBox(height: 14),
          _JourneyRow(t: t),
          const SizedBox(height: 16),
          Text(
            'Settings',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: t.text.withOpacity(0.92),
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 10),
          _MenuCard(
            t: t,
            children: [
              _MenuTile(
                t: t,
                icon: Icons.trending_up_rounded,
                title: 'Progress tracking',
                subtitle: 'Charts, streaks and body metrics',
                onTap: () => context.push('/ft-progress'),
              ),
              _DividerLine(t: t),
              _MenuTile(
                t: t,
                icon: Icons.restaurant_rounded,
                title: 'Food',
                subtitle: 'Meals, calories and recipes',
                onTap: () => context.go('/ft-food'),
              ),
              _DividerLine(t: t),
              _MenuTile(
                t: t,
                icon: Icons.smart_toy_rounded,
                title: 'AI coach',
                subtitle: 'Chat for workouts + nutrition',
                onTap: () => context.push('/fitness-bot'),
              ),
              _DividerLine(t: t),
              _MenuTile(
                t: t,
                icon: Icons.settings_rounded,
                title: 'App settings',
                subtitle: 'Theme, preferences, and more',
                onTap: () => context.push('/ft-settings'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'We love feedback',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: t.text.withOpacity(0.92),
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 10),
          _MenuCard(
            t: t,
            children: [
              _MenuTile(
                t: t,
                icon: Icons.star_rounded,
                title: 'Rate the app',
                subtitle: 'Help us grow',
                onTap: () {},
              ),
              _DividerLine(t: t),
              _MenuTile(
                t: t,
                icon: Icons.chat_bubble_rounded,
                title: 'Send feedback',
                subtitle: 'What can we improve?',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 14),
          _MenuCard(
            t: t,
            children: [
              _MenuTile(
                t: t,
                icon: Icons.logout_rounded,
                title: 'Log out',
                subtitle: 'Sign out of your account',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Version 1.0.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: t.text.withOpacity(0.55),
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=256&q=80',
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nigel',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: t.textOnCard,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Consistency streak: 9 days',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: t.textOnCard.withOpacity(0.75),
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
          Icon(Icons.verified_rounded, color: t.yellowButton),
        ],
      ),
    );
  }
}

class _JourneyRow extends StatelessWidget {
  const _JourneyRow({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _MetricMini(t: t, label: 'Calories', value: '0', icon: Icons.local_fire_department_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _MetricMini(t: t, label: 'Workouts', value: '0', icon: Icons.fitness_center_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _MetricMini(t: t, label: 'Minutes', value: '0', icon: Icons.schedule_rounded)),
      ],
    );
  }
}

class _MetricMini extends StatelessWidget {
  const _MetricMini({required this.t, required this.label, required this.value, required this.icon});
  final FtTheme t;
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: t.text.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: t.yellowButton),
              const Spacer(),
              Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: t.textOnCard, fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.t, required this.children});
  final FtTheme t;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(children: children),
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: t.text.withOpacity(0.06));
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.t,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final FtTheme t;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          gradient: t.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title, style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
      subtitle: Text(subtitle, style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w700)),
      trailing: Icon(Icons.chevron_right_rounded, color: t.textOnCard.withOpacity(0.55)),
      onTap: onTap,
    );
  }
}

