import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class GoalSelectionPage extends ConsumerStatefulWidget {
  const GoalSelectionPage({super.key});

  @override
  ConsumerState<GoalSelectionPage> createState() => _GoalSelectionPageState();
}

class _GoalSelectionPageState extends ConsumerState<GoalSelectionPage> {
  String? _selectedGoal;

  @override
  Widget build(BuildContext context) {
    final gender = ref.watch(onboardingProvider).gender;
    final isFemale = gender.toLowerCase() == 'female';

    return FtOnboardingScaffold(
      step: 4,
      totalSteps: 21,
      title: "What's your goal?",
      primaryEnabled: _selectedGoal != null,
      onPrimaryPressed: _selectedGoal == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setGoal(_selectedGoal!);
              context.go('/body-type-selection');
            },
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        children: [
          FtOptionCard(
            title: 'Gain muscle',
            subtitle: 'Strength + size with smart recovery',
            leading: _HeroThumb(
              url: isFemale
                  ? 'https://images.unsplash.com/photo-1518310383802-640c2de311b2?auto=format&fit=crop&w=240&q=80'
                  : 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=240&q=80',
            ),
            selected: _selectedGoal == 'muscle_gain',
            onTap: () => setState(() => _selectedGoal = 'muscle_gain'),
          ),
          const SizedBox(height: 12),
          FtOptionCard(
            title: 'Lose weight',
            subtitle: 'Cardio + strength for fat loss',
            leading: _HeroThumb(
              url: isFemale
                  ? 'https://images.unsplash.com/photo-1550345332-09e3ac987658?auto=format&fit=crop&w=240&q=80'
                  : 'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=240&q=80',
            ),
            selected: _selectedGoal == 'weight_loss',
            onTap: () => setState(() => _selectedGoal = 'weight_loss'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _HeroThumb extends StatelessWidget {
  const _HeroThumb({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(url, width: 52, height: 52, fit: BoxFit.cover),
    );
  }
}
