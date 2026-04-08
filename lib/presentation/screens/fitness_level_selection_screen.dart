import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class FitnessLevelSelectionScreen extends ConsumerStatefulWidget {
  const FitnessLevelSelectionScreen({super.key});

  @override
  ConsumerState<FitnessLevelSelectionScreen> createState() => _FitnessLevelSelectionScreenState();
}

class _FitnessLevelSelectionScreenState extends ConsumerState<FitnessLevelSelectionScreen> {
  String? _selectedLevel;

  final List<String> _options = [
    'I\'m very fit',
    'I\'m fit',
    'I\'m okay',
    'I slowly getting there',
    'I\'m just starting',
  ];

  @override
  Widget build(BuildContext context) {
    return FtOnboardingScaffold(
      step: 8,
      totalSteps: 21,
      title: 'How fit are you?',
      subtitle: 'So we don’t over/under-shoot intensity.',
      primaryEnabled: _selectedLevel != null,
      onPrimaryPressed: _selectedLevel == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setFitnessLevel(_selectedLevel!);
              context.push('/walking-selection');
            },
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final option = _options[index];
          final isSelected = _selectedLevel == option;
          return FtOptionCard(
            title: option,
            subtitle: index == 0
                ? 'Advanced programming + volume'
                : index == _options.length - 1
                    ? 'Beginner-friendly with technique focus'
                    : 'Balanced intensity + recovery',
            selected: isSelected,
            onTap: () => setState(() => _selectedLevel = option),
          );
        },
      ),
    );
  }
}
