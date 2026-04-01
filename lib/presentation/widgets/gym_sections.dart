import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math' as math;
import '../../core/theme/gym_theme.dart';

/// Hero Section with typewriter text and animated background
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> with TickerProviderStateMixin {
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height * 0.9,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
            ? [GymColors.darkBgPrimary, GymColors.darkBgSecondary]
            : [GymColors.bgPrimary, GymColors.bgSecondary],
        ),
      ),
      child: Stack(
        children: [
          // Floating background shapes
          Positioned(
            top: 100,
            left: -50,
            child: _buildFloatingShape(200, GymColors.primary.withValues(alpha: 0.1)),
          ),
          Positioned(
            top: 200,
            right: -100,
            child: _buildFloatingShape(300, GymColors.blue.withValues(alpha: 0.08)),
          ),
          Positioned(
            bottom: 100,
            left: 100,
            child: _buildFloatingShape(150, GymColors.teal.withValues(alpha: 0.1)),
          ),

          // Content
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Typewriter text
                  SizedBox(
                    height: 80,
                    child: AnimatedTextKit(
                      animatedTexts: [
                        TypewriterAnimatedText(
                          'PUSH BEYOND',
                          textStyle: GoogleFonts.poppins(
                            fontSize: size.width > 600 ? 64 : 36,
                            fontWeight: FontWeight.bold,
                            color: isDark 
                              ? GymColors.darkTextPrimary 
                              : GymColors.textPrimary,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                        TypewriterAnimatedText(
                          'UNLEASH YOUR POWER',
                          textStyle: GoogleFonts.poppins(
                            fontSize: size.width > 600 ? 64 : 36,
                            fontWeight: FontWeight.bold,
                            color: isDark 
                              ? GymColors.darkTextPrimary 
                              : GymColors.textPrimary,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                        TypewriterAnimatedText(
                          'TRANSFORM YOUR BODY',
                          textStyle: GoogleFonts.poppins(
                            fontSize: size.width > 600 ? 64 : 36,
                            fontWeight: FontWeight.bold,
                            color: isDark 
                              ? GymColors.darkTextPrimary 
                              : GymColors.textPrimary,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                      ],
                      repeatForever: true,
                      pause: const Duration(seconds: 2),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Subtitle
                  Text(
                    'Join Future Times Gym and start your fitness journey today',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: size.width > 600 ? 20 : 16,
                      color: isDark 
                        ? GymColors.darkTextSecondary 
                        : GymColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // CTA Buttons
                  Wrap(
                    spacing: 20,
                    runSpacing: 16,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Join Now'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32, 
                            vertical: 16,
                          ),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.play_circle_outline),
                        label: const Text('Watch Video'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32, 
                            vertical: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingShape(double size, Color color) {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            math.sin(_floatController.value * 2 * math.pi) * 20,
          ),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}

/// About Section with floating shapes
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text(
              'About Us',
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
              'We are dedicated to helping you achieve your fitness goals',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: isDark 
                  ? GymColors.darkTextSecondary 
                  : GymColors.textSecondary,
              ),
            ),
            const SizedBox(height: 60),

            // Feature cards
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: [
                _buildFeatureCard(
                  icon: Icons.fitness_center,
                  title: 'Modern Equipment',
                  description: 'State-of-the-art fitness equipment for all your workout needs',
                  isDark: isDark,
                ),
                _buildFeatureCard(
                  icon: Icons.people,
                  title: 'Expert Trainers',
                  description: 'Certified personal trainers to guide your fitness journey',
                  isDark: isDark,
                ),
                _buildFeatureCard(
                  icon: Icons.schedule,
                  title: '24/7 Access',
                  description: 'Workout anytime with our round-the-clock facility access',
                  isDark: isDark,
                ),
                _buildFeatureCard(
                  icon: Icons.spa,
                  title: 'Recovery Zone',
                  description: 'Sauna, steam room, and massage services for recovery',
                  isDark: isDark,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required bool isDark,
  }) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        boxShadow: GymShadows.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              gradient: GymColors.primaryGradient,
              borderRadius: BorderRadius.circular(GymRadius.radiusMd),
            ),
            child: Icon(
              icon,
              color: GymColors.dark,
              size: 35,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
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
  }
}

/// Membership Cards Section
class MembershipSection extends StatelessWidget {
  const MembershipSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text(
              'Membership Plans',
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
              'Choose the perfect plan for your fitness journey',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: isDark 
                  ? GymColors.darkTextSecondary 
                  : GymColors.textSecondary,
              ),
            ),
            const SizedBox(height: 60),

            // Membership Cards
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: [
                _buildMembershipCard(
                  name: 'Basic',
                  price: '49',
                  period: '/month',
                  features: [
                    'Gym Access',
                    'Locker Room',
                    'Basic Equipment',
                    '2 Group Classes/Week',
                  ],
                  isDark: isDark,
                ),
                _buildMembershipCard(
                  name: 'Pro',
                  price: '99',
                  period: '/month',
                  features: [
                    'Unlimited Gym Access',
                    'All Group Classes',
                    'Personal Training (2x/month)',
                    'Nutrition Consultation',
                    'Sauna & Steam Room',
                  ],
                  isPopular: true,
                  isDark: isDark,
                ),
                _buildMembershipCard(
                  name: 'Elite',
                  price: '149',
                  period: '/month',
                  features: [
                    '24/7 Premium Access',
                    'Unlimited Personal Training',
                    'Monthly Body Analysis',
                    'Recovery Services',
                    'Guest Passes (4/month)',
                    'Priority Booking',
                  ],
                  isDark: isDark,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMembershipCard({
    required String name,
    required String price,
    required String period,
    required List<String> features,
    required bool isDark,
    bool isPopular = false,
  }) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        border: isPopular
          ? Border.all(color: GymColors.primary, width: 2)
          : null,
        boxShadow: isPopular ? GymShadows.hoverShadow : GymShadows.cardShadow,
      ),
      child: Column(
        children: [
          if (isPopular)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                gradient: GymColors.primaryGradient,
                borderRadius: BorderRadius.circular(GymRadius.radiusFull),
              ),
              child: Text(
                'POPULAR',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: GymColors.dark,
                ),
              ),
            ),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\$',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: GymColors.primary,
                ),
              ),
              Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: GymColors.primary,
                ),
              ),
              Text(
                period,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: isDark 
                    ? GymColors.darkTextSecondary 
                    : GymColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: GymColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    feature,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isDark 
                        ? GymColors.darkTextSecondary 
                        : GymColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get Started',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// WhatsApp Floating Button
class WhatsAppButton extends StatefulWidget {
  const WhatsAppButton({super.key});

  @override
  State<WhatsAppButton> createState() => _WhatsAppButtonState();
}

class _WhatsAppButtonState extends State<WhatsAppButton>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;

  void _launchWhatsApp({bool isCall = false}) async {
    final phone = '263771234567'; // Replace with actual number
    final url = isCall
      ? 'tel:$phone'
      : 'https://wa.me/$phone?text=Hello%20Future%20Times%20Gym!';
    
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 20,
      bottom: 100,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_isExpanded) ...[
            _buildActionButton(
              icon: Icons.chat,
              label: 'Chat',
              onTap: () => _launchWhatsApp(),
            ),
            const SizedBox(height: 10),
            _buildActionButton(
              icon: Icons.phone,
              label: 'Call',
              onTap: () => _launchWhatsApp(isCall: true),
            ),
            const SizedBox(height: 10),
          ],
          FloatingActionButton(
            onPressed: () => setState(() => _isExpanded = !_isExpanded),
            backgroundColor: const Color(0xFF25D366), // WhatsApp green
            child: AnimatedRotation(
              turns: _isExpanded ? 0.125 : 0,
              duration: const Duration(milliseconds: 300),
              child: const Icon(
                Icons.message,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: GymColors.dark,
            borderRadius: BorderRadius.circular(30),
            boxShadow: GymShadows.defaultShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
