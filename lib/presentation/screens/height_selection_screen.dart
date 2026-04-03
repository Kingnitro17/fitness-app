import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/ft_colors.dart';
import '../providers/onboarding_provider.dart';

class HeightSelectionScreen extends ConsumerStatefulWidget {
  const HeightSelectionScreen({super.key});

  @override
  ConsumerState<HeightSelectionScreen> createState() => _HeightSelectionScreenState();
}

class _HeightSelectionScreenState extends ConsumerState<HeightSelectionScreen> {
  final TextEditingController _heightController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  int _unitIndex = 0; // 0 for cm, 1 for ft & in

  @override
  void initState() {
    super.initState();
    _heightController.addListener(() => setState(() {}));
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _heightController.dispose();
    _focusNode.dispose();
    super.dispose();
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
            backgroundColor: FTColors.navyBorder,
            valueColor: const AlwaysStoppedAnimation<Color>(FTColors.blue),
          ),
        ),
        Text(
          '$step',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final heightText = _heightController.text;
    final intHeight = int.tryParse(heightText) ?? 0;
    
    bool isValid = false;
    if (heightText.isNotEmpty) {
      if (_unitIndex == 0) {
        isValid = intHeight >= 50 && intHeight <= 300;
      } else {
        // rough estimate for ft&in typing without punctuation: e.g. 511 for 5'11"
        isValid = intHeight >= 30 && intHeight <= 800;
      }
    }

    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          // Background Glows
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
                // Top Nav
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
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
                      _buildProgressTracker(5, 15),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'How tall are you?',
                    style: GoogleFonts.poppins(
                      color: FTColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ),
                
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 120,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              if (heightText.isEmpty)
                                Text(
                                  '0',
                                  style: GoogleFonts.poppins(
                                    color: FTColors.textSecondary.withOpacity(0.3),
                                    fontSize: 100,
                                    height: 1,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              IntrinsicWidth(
                                child: TextField(
                                  controller: _heightController,
                                  focusNode: _focusNode,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(3),
                                  ],
                                  textAlign: TextAlign.center,
                                  cursorColor: FTColors.blue,
                                  cursorWidth: 3,
                                  cursorHeight: 90,
                                  style: GoogleFonts.poppins(
                                    color: FTColors.textPrimary,
                                    fontSize: 100,
                                    height: 1,
                                    fontWeight: FontWeight.w800,
                                    shadows: isValid ? [
                                      Shadow(
                                        color: FTColors.blue.withOpacity(0.5),
                                        blurRadius: 30,
                                      )
                                    ] : [],
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Unit Toggle (cm / ft & in)
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: FTColors.navyCard,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: FTColors.navyBorder),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildUnitTab(0, "cm"),
                              _buildUnitTab(1, "ft & in"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Continue Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: isValid ? FTColors.blueGradient : null,
                      color: isValid ? null : FTColors.navyCard,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: isValid ? [
                        BoxShadow(
                          color: FTColors.blue.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        )
                      ] : [],
                    ),
                    child: ElevatedButton(
                      onPressed: isValid ? () {
                         ref.read(onboardingProvider.notifier).setHeight(intHeight);
                         context.go('/goal-selection');
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        disabledForegroundColor: FTColors.textSecondary,
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.poppins(
                          color: isValid ? Colors.white : FTColors.textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitTab(int index, String label) {
    final isSelected = _unitIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _unitIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.black : FTColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
