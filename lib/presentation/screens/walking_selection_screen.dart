import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class WalkingSelectionScreen extends ConsumerStatefulWidget {
  const WalkingSelectionScreen({super.key});

  @override
  ConsumerState<WalkingSelectionScreen> createState() => _WalkingSelectionScreenState();
}

class _WalkingSelectionScreenState extends ConsumerState<WalkingSelectionScreen> {
  String? _selectedWalking;

  final List<String> _options = [
    'More than 2 hours',
    '1-2 hours',
    'Less than 1 hour',
  ];

  @override
  Widget build(BuildContext context) {
    return FtOnboardingScaffold(
      step: 9,
      totalSteps: 21,
      title: 'How much do you walk daily?',
      subtitle: 'Helps estimate daily calorie burn.',
      primaryEnabled: _selectedWalking != null,
      onPrimaryPressed: _selectedWalking == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setWalkingHours(_selectedWalking!);
              context.push('/knee-pain-selection');
            },
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final option = _options[index];
          final isSelected = _selectedWalking == option;
          return FtOptionCard(
            title: option,
            subtitle: index == 0
                ? 'High activity baseline'
                : index == 2
                    ? 'We’ll add gentle movement goals'
                    : 'Balanced daily steps target',
            selected: isSelected,
            onTap: () => setState(() => _selectedWalking = option),
          );
        },
      ),
    );
  }
}
