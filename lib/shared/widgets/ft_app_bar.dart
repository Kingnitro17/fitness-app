import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';

/// Future Times — Premium Glassmorphic App Bar
/// Usage:
///   Scaffold(
///     body: Column(
///       children: [
///         FTAppBar(title: 'Dashboard'),
///         Expanded(child: content),
///       ],
///     ),
///   )
class FTAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBack;

  const FTAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.showBack = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 72 + MediaQuery.of(context).padding.top,
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top,
            left: 16,
            right: 16,
          ),
          decoration: BoxDecoration(
            color: FTColors.navy.withOpacity(0.8),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
            border: Border(
              bottom: BorderSide(
                color: FTColors.blue.withOpacity(0.25),
                width: 1,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: FTColors.blue.withOpacity(0.15),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Leading
              if (showBack)
                _CircleIconBtn(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                )
              else if (leading != null)
                leading!
              else
                const SizedBox(width: 44),

              const SizedBox(width: 12),

              // Title
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: FTColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              // Actions
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}

/// Circular icon button used in app bar
class _CircleIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const _CircleIconBtn({
    required this.icon,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: FTColors.glassBlue(0.15),
          shape: BoxShape.circle,
          border: Border.all(
            color: FTColors.yellow.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        child: Icon(icon, color: color ?? FTColors.textPrimary, size: 20),
      ),
    );
  }
}

/// Circular icon button (public version for use in actions)
class FTCircleIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  final Color? borderColor;

  const FTCircleIconBtn({
    super.key,
    required this.icon,
    required this.onTap,
    this.color,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: FTColors.glassBlue(0.15),
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor ?? FTColors.yellow.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        child: Icon(icon, color: color ?? FTColors.textPrimary, size: 20),
      ),
    );
  }
}
