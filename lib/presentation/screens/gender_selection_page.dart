import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class GenderSelectionPage extends ConsumerStatefulWidget {
  const GenderSelectionPage({super.key});

  @override
  ConsumerState<GenderSelectionPage> createState() => _GenderSelectionPageState();
}

class _GenderSelectionPageState extends ConsumerState<GenderSelectionPage> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    return FtOnboardingScaffold(
      step: 1,
      totalSteps: 21,
      title: "What's your gender?",
      subtitle: 'Welcome to Future Times.',
      showBack: false,
      primaryEnabled: _selectedGender != null,
      onPrimaryPressed: _selectedGender == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setGender(_selectedGender!);
              context.go('/age-selection');
            },
      footer: OutlinedButton(
        onPressed: () => context.go('/auth'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        child: const Text('Log in'),
      ),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        children: [
          FtOptionCard(
            title: 'Female',
            subtitle: 'Personalize training + nutrition',
            leading: _AvatarThumb(url: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80'),
            selected: _selectedGender == 'Female',
            onTap: () => setState(() => _selectedGender = 'Female'),
          ),
          const SizedBox(height: 12),
          FtOptionCard(
            title: 'Male',
            subtitle: 'Personalize training + nutrition',
            leading: _AvatarThumb(url: 'https://images.unsplash.com/photo-1552374196-c4e7ffc6e126?auto=format&fit=crop&w=200&q=80'),
            selected: _selectedGender == 'Male',
            onTap: () => setState(() => _selectedGender = 'Male'),
          ),
          const SizedBox(height: 12),
          FtOptionCard(
            title: 'Other',
            subtitle: 'You choose what fits you',
            leading: _AvatarThumb(url: 'https://images.unsplash.com/photo-1520975958225-857c4d4392b8?auto=format&fit=crop&w=200&q=80'),
            selected: _selectedGender == 'Other',
            onTap: () => setState(() => _selectedGender = 'Other'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _AvatarThumb extends StatelessWidget {
  const _AvatarThumb({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(url, width: 52, height: 52, fit: BoxFit.cover),
    );
  }
}
