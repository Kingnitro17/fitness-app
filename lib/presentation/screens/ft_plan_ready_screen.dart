import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/ft_theme_extension.dart';
import '../../core/theme/ft_theme_tokens.dart';
import '../../data/providers/auth_provider.dart';
import '../providers/onboarding_provider.dart';
import '../widgets/scale_tap.dart';

class FtPlanReadyScreen extends ConsumerStatefulWidget {
  const FtPlanReadyScreen({super.key});

  @override
  ConsumerState<FtPlanReadyScreen> createState() => _FtPlanReadyScreenState();
}

class _FtPlanReadyScreenState extends ConsumerState<FtPlanReadyScreen> {
  bool _rateShown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_rateShown) return;
    _rateShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _showRateDialog();
      if (!mounted) return;
      await _showSignUpSheet();
    });
  }

  Future<void> _showRateDialog() async {
    final t = context.ftTheme;
    int selected = 0;

    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Rate',
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, _, __) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 360,
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                    decoration: BoxDecoration(
                      color: t.card,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.20),
                          blurRadius: 35,
                          offset: const Offset(0, 16),
                        ),
                      ],
                      border: Border.all(color: t.text.withOpacity(0.08)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            gradient: t.primaryGradient,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: FtThemeTokens.aquaDepthEnd.withOpacity(0.35),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              'F',
                              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Enjoying Future Times?',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: t.textOnCard,
                                fontWeight: FontWeight.w900,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'If you enjoy using Future Times, please take a moment to rate us. Thank you for your support!',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: t.textOnCard.withOpacity(0.72),
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (i) {
                            final filled = i < selected;
                            return IconButton(
                              onPressed: () => setState(() => selected = i + 1),
                              icon: Icon(
                                filled ? Icons.star_rounded : Icons.star_border_rounded,
                                color: filled ? t.yellowButton : t.textOnCard.withOpacity(0.28),
                                size: 34,
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 4),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            selected == 0 ? 'Not now' : 'Done',
                            style: TextStyle(
                              color: t.textOnCard.withOpacity(0.70),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      transitionBuilder: (context, anim, _, child) {
        final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  Future<void> _showSignUpSheet() async {
    final t = context.ftTheme;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (context) {
        return _SignUpSheet(t: t);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final onboarding = ref.watch(onboardingProvider);
    final t = context.ftTheme;

    final gender = onboarding.gender.trim().toLowerCase();
    final isFemale = gender == 'female' || gender == 'woman' || gender == 'f';
    final figureAsset = isFemale ? 'assets/images/onboarding_female.png' : 'assets/images/onboarding_male.png';

    final name = (onboarding.name.trim().isEmpty ? 'You' : onboarding.name.trim());
    final goal = onboarding.goal.trim().isEmpty ? 'Your goal' : onboarding.goal.trim();
    final difficulty = onboarding.fitnessLevel.trim().isEmpty ? 'Your level' : onboarding.fitnessLevel.trim();
    final duration = onboarding.commitment.trim().isNotEmpty
        ? onboarding.commitment.trim()
        : (onboarding.trainingDays.isNotEmpty ? '${onboarding.trainingDays.length} days / week' : '12 weeks');

    final workoutsPerWeek = onboarding.trainingDays.isNotEmpty ? onboarding.trainingDays.length : 4;
    final workoutLength = onboarding.workoutLength.trim().isNotEmpty ? onboarding.workoutLength.trim() : '10–15';

    return Scaffold(
      backgroundColor: t.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
                child: Row(
                  children: [
                    _RoundIconButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () => context.pop(),
                    ),
                    const Spacer(),
                    _RoundIconButton(
                      icon: Icons.more_horiz_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                child: Center(
                  child: Text(
                    'Your plan is ready!',
                    style: GoogleFonts.poppins(
                      color: t.text,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
                child: Container(
                  decoration: BoxDecoration(
                    color: t.card,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 28,
                        offset: const Offset(0, 16),
                      ),
                    ],
                    border: Border.all(color: t.text.withOpacity(0.08)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  t.primaryGradient.colors.first.withOpacity(0.16),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Full Body\nGainer for\n$name',
                                      style: GoogleFonts.poppins(
                                        color: t.textOnCard,
                                        fontSize: 28,
                                        height: 1.05,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    _InfoRow(
                                      icon: Icons.gps_fixed_rounded,
                                      label: 'Goal',
                                      value: goal,
                                      t: t,
                                    ),
                                    const Divider(height: 24),
                                    _InfoRow(
                                      icon: Icons.calendar_month_rounded,
                                      label: 'Duration',
                                      value: duration,
                                      t: t,
                                    ),
                                    const Divider(height: 24),
                                    _InfoRow(
                                      icon: Icons.fitness_center_rounded,
                                      label: 'Difficulty',
                                      value: difficulty,
                                      t: t,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 128,
                                height: 220,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      top: -14,
                                      bottom: -14,
                                      child: Image.asset(
                                        figureAsset,
                                        fit: BoxFit.contain,
                                        alignment: Alignment.topCenter,
                                        filterQuality: FilterQuality.high,
                                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                                      ),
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
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: _MiniCard(
                        t: t,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              workoutLength,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: t.textOnCard,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Minutes per\nworkout',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: t.textOnCard.withOpacity(0.72),
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MiniCard(
                        t: t,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$workoutsPerWeek Workouts',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: t.textOnCard,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Per week',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: t.textOnCard.withOpacity(0.72),
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 10),
                            // Borrowed feel from TrainingDaysScreen: compact day chips + checkmarks.
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: List.generate(7, (i) {
                                final active = i < workoutsPerWeek;
                                final short = const ['S', 'M', 'T', 'W', 'T', 'F', 'S'][i];
                                return Container(
                                  width: 34,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: active ? t.primaryGradient.colors.last.withOpacity(0.16) : t.textOnCard.withOpacity(0.06),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: active ? t.primaryGradient.colors.last.withOpacity(0.55) : t.textOnCard.withOpacity(0.16),
                                      width: active ? 2 : 1,
                                    ),
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Text(
                                        short,
                                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                              color: t.textOnCard.withOpacity(active ? 0.92 : 0.55),
                                              fontWeight: FontWeight.w900,
                                            ),
                                      ),
                                      if (active)
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: Container(
                                            width: 16,
                                            height: 16,
                                            decoration: BoxDecoration(
                                              color: t.yellowButton,
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(0.14),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 6),
                                                ),
                                              ],
                                            ),
                                            child: Icon(Icons.check_rounded, size: 12, color: t.yellowButtonText),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Inside the plan',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: t.text,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 10),
                    _ChecklistItem(t: t, text: 'Workout guides'),
                    _ChecklistItem(t: t, text: 'Exercise videos'),
                    _ChecklistItem(t: t, text: 'Progress tracking'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
          child: ScaleTap(
            onTap: () async {
              await _showSignUpSheet();
            },
            child: Container(
              height: 58,
              decoration: BoxDecoration(
                color: t.yellowButton,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'Continue',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: t.yellowButtonText,
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value, required this.t});
  final IconData icon;
  final String label;
  final String value;
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: t.textOnCard.withOpacity(0.65)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: t.textOnCard.withOpacity(0.55), fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(value, style: TextStyle(color: t.textOnCard, fontWeight: FontWeight.w900)),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.t, required this.child});
  final FtTheme t;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
        border: Border.all(color: t.text.withOpacity(0.08)),
      ),
      child: child,
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  const _ChecklistItem({required this.t, required this.text});
  final FtTheme t;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: t.primaryGradient.colors.last.withOpacity(0.16),
              shape: BoxShape.circle,
              border: Border.all(color: t.primaryGradient.colors.last.withOpacity(0.35)),
            ),
            child: Icon(Icons.check_rounded, size: 16, color: t.primaryGradient.colors.last),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: t.text.withOpacity(0.88),
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return ScaleTap(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 18,
              offset: const Offset(0, 10),
            )
          ],
          border: Border.all(color: t.text.withOpacity(0.08)),
        ),
        child: Icon(icon, color: t.textOnCard.withOpacity(0.78), size: 20),
      ),
    );
  }
}

class _SignUpSheet extends ConsumerStatefulWidget {
  const _SignUpSheet({required this.t});
  final FtTheme t;

  @override
  ConsumerState<_SignUpSheet> createState() => _SignUpSheetState();
}

class _SignUpSheetState extends ConsumerState<_SignUpSheet> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signUpEmail() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.signUpWithEmail(_email.text.trim(), _password.text);
      if (!mounted) return;
      Navigator.of(context).pop();
      context.go('/home');
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _skip() {
    Navigator.of(context).pop();
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            decoration: BoxDecoration(
              color: t.card.withOpacity(0.95),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border.all(color: t.text.withOpacity(0.10)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: t.textOnCard.withOpacity(0.20),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'We’ll sync your profile across all your devices.',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: t.textOnCard,
                          fontWeight: FontWeight.w900,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _loading ? null : () {},
                      icon: const Icon(Icons.g_mobiledata_rounded),
                      label: const Text('Continue with Google'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Or sign up with email', style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.55),
                      hintText: 'Email',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: t.textOnCard.withOpacity(0.10))),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.55),
                      hintText: 'Password',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: t.textOnCard.withOpacity(0.10))),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _error!,
                      style: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _signUpEmail,
                      child: _loading
                          ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Sign up with email'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _skip,
                    child: Text('Skip for now', style: TextStyle(color: t.textOnCard.withOpacity(0.70), fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

