import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/ft_theme_extension.dart';
import 'scale_tap.dart';

class FtOnboardingScaffold extends StatelessWidget {
  const FtOnboardingScaffold({
    super.key,
    required this.step,
    required this.totalSteps,
    required this.title,
    this.subtitle,
    required this.child,
    this.primaryButtonLabel = 'Continue',
    required this.onPrimaryPressed,
    this.primaryEnabled = true,
    this.showBack = true,
    this.onBack,
    this.footer,
  });

  final int step;
  final int totalSteps;
  final String title;
  final String? subtitle;
  final Widget child;

  final String primaryButtonLabel;
  final VoidCallback? onPrimaryPressed;
  final bool primaryEnabled;

  final bool showBack;
  final VoidCallback? onBack;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Scaffold(
      backgroundColor: t.background,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: _FtAmbientBackground(t: t)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (showBack)
                        _IconBubble(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: onBack ?? () => context.pop(),
                        )
                      else
                        const SizedBox(width: 44),
                      FtStepIndicator(step: step, total: totalSteps),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (subtitle != null) ...[
                        Text(
                          subtitle!,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: t.text.withOpacity(0.70),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: t.text.withOpacity(0.92),
                              fontWeight: FontWeight.w900,
                              height: 1.08,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(child: child),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
                  child: FtPrimaryCtaButton(
                    label: primaryButtonLabel,
                    enabled: primaryEnabled,
                    onTap: onPrimaryPressed,
                  ),
                ),
                if (footer != null) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                    child: footer!,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FtStepIndicator extends StatelessWidget {
  const FtStepIndicator({super.key, required this.step, required this.total});
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: t.card.withOpacity(0.80),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: t.text.withOpacity(0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              value: step / total,
              strokeWidth: 2.6,
              backgroundColor: t.text.withOpacity(0.10),
              valueColor: AlwaysStoppedAnimation<Color>(t.yellowButton),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '$step/$total',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: t.text.withOpacity(0.86),
                  fontWeight: FontWeight.w900,
                ),
          ),
        ],
      ),
    );
  }
}

class FtPrimaryCtaButton extends StatelessWidget {
  const FtPrimaryCtaButton({
    super.key,
    required this.label,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: t.yellowButton,
          foregroundColor: t.yellowButtonText,
          disabledBackgroundColor: t.card.withOpacity(0.70),
          disabledForegroundColor: t.text.withOpacity(0.55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          textStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        child: Text(label),
      ),
    );
  }
}

class FtOptionCard extends StatelessWidget {
  const FtOptionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.ftTheme;
    return ScaleTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? t.yellowButton : t.text.withOpacity(0.08), width: selected ? 2 : 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(selected ? 0.12 : 0.08),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: t.textOnCard,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: t.textOnCard.withOpacity(0.72),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
            if (trailing == null)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: selected ? t.yellowButton : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: selected ? t.yellowButton : t.textOnCard.withOpacity(0.30),
                    width: 2,
                  ),
                ),
                child: selected ? Icon(Icons.check_rounded, color: t.yellowButtonText, size: 16) : null,
              ),
          ],
        ),
      ),
    );
  }
}

class _IconBubble extends StatelessWidget {
  const _IconBubble({required this.icon, required this.onTap});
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
          color: t.card.withOpacity(0.80),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: t.text.withOpacity(0.10)),
        ),
        child: Icon(icon, color: t.text.withOpacity(0.85), size: 20),
      ),
    );
  }
}

class _FtAmbientBackground extends StatelessWidget {
  const _FtAmbientBackground({required this.t});
  final FtTheme t;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -120,
          right: -120,
          child: _orb(color: t.primaryGradient.colors.last, opacity: 0.14, size: 320),
        ),
        Positioned(
          bottom: 180,
          left: -120,
          child: _orb(color: t.yellowButton, opacity: 0.10, size: 300),
        ),
      ],
    );
  }

  Widget _orb({required Color color, required double opacity, required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(opacity),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

