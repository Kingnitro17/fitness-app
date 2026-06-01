import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';
import '../../services/user_service.dart';
import '../../services/workout_service.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/gradient_text.dart';
import '../widgets/scale_tap.dart';

final _userServiceProvider = Provider<UserService>((ref) => UserService());
final _workoutServiceProvider = Provider<WorkoutService>((ref) => WorkoutService());

class FtHomeDashboardScreen extends ConsumerWidget {
  const FtHomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ftTheme;
    final onboarding = ref.watch(onboardingProvider);
    return Scaffold(
      backgroundColor: t.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 720;
            final padding = EdgeInsets.symmetric(horizontal: isWide ? 28 : 18, vertical: 14);
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FancyAppBar(t: t),
                  const SizedBox(height: 14),
                  _HeroPlanCard(t: t, onboardingName: onboarding.name),
                  const SizedBox(height: 16),
                  _ProgressSummary(t: t),
                  const SizedBox(height: 16),
                  _WorkoutOfTheDayCard(t: t, workoutService: ref.watch(_workoutServiceProvider)),
                  const SizedBox(height: 16),
                  _QuickActions(t: t),
                  const SizedBox(height: 28),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FancyAppBar extends StatelessWidget {
  const _FancyAppBar({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: t.card.withOpacity(0.72),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: t.text.withOpacity(0.10)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Row(
        children: [
          ScaleTap(
            onTap: () {},
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: t.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: t.primaryGradient.colors.last.withOpacity(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(Icons.bolt_rounded, color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GradientText(
                  'Future Times',
                  gradient: t.primaryGradient,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 2),
                Text(
                  'Gym & Wellness Hub',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: t.textOnCard.withOpacity(0.70),
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
          _CircleAction(
            t: t,
            icon: Icons.chat_bubble_rounded,
            badge: true,
            onTap: () {},
          ),
          const SizedBox(width: 10),
          _CircleAction(
            t: t,
            icon: Icons.notifications_rounded,
            badge: false,
            onTap: () {},
          ),
          const SizedBox(width: 10),
          _CircleAction(
            t: t,
            icon: Icons.restaurant_rounded,
            badge: false,
            onTap: () => context.push('/ft-food'),
          ),
          const SizedBox(width: 10),
          _CircleAction(
            t: t,
            icon: Icons.favorite_rounded,
            badge: false,
            onTap: () => context.push('/ft-food'),
          ),
          const SizedBox(width: 10),
          _CircleAction(
            t: t,
            icon: Icons.shopping_bag_rounded,
            badge: false,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.t, required this.icon, required this.onTap, required this.badge});
  final FtTheme t;
  final IconData icon;
  final VoidCallback onTap;
  final bool badge;

  @override
  Widget build(BuildContext context) {
    return ScaleTap(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: t.textOnCard.withOpacity(0.06),
              shape: BoxShape.circle,
              border: Border.all(color: t.textOnCard.withOpacity(0.10)),
            ),
            child: Icon(icon, color: t.textOnCard.withOpacity(0.78), size: 20),
          ),
          if (badge)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: t.yellowButton,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HeroPlanCard extends StatelessWidget {
  const _HeroPlanCard({required this.t, required this.onboardingName});
  final FtTheme t;
  final String onboardingName;

  @override
  Widget build(BuildContext context) {
    final name = onboardingName.trim().isEmpty ? 'Champion' : onboardingName.trim();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/800/500',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.05),
                      Colors.black.withOpacity(0.55),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: t.yellowButton.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.20),
                              blurRadius: 18,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Text(
                          'Your Personal Plan',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: t.yellowButtonText,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: Colors.white.withOpacity(0.24)),
                        ),
                        child: Text(
                          '5 weeks',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ),
                      const Spacer(),
                      _TinyGlassBtn(t: t, icon: Icons.more_horiz_rounded, onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Select a fitness plan!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'All plans are personalized for $name.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.85),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: Colors.white.withOpacity(0.18)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Muscle & Strength Starter',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _Pill(t: t, label: 'Cardio', icon: Icons.monitor_heart_rounded),
                            const SizedBox(width: 10),
                            _Pill(t: t, label: 'Strength', icon: Icons.fitness_center_rounded),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TinyGlassBtn extends StatelessWidget {
  const _TinyGlassBtn({required this.t, required this.icon, required this.onTap});
  final FtTheme t;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ScaleTap(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.16),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.18)),
        ),
        child: Icon(icon, color: Colors.white.withOpacity(0.90)),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.t, required this.label, required this.icon});
  final FtTheme t;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: t.yellowButton),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ],
      ),
    );
  }
}

class _WorkoutOfTheDayCard extends StatelessWidget {
  const _WorkoutOfTheDayCard({required this.t, required this.workoutService});
  final FtTheme t;
  final WorkoutService workoutService;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: workoutService.getWorkouts(),
      builder: (context, snapshot) {
        final workout = snapshot.data?.firstOrNull;
        return _GradientBorderCard(
          gradient: t.primaryGradientReverse,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    workout?.imageUrl ?? 'https://picsum.photos/400/260',
                    width: 108,
                    height: 78,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workout?.title ?? 'Workout of the Day',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: t.textOnCard,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        workout?.description ?? 'Full body strength + conditioning.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: t.textOnCard.withOpacity(0.75),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.timer_rounded, size: 18, color: t.textOnCard.withOpacity(0.85)),
                          const SizedBox(width: 6),
                          Text(
                            '${workout?.minutes ?? 35} min',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: t.textOnCard.withOpacity(0.90),
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                ScaleTap(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: t.yellowButton,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(Icons.play_arrow_rounded, color: t.yellowButtonText),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProgressSummary extends StatelessWidget {
  const _ProgressSummary({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _MetricCard(t: t, label: 'Steps', value: '8,420', icon: Icons.directions_walk_rounded)),
        const SizedBox(width: 12),
        Expanded(child: _MetricCard(t: t, label: 'Calories', value: '520', icon: Icons.local_fire_department_rounded)),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.t, required this.label, required this.value, required this.icon});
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
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: t.primaryGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.bolt_rounded, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: t.textOnCard, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          Icon(icon, color: t.textOnCard.withOpacity(0.55)),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick actions',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: t.text.withOpacity(0.92),
                fontWeight: FontWeight.w900,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: 170,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Start Workout'),
              ),
            ),
            SizedBox(
              width: 170,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.map_rounded),
                label: const Text('My Plans'),
              ),
            ),
            SizedBox(
              width: 170,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.emoji_events_rounded),
                label: const Text('Achievements'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GradientBorderCard extends StatelessWidget {
  const _GradientBorderCard({required this.gradient, required this.child});
  final Gradient gradient;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(20),
        ),
        child: child,
      ),
    );
  }
}

extension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}

