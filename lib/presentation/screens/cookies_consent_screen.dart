import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';
import '../widgets/scale_tap.dart';

class CookiesConsentScreen extends StatelessWidget {
  const CookiesConsentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      backgroundColor: t.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    t.primaryGradient.colors.first.withOpacity(0.18),
                    t.background,
                    t.background,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      ScaleTap(
                        onTap: () => context.pop(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: t.card.withOpacity(0.72),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: t.text.withOpacity(0.10)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 18,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Icon(Icons.close_rounded, color: t.textOnCard.withOpacity(0.75)),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                        decoration: BoxDecoration(
                          color: t.card.withOpacity(0.86),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: t.text.withOpacity(0.10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 30,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cookies & privacy',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: t.textOnCard,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'We use cookies and similar technologies to improve performance, personalize your plan, and keep Future Bot helpful.\n\nYou can change this later in Settings.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: t.textOnCard.withOpacity(0.72),
                                    fontWeight: FontWeight.w600,
                                    height: 1.45,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ScaleTap(
                                    onTap: () => context.go('/gender-selection'),
                                    child: Container(
                                      height: 56,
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
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

