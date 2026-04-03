import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class NameSelectionScreen extends ConsumerStatefulWidget {
  const NameSelectionScreen({super.key});

  @override
  ConsumerState<NameSelectionScreen> createState() => _NameSelectionScreenState();
}

class _NameSelectionScreenState extends ConsumerState<NameSelectionScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _isUpperCase = true;
  String _typedName = '';

  // QWERTY layout
  final List<List<String>> _keyboardRows = [
    ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
    ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
    ['Z', 'X', 'C', 'V', 'B', 'N', 'M'],
  ];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _onKeyTap(String key) {
    setState(() {
      _typedName += _isUpperCase ? key : key.toLowerCase();
      _nameController.text = _typedName;
    });
  }

  void _onBackspace() {
    if (_typedName.isNotEmpty) {
      setState(() {
        _typedName = _typedName.substring(0, _typedName.length - 1);
        _nameController.text = _typedName;
      });
    }
  }

  void _onSpace() {
    setState(() {
      _typedName += ' ';
      _nameController.text = _typedName;
    });
  }

  void _toggleCase() {
    setState(() {
      _isUpperCase = !_isUpperCase;
    });
  }

  void _clearAll() {
    setState(() {
      _typedName = '';
      _nameController.text = '';
    });
  }

  Widget _buildProgressTracker(int step, int total) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            value: step / total,
            strokeWidth: 3,
            backgroundColor: FTColors.navyBorder.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(FTColors.blue),
          ),
        ),
      ],
    );
  }

  Widget _buildKey(String key) {
    final displayKey = _isUpperCase ? key : key.toLowerCase();
    return GestureDetector(
      onTap: () => _onKeyTap(key),
      child: Container(
        width: 32,
        height: 42,
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        decoration: BoxDecoration(
          color: FTColors.navyCard,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: FTColors.navyBorder,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            displayKey,
            style: GoogleFonts.poppins(
              color: FTColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpecialKey({
    required IconData icon,
    required VoidCallback onTap,
    double width = 48,
    Color? backgroundColor,
    Color? iconColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 42,
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        decoration: BoxDecoration(
          color: backgroundColor ?? FTColors.navyCard,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: FTColors.navyBorder,
            width: 1,
          ),
        ),
        child: Center(
          child: Icon(
            icon,
            color: iconColor ?? FTColors.textSecondary,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildKeyboard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: FTColors.navy.withOpacity(0.8),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 1
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _keyboardRows[0].map((key) => _buildKey(key)).toList(),
          ),
          // Row 2
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _keyboardRows[1].map((key) => _buildKey(key)).toList(),
          ),
          // Row 3 with Shift
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSpecialKey(
                icon: _isUpperCase ? Icons.arrow_upward : Icons.arrow_downward,
                onTap: _toggleCase,
                backgroundColor: _isUpperCase ? FTColors.blue.withOpacity(0.3) : null,
                iconColor: _isUpperCase ? FTColors.blue : null,
              ),
              ..._keyboardRows[2].map((key) => _buildKey(key)).toList(),
              _buildSpecialKey(
                icon: Icons.backspace,
                onTap: _onBackspace,
              ),
            ],
          ),
          // Row 4 - Space and Clear
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSpecialKey(
                icon: Icons.delete_sweep,
                onTap: _clearAll,
                width: 60,
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _onSpace,
                child: Container(
                  width: 180,
                  height: 42,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: FTColors.navyCard,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: FTColors.navyBorder,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'space',
                      style: GoogleFonts.poppins(
                        color: FTColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildSpecialKey(
                icon: Icons.check,
                onTap: () {
                  if (_typedName.trim().isNotEmpty) {
                    ref.read(onboardingProvider.notifier).setName(_typedName.trim());
                    context.push('/gender-selection');
                  }
                },
                width: 60,
                backgroundColor: _typedName.trim().isNotEmpty ? FTColors.blue.withOpacity(0.3) : null,
                iconColor: _typedName.trim().isNotEmpty ? FTColors.blue : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          Positioned(
            top: -100, right: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [FTColors.blue.withOpacity(0.15), Colors.transparent],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/landing');
                          }
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: FTColors.glassNavy(0.5),
                            shape: BoxShape.circle,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(left: 6.0),
                            child: Icon(Icons.arrow_back_ios, color: FTColors.textPrimary, size: 20),
                          ),
                        ),
                      ),
                      _buildProgressTracker(1, 15),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'What should we call you?',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Name display
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: TextField(
                    controller: _nameController,
                    readOnly: true,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                    decoration: InputDecoration(
                      hintText: 'First name',
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.white24,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),

                // Blue underline
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60),
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          FTColors.blue.withOpacity(0.3),
                          FTColors.blue,
                          FTColors.blue.withOpacity(0.3),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                const Spacer(),
                
                // On-screen keyboard
                _buildKeyboard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
