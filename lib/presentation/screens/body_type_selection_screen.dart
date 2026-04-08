import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';

class BodyTypeSelectionScreen extends ConsumerStatefulWidget {
  const BodyTypeSelectionScreen({super.key});

  @override
  ConsumerState<BodyTypeSelectionScreen> createState() => _BodyTypeSelectionScreenState();
}

class _BodyTypeSelectionScreenState extends ConsumerState<BodyTypeSelectionScreen> {
  String? _selectedBodyType;

  @override
  Widget build(BuildContext context) {
    final gender = ref.watch(onboardingProvider).gender;
    final isFemale = gender.toLowerCase() == 'female';

    return FtOnboardingScaffold(
      step: 5,
      totalSteps: 21,
      title: "What's your body type?",
      subtitle: 'This helps tailor training and calories.',
      primaryEnabled: _selectedBodyType != null,
      onPrimaryPressed: _selectedBodyType == null
          ? null
          : () {
              ref.read(onboardingProvider.notifier).setBodyType(_selectedBodyType!);
              context.push('/focus-area');
            },
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
        children: [
          FtOptionCard(
            title: 'Ectomorph',
            subtitle: 'Lean • Hard to gain weight',
            leading: _HeroThumb(
              url: isFemale
                  ? 'https://images.unsplash.com/photo-1518310383802-640c2de311b2?auto=format&fit=crop&w=240&q=80'
                  : 'https://images.unsplash.com/photo-1541535650810-10d26f5c2ab3?auto=format&fit=crop&w=240&q=80',
            ),
            selected: _selectedBodyType == 'ectomorph',
            onTap: () => setState(() => _selectedBodyType = 'ectomorph'),
          ),
          const SizedBox(height: 12),
          FtOptionCard(
            title: 'Mesomorph',
            subtitle: 'Athletic • Gains muscle easily',
            leading: _HeroThumb(
              url: isFemale
                  ? 'https://images.unsplash.com/photo-1526401485004-2aa6d7c8b1b0?auto=format&fit=crop&w=240&q=80'
                  : 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=240&q=80',
            ),
            selected: _selectedBodyType == 'mesomorph',
            onTap: () => setState(() => _selectedBodyType = 'mesomorph'),
          ),
          const SizedBox(height: 12),
          FtOptionCard(
            title: 'Endomorph',
            subtitle: 'Stronger build • Easier to store fat',
            leading: _HeroThumb(
              url: isFemale
                  ? 'https://images.unsplash.com/photo-1517964603305-11c0f6f66012?auto=format&fit=crop&w=240&q=80'
                  : 'https://images.unsplash.com/photo-1526402466926-1dc0bba036d2?auto=format&fit=crop&w=240&q=80',
            ),
            selected: _selectedBodyType == 'endomorph',
            onTap: () => setState(() => _selectedBodyType = 'endomorph'),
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
