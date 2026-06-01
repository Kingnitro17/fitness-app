import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/theme/ft_theme_extension.dart';

class LoadingProgressScreen extends StatefulWidget {
  const LoadingProgressScreen({super.key});

  @override
  State<LoadingProgressScreen> createState() => _LoadingProgressScreenState();
}

class _LoadingProgressScreenState extends State<LoadingProgressScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.go('/plan-ready');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final sweep = _controller.value * 6.28318;
                      return ShaderMask(
                        shaderCallback: (rect) {
                          return t.primaryGradient.createShader(rect);
                        },
                        child: Transform.rotate(
                          angle: sweep,
                          child: CircularProgressIndicator(
                            strokeWidth: 8,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                            backgroundColor: Colors.white.withOpacity(0.12),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 28),
                Shimmer.fromColors(
                  baseColor: t.text.withOpacity(0.65),
                  highlightColor: t.text.withOpacity(0.98),
                  child: Text(
                    'Loading your personalised plan...',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.2,
                          color: t.text,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Dialing in workouts, recovery, and momentum.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: t.text.withOpacity(0.72),
                        fontWeight: FontWeight.w600,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

