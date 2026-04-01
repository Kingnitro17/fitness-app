import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/onboarding/progress_bar.dart';

class FocusAreaPage extends StatefulWidget {
  const FocusAreaPage({super.key});

  @override
  State<FocusAreaPage> createState() => _FocusAreaPageState();
}

class _FocusAreaPageState extends State<FocusAreaPage> {
  final Set<String> _selectedAreas = {};

  final List<Map<String, String>> _areas = [
    {'id': 'full_body', 'name': 'Full Body'},
    {'id': 'arm', 'name': 'Arm'},
    {'id': 'chest', 'name': 'Chest'},
    {'id': 'abs', 'name': 'Abs'},
    {'id': 'shoulder', 'name': 'Shoulder / Back'},
    {'id': 'leg', 'name': 'Leg'},
    {'id': 'butt', 'name': 'Butt'},
  ];

  void _toggleArea(String id) {
    setState(() {
      if (id == 'full_body') {
        if (_selectedAreas.contains('full_body')) {
          _selectedAreas.clear();
        } else {
          _selectedAreas.clear();
          _selectedAreas.add('full_body');
        }
      } else {
        _selectedAreas.remove('full_body');
        if (_selectedAreas.contains(id)) {
          _selectedAreas.remove(id);
        } else {
          _selectedAreas.add(id);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Stack(
        children: [
          // Background accents
          Positioned(
            top: 100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blueAccent.withValues(alpha: 0.05),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blueAccent.withValues(alpha: 0.05),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Progress indicator
                  OnboardingProgressBar(
                    currentStep: 2,
                    totalSteps: 5,
                  ),
                  const SizedBox(height: 40),
                  Text(
                    "Select the areas you want to focus on",
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "You can select multiple areas.",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  Expanded(
                    child: Stack(
                      children: [
                        // Body Illustration Placeholder (Center)
                        Center(
                          child: Opacity(
                            opacity: 0.3,
                            child: Image.asset(
                              'assets/images/male.png',
                              height: 400,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        
                        ListView.separated(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          itemCount: _areas.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final area = _areas[index];
                            final isSelected = _selectedAreas.contains(area['id']);
                            return _FocusAreaCard(
                              name: area['name']!,
                              isSelected: isSelected,
                              onTap: () => _toggleArea(area['id']!),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24.0, top: 16),
                    child: Row(
                      children: [
                        // Previous Button - Independent operation
                        SizedBox(
                          width: 56,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              context.pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withValues(alpha: 0.08),
                              foregroundColor: Colors.white.withValues(alpha: 0.7),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.1),
                                width: 1,
                              ),
                            ),
                            child: const Icon(Icons.arrow_back_ios_rounded, size: 20),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Next Button
                        Expanded(
                          child: SizedBox(
                            height: 64,
                            child: ElevatedButton(
                              onPressed: _selectedAreas.isNotEmpty 
                                  ? () => context.go('/height-selection')
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.black,
                                disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
                                disabledForegroundColor: Colors.white.withValues(alpha: 0.2),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                "NEXT",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 2.0,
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
            ),
          ),
        ],
      ),
    );
  }
}

class _FocusAreaCard extends StatelessWidget {
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const _FocusAreaCard({
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.blueAccent.withValues(alpha: 0.15) 
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? AppColors.blueAccent.withValues(alpha: 0.5) 
                : Colors.white.withValues(alpha: 0.08),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : Colors.white70,
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.blueAccent, size: 24),
          ],
        ),
      ),
    );
  }
}
