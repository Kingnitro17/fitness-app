import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_tokens.dart';
import '../../core/theme/theme_controller.dart';
import '../widgets/scale_tap.dart';

enum _ThemePick { light, dark }

class ThemeSelectionScreen extends ConsumerStatefulWidget {
  const ThemeSelectionScreen({super.key});

  @override
  ConsumerState<ThemeSelectionScreen> createState() => _ThemeSelectionScreenState();
}

class _ThemeSelectionScreenState extends ConsumerState<ThemeSelectionScreen> with SingleTickerProviderStateMixin {
  _ThemePick? _selected;
  bool _holdStage = false;
  bool _filling = false;
  late final AnimationController _holdCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  late final Animation<double> _holdProgress = CurvedAnimation(
    parent: _holdCtrl,
    curve: Curves.easeInOutCubic,
  );

  LinearGradient get _lightGradient => FtThemeTokens.aquaDepth;
  LinearGradient get _darkGradient => FtThemeTokens.aquaDepthReverse;

  Future<void> _confirmAndContinue() async {
    if (_filling) return;
    setState(() => _filling = true);
    await ref
        .read(themeControllerProvider.notifier)
        .setThemeMode(_selected == _ThemePick.light ? ThemeMode.light : ThemeMode.dark);
    // Spec: smooth fill 300ms, then navigate.
    await Future<void>.delayed(const Duration(milliseconds: 320));
    if (!mounted) return;
    context.go('/loading');
  }

  @override
  void dispose() {
    _holdCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lightBg = const Color(0xFF2EC4B6);
    final darkBg = const Color(0xFF222222);

    final pick = _selected ?? _ThemePick.dark;
    final bgGradient = pick == _ThemePick.light ? _lightGradient : _darkGradient;
    final bgColor = pick == _ThemePick.light ? lightBg : darkBg;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Stage A: selection (two circles left/right) + small centered presenter image.
            AnimatedOpacity(
              duration: const Duration(milliseconds: 250),
              opacity: _holdStage ? 0 : 1,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: bgColor,
                        gradient: LinearGradient(
                          colors: [
                            bgGradient.colors.first.withOpacity(0.35),
                            bgColor,
                            bgGradient.colors.last.withOpacity(0.18),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                  // reduce size + centralise
                  Center(
                    child: IgnorePointer(
                      child: FractionallySizedBox(
                        widthFactor: 0.72,
                        child: Image.asset(
                          'assets/images/present_theme.png',
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.15),
                            Colors.black.withOpacity(0.55),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Stage B: hold stage (like your screenshot 3/4), no image.
            AnimatedOpacity(
              duration: const Duration(milliseconds: 250),
              opacity: _holdStage ? 1 : 0,
              child: Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: bgColor,
                    gradient: LinearGradient(
                      colors: [
                        bgGradient.colors.first.withOpacity(0.35),
                        bgColor,
                        bgGradient.colors.last.withOpacity(0.18),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),

            // Fill animation (spec: 300ms).
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: _filling ? 1 : 0,
              child: Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: _filling ? 1 : 0),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  builder: (context, v, _) {
                    return ShaderMask(
                      shaderCallback: (r) => bgGradient.createShader(r),
                      child: Opacity(
                        opacity: v,
                        child: Container(color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      ScaleTap(
                        onTap: () => context.pop(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.14),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white.withOpacity(0.18)),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Choose theme',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white.withOpacity(0.92),
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 44),
                    ],
                  ),
                  const Spacer(),

                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 260),
                    crossFadeState: _holdStage ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                    firstChild: _PickStage(
                      onPickLight: () => setState(() {
                        _selected = _ThemePick.light;
                        _holdStage = true;
                      }),
                      onPickDark: () => setState(() {
                        _selected = _ThemePick.dark;
                        _holdStage = true;
                      }),
                    ),
                    secondChild: _HoldStage(
                      circleColor: pick == _ThemePick.light ? lightBg : darkBg,
                      label: pick == _ThemePick.light ? 'Light theme' : 'Dark theme',
                      progress: _holdProgress,
                      filling: _filling,
                      onHoldStart: () => _holdCtrl.forward(from: 0),
                      onHoldCancel: () => _holdCtrl.stop(),
                      onHoldComplete: _confirmAndContinue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeCircle extends StatelessWidget {
  const _ThemeCircle({
    required this.gradient,
    required this.selected,
    required this.onTap,
  });

  final LinearGradient gradient;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ScaleTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: selected ? 88 : 72,
        height: selected ? 88 : 72,
        decoration: BoxDecoration(
          gradient: gradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: gradient.colors.last.withOpacity(selected ? 0.42 : 0.22),
              blurRadius: selected ? 30 : 18,
              offset: const Offset(0, 14),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(selected ? 0.55 : 0.25),
            width: selected ? 2.5 : 1.5,
          ),
        ),
      ),
    );
  }
}

class _PickStage extends StatelessWidget {
  const _PickStage({required this.onPickLight, required this.onPickDark});
  final VoidCallback onPickLight;
  final VoidCallback onPickDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        height: 150,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 10,
              child: ScaleTap(
                onTap: onPickLight,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2EC4B6),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF22D3EE).withOpacity(0.35),
                        blurRadius: 28,
                        offset: const Offset(0, 16),
                      ),
                    ],
                    border: Border.all(color: Colors.white.withOpacity(0.55), width: 2.5),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 10,
              child: ScaleTap(
                onTap: onPickDark,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 28,
                        offset: const Offset(0, 16),
                      ),
                    ],
                    border: Border.all(color: Colors.white.withOpacity(0.35), width: 2.0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HoldStage extends StatelessWidget {
  const _HoldStage({
    required this.circleColor,
    required this.label,
    required this.progress,
    required this.filling,
    required this.onHoldStart,
    required this.onHoldCancel,
    required this.onHoldComplete,
  });

  final Color circleColor;
  final String label;
  final Animation<double> progress;
  final bool filling;
  final VoidCallback onHoldStart;
  final VoidCallback onHoldCancel;
  final Future<void> Function() onHoldComplete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Tap and hold the button to continue.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.78),
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onLongPressStart: (_) => onHoldStart(),
            onLongPressEnd: (_) => onHoldCancel(),
            onLongPressCancel: onHoldCancel,
            onLongPress: filling ? null : () async => onHoldComplete(),
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, _) {
                final p = (progress.value).clamp(0.0, 1.0).toDouble();
                return Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: circleColor,
                    boxShadow: [
                      BoxShadow(
                        color: circleColor.withOpacity((0.55 * (0.4 + p)).toDouble()),
                        blurRadius: (60 * (0.6 + p)).toDouble(),
                        spreadRadius: (4 * p).toDouble(),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 210,
                        height: 210,
                        child: CircularProgressIndicator(
                          value: p == 0 ? null : p,
                          strokeWidth: 6,
                          backgroundColor: Colors.white.withOpacity(0.18),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white.withOpacity(0.95),
                          ),
                        ),
                      ),
                      Text(
                        label,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              color: FtThemeTokens.yellowButton,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.22),
                  blurRadius: 28,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Center(
              child: Text(
                'Hold',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: FtThemeTokens.yellowButtonText,
                      fontWeight: FontWeight.w900,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

