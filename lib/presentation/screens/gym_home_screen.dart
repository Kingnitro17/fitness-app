import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math' as math;

import '../../core/theme/gym_theme.dart';
import '../widgets/gym_sections.dart';

/// Main Home Screen combining all sections
class GymHomeScreen extends StatefulWidget {
  const GymHomeScreen({super.key});

  @override
  State<GymHomeScreen> createState() => _GymHomeScreenState();
}

class _GymHomeScreenState extends State<GymHomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // App Bar
              SliverAppBar(
                floating: true,
                pinned: true,
                expandedHeight: 80,
                backgroundColor: isDark 
                  ? GymColors.darkBgPrimary.withValues(alpha: 0.95)
                  : GymColors.bgPrimary.withValues(alpha: 0.95),
                flexibleSpace: FlexibleSpaceBar(
                  title: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: GymColors.primaryGradient,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          color: GymColors.dark,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'FUTURE TIMES',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark 
                            ? GymColors.darkTextPrimary 
                            : GymColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  centerTitle: false,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.brightness_6),
                    onPressed: () {
                      // Toggle theme
                    },
                  ),
                  const SizedBox(width: 8),
                ],
              ),

              // Hero Section
              SliverToBoxAdapter(
                child: HeroSection(),
              ),

              // About Section
              SliverToBoxAdapter(
                child: AboutSection(),
              ),

              // Team Section
              SliverToBoxAdapter(
                child: TeamSection(isDark: isDark),
              ),

              // Membership Section
              SliverToBoxAdapter(
                child: MembershipSection(),
              ),

              // Testimonials Section
              SliverToBoxAdapter(
                child: TestimonialsSection(isDark: isDark),
              ),

              // CTA Section
              SliverToBoxAdapter(
                child: CTASection(isDark: isDark),
              ),

              // Footer
              SliverToBoxAdapter(
                child: FooterSection(isDark: isDark),
              ),
            ],
          ),

          // WhatsApp Floating Button
          WhatsAppButton(),
        ],
      ),
    );
  }
}

/// Team Section
class TeamSection extends StatelessWidget {
  final bool isDark;

  const TeamSection({super.key, required this.isDark});

  final List<Map<String, String>> teamMembers = const [
    {
      'name': 'John Smith',
      'role': 'Head Trainer',
      'image': 'https://randomuser.me/api/portraits/men/1.jpg',
    },
    {
      'name': 'Sarah Johnson',
      'role': 'Yoga Instructor',
      'image': 'https://randomuser.me/api/portraits/women/2.jpg',
    },
    {
      'name': 'Mike Chen',
      'role': 'Strength Coach',
      'image': 'https://randomuser.me/api/portraits/men/3.jpg',
    },
    {
      'name': 'Emma Davis',
      'role': 'Nutritionist',
      'image': 'https://randomuser.me/api/portraits/women/4.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text(
              'Meet Our Team',
              style: GoogleFonts.poppins(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: isDark 
                  ? GymColors.darkTextPrimary 
                  : GymColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Expert trainers dedicated to your success',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: isDark 
                  ? GymColors.darkTextSecondary 
                  : GymColors.textSecondary,
              ),
            ),
            const SizedBox(height: 60),

            // Team Grid
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: teamMembers.map((member) => _buildTeamCard(member)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard(Map<String, String> member) {
    return MouseRegion(
      onEnter: (_) {},
      onExit: (_) {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 260,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
          border: Border.all(
            color: isDark 
              ? GymColors.darkBorderLight 
              : GymColors.borderLight,
          ),
          boxShadow: GymShadows.cardShadow,
        ),
        child: Column(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: GymColors.blue,
                  width: 3,
                ),
                image: DecorationImage(
                  image: NetworkImage(member['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              member['name']!,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark 
                  ? GymColors.darkTextPrimary 
                  : GymColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              member['role']!,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: GymColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.facebook),
                const SizedBox(width: 12),
                _buildSocialIcon(Icons.camera_alt),
                const SizedBox(width: 12),
                _buildSocialIcon(Icons.linked_camera),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: isDark 
          ? GymColors.darkBgSecondary 
          : GymColors.bgSecondary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 18,
        color: isDark 
          ? GymColors.darkTextSecondary 
          : GymColors.textSecondary,
      ),
    );
  }
}

/// Testimonials Section with Carousel
class TestimonialsSection extends StatelessWidget {
  final bool isDark;

  const TestimonialsSection({super.key, required this.isDark});

  final List<Map<String, dynamic>> testimonials = const [
    {
      'text': 'Future Times Gym completely transformed my life. The trainers are amazing and the facilities are top-notch!',
      'author': 'Michael Brown',
      'role': 'Member since 2022',
      'rating': 5,
    },
    {
      'text': 'Best gym in town! The 24/7 access is perfect for my schedule. I\'ve never felt more motivated.',
      'author': 'Jennifer Lee',
      'role': 'Member since 2023',
      'rating': 5,
    },
    {
      'text': 'The personal training sessions have helped me achieve results I never thought possible. Highly recommend!',
      'author': 'David Wilson',
      'role': 'Member since 2021',
      'rating': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text(
              'What Our Members Say',
              style: GoogleFonts.poppins(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: isDark 
                  ? GymColors.darkTextPrimary 
                  : GymColors.textPrimary,
              ),
            ),
            const SizedBox(height: 60),

            // Testimonial Carousel
            CarouselSlider(
              options: CarouselOptions(
                height: 350,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                viewportFraction: 0.8,
              ),
              items: testimonials.map((testimonial) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: isDark 
                      ? GymColors.darkBgSecondary 
                      : GymColors.bgSecondary,
                    borderRadius: BorderRadius.circular(GymRadius.radiusMd),
                    boxShadow: GymShadows.cardShadow,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.format_quote,
                        size: 48,
                        color: GymColors.primary.withValues(alpha: 0.5),
                      ),
                      const SizedBox(height: 20),
                      // Stars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          testimonial['rating'] as int,
                          (index) => const Icon(
                            Icons.star,
                            color: GymColors.primary,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        testimonial['text']!,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        testimonial['author']!,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark 
                            ? GymColors.darkTextPrimary 
                            : GymColors.textPrimary,
                        ),
                      ),
                      Text(
                        testimonial['role']!,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

/// CTA Section
class CTASection extends StatelessWidget {
  final bool isDark;

  const CTASection({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            GymColors.primary.withValues(alpha: 0.9),
            GymColors.secondary.withValues(alpha: 0.9),
          ],
        ),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 800),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ready to Start Your Journey?',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: GymColors.dark,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Join thousands of members who have transformed their lives with Future Times Gym',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: GymColors.dark.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: GymColors.dark,
                foregroundColor: GymColors.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 48, 
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(GymRadius.radiusFull),
                ),
              ),
              child: Text(
                'Get Started Today',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Footer Section
class FooterSection extends StatelessWidget {
  final bool isDark;

  const FooterSection({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
      color: GymColors.dark,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.facebook),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.camera_alt),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.video_library),
                const SizedBox(width: 20),
                _buildSocialIcon(Icons.music_note),
              ],
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 40,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _buildFooterLink('About'),
                _buildFooterLink('Contact'),
                _buildFooterLink('Privacy'),
                _buildFooterLink('Terms'),
                _buildFooterLink('Careers'),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              '© 2026 Future Times Gym. All rights reserved.',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 24,
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.8),
        ),
      ),
    );
  }
}
