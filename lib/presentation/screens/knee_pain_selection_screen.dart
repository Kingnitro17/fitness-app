import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class KneePainSelectionScreen extends ConsumerStatefulWidget {
  const KneePainSelectionScreen({super.key});

  @override
  ConsumerState<KneePainSelectionScreen> createState() => _KneePainSelectionScreenState();
}

class _KneePainSelectionScreenState extends ConsumerState<KneePainSelectionScreen> {
  String? _selectedOption;

  final List<String> _options = [
    'No',
    'Yes',
  ];

  @override
  Widget build(BuildContext context) {
    return FtOnboardingScaffold(
      step: 10,
      totalSteps: 21,
      title: 'Do you have knee pain?',
      subtitle: 'We’ll adapt exercises to keep you safe.',
      primaryEnabled: _selectedOption != null,
      onPrimaryPressed: _selectedOption == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setKneePain(_selectedOption!);
              context.push('/bad-habits-selection');
            },
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        itemCount: _options.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final option = _options[index];
          final isSelected = _selectedOption == option;
          return FtOptionCard(
            title: option,
            subtitle: option == 'Yes'
                ? 'We’ll prefer low-impact + knee-friendly variations'
                : 'Great — full range options available',
            selected: isSelected,
            onTap: () => setState(() => _selectedOption = option),
          );
        },
      ),
    );
  }
}
