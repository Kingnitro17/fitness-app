import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/ft_onboarding_layout.dart';
import '../../core/theme/ft_theme_extension.dart';

class AgeSelectionScreen extends ConsumerStatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  ConsumerState<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends ConsumerState<AgeSelectionScreen> {
  final TextEditingController _ageController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Rebuild when text changes to validate
    _ageController.addListener(() => setState(() {}));
    
    // Auto-focus keyboard after transition
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    final ageText = _ageController.text;
    final intAge = int.tryParse(ageText) ?? 0;
    final isValid = ageText.isNotEmpty && intAge >= 10 && intAge <= 99;

    return FtOnboardingScaffold(
      step: 2,
      totalSteps: 21,
      title: 'How old are you?',
      primaryEnabled: isValid,
      onPrimaryPressed: isValid
          ? () {
              ref.read(onboardingProvider.notifier).setAge(intAge);
              context.go('/height-selection');
            }
          : null,
      child: Center(
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: t.text.withOpacity(0.08)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 22,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'years',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: t.textOnCard.withOpacity(0.72),
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _ageController,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: t.textOnCard,
                      fontWeight: FontWeight.w900,
                    ),
                decoration: InputDecoration(
                  hintText: '18',
                  hintStyle: TextStyle(color: t.textOnCard.withOpacity(0.35), fontWeight: FontWeight.w900),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                isValid ? 'Looks good' : 'Enter 10–99',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isValid ? t.yellowButtonText : t.textOnCard.withOpacity(0.65),
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
