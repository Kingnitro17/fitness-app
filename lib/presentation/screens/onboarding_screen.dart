import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/glass_container.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/gym.jpg',
      'title': 'ULTIMATE\nPERFORMANCE',
      'subtitle': 'Push your limits with world-class facilities and expert guidance.',
    },
    {
      'image': 'assets/images/yoga.jpg',
      'title': 'MIND & BODY\nSYNERGY',
      'subtitle': 'Find your balance with guided wellness and recovery sessions.',
    },
    {
      'image': 'assets/images/strength-and-conditioning.jpg',
      'title': 'ELEVATE\nYOUR GRIND',
      'subtitle': 'Personalized AI plans to ensure you hit every goal, every time.',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Images PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                   Image.asset(
                    _pages[index]['image']!,
                    fit: BoxFit.cover,
                  ),
                  // Dark overlay gradient for readability
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          Colors.black.withValues(alpha: 0.8),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // Content Box
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Column(
              children: [
                GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                  isAdvanced: true,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _pages[_currentPage]['title']!,
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              color: Colors.white,
                              height: 1.1,
                              shadows: [
                                const Shadow(
                                  blurRadius: 10.0,
                                  color: Colors.black45,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _pages[_currentPage]['subtitle']!,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white70,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      
                      // Progress Dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            height: 8,
                            width: _currentPage == index ? 26 : 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index ? AppColors.blueAccent : Colors.white38,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Action Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _pages.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeIn,
                          );
                        } else {
                          // Cookie consent (pre-onboarding step), then onboarding flow begins.
                          context.go('/cookies');
                        }
                      },
                      child: Text(
                        _currentPage == _pages.length - 1 ? 'GET STARTED' : 'NEXT',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
                
                if (_currentPage < _pages.length - 1) ...[
                  const SizedBox(height: 15),
                  TextButton(
                    onPressed: () => context.go('/cookies'),
                    child: const Text(
                      'SKIP',
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}
