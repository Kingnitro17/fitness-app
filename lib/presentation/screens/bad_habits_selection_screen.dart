import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class BadHabitsSelectionScreen extends ConsumerStatefulWidget {
  const BadHabitsSelectionScreen({super.key});

  @override
  ConsumerState<BadHabitsSelectionScreen> createState() => _BadHabitsSelectionScreenState();
}

class _BadHabitsSelectionScreenState extends ConsumerState<BadHabitsSelectionScreen> {
  final List<String> _options = [
    'I don\'t sleep enough',
    'I have a sweet tooth',
    'I enjoy fast food',
    'I eat late at night',
    'I love sugary drinks',
  ];

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(onboardingProvider).badHabits;

    return FtOnboardingScaffold(
      step: 11,
      totalSteps: 21,
      title: 'Any habits we should plan around?',
      subtitle: 'Pick all that apply.',
      primaryEnabled: true,
      onPrimaryPressed: () => context.push('/sleep-selection'),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final option = _options[index];
          final isSelected = habits.contains(option);
          return FtOptionCard(
            title: option,
            subtitle: isSelected ? 'Selected' : 'Tap to select',
            selected: isSelected,
            onTap: () => ref.read(onboardingProvider.notifier).toggleBadHabit(option),
          );
        },
      ),
    );
  }
}
