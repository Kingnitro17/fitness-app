import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class ExperienceSelectionScreen extends ConsumerStatefulWidget {
  const ExperienceSelectionScreen({super.key});

  @override
  ConsumerState<ExperienceSelectionScreen> createState() => _ExperienceSelectionScreenState();
}

class _ExperienceSelectionScreenState extends ConsumerState<ExperienceSelectionScreen> {
  String? _selectedExperience;

  final List<String> _options = [
    'Yes, I work out regularly',
    'Yes, less than a year ago',
    'Yes, more than 1 year ago',
    'No, I don\'t have any',
  ];

  @override
  Widget build(BuildContext context) {
    return FtOnboardingScaffold(
      step: 7,
      totalSteps: 21,
      title: 'Any previous workout experience?',
      subtitle: 'This helps pick a safe starting point.',
      primaryEnabled: _selectedExperience != null,
      onPrimaryPressed: _selectedExperience == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setExperience(_selectedExperience!);
              context.push('/fitness-level-selection');
            },
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final option = _options[index];
          final isSelected = _selectedExperience == option;
          return FtOptionCard(
            title: option,
            subtitle: index == 0
                ? 'We’ll build a plan with progressive overload'
                : index == 3
                    ? 'Beginner plan with technique first'
                    : 'We’ll match intensity to your background',
            selected: isSelected,
            onTap: () => setState(() => _selectedExperience = option),
          );
        },
      ),
    );
  }
}
