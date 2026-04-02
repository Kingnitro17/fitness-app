import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/ft_colors.dart';
import '../../../../shared/widgets/ft_app_bar.dart';
import '../../../../data/providers/auth_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _notificationsOn = true;
  bool _darkModeOn = true;

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(authStateProvider).value;

    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          _buildBg(),
          SafeArea(
            child: Column(
              children: [
                FTAppBar(
                  title: 'Profile',
                  actions: [
                    FTCircleIconBtn(
                      icon: Icons.settings_rounded,
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        // Avatar + Name
                        _buildHeroCard(userId),
                        const SizedBox(height: 20),

                        // Stats
                        _buildStatsRow(),
                        const SizedBox(height: 20),

                        // Membership card
                        _buildMembershipCard(),
                        const SizedBox(height: 20),

                        // Menu sections
                        _buildSection('Account', [
                          _menuItem(Icons.person_outline_rounded, 'Edit Profile', () {}),
                          _menuItem(Icons.lock_outline_rounded, 'Change Password', () {}),
                          _menuItem(Icons.shield_outlined, 'Privacy Settings', () {}),
                        ]),
                        const SizedBox(height: 12),

                        _buildSection('Preferences', [
                          _menuItemToggle(
                            Icons.notifications_outlined,
                            'Notifications',
                            _notificationsOn,
                            (v) => setState(() => _notificationsOn = v),
                          ),
                          _menuItemToggle(
                            Icons.dark_mode_outlined,
                            'Dark Mode',
                            _darkModeOn,
                            (v) => setState(() => _darkModeOn = v),
                          ),
                          _menuItem(Icons.language_rounded, 'Language', () {}),
                          _menuItem(Icons.straighten_rounded, 'Units (kg / lbs)', () {}),
                        ]),
                        const SizedBox(height: 12),

                        _buildSection('More', [
                          _menuItem(Icons.help_outline_rounded, 'Help & Support', () {}),
                          _menuItem(Icons.star_outline_rounded, 'Rate the App', () {}),
                          _menuItem(Icons.policy_outlined, 'Privacy Policy', () {}),
                        ]),
                        const SizedBox(height: 20),

                        // Sign out
                        if (userId != null)
                          GestureDetector(
                            onTap: () async {
                              await ref.read(authRepositoryProvider).signOut();
                              if (context.mounted) context.go('/landing');
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: FTColors.error.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: FTColors.error.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.logout_rounded,
                                      color: FTColors.error, size: 20),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Sign Out',
                                    style: GoogleFonts.poppins(
                                      color: FTColors.error,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        // Guest Login CTA
                        if (userId == null) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FTColors.blue.withOpacity(0.2),
                                  FTColors.blue.withOpacity(0.05),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: FTColors.blue.withOpacity(0.3)),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Sign In to Sync',
                                  style: GoogleFonts.poppins(
                                    color: FTColors.textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Save progress, sync across devices, unlock premium features.',
                                  style: GoogleFonts.inter(
                                    color: FTColors.textSecondary,
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                GestureDetector(
                                  onTap: () => context.go('/auth'),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 32, vertical: 14),
                                    decoration: BoxDecoration(
                                      gradient: FTColors.blueGradient,
                                      borderRadius: BorderRadius.circular(14),
                                      boxShadow: [
                                        BoxShadow(
                                          color: FTColors.blue.withOpacity(0.4),
                                          blurRadius: 16,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      'Sign In / Sign Up',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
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

  Widget _buildBg() {
    return Container(
      decoration: const BoxDecoration(gradient: FTColors.navyGradient),
      child: Stack(children: [
        Positioned(
          top: -60,
          right: -40,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [FTColors.yellow.withOpacity(0.08), Colors.transparent],
              ),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildHeroCard(String? userId) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FTColors.blue.withOpacity(0.2),
            FTColors.navyCard,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: FTColors.blue.withOpacity(0.3), width: 1.5),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  gradient: FTColors.blueYellowGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(Icons.person_rounded,
                    color: Colors.white, size: 40),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    gradient: FTColors.yellowGradient,
                    shape: BoxShape.circle,
                    border: Border.all(color: FTColors.navy, width: 2),
                  ),
                  child: const Icon(Icons.edit_rounded,
                      color: FTColors.navy, size: 12),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userId != null ? 'Athlete' : 'Guest User',
                  style: GoogleFonts.poppins(
                    color: FTColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: FTColors.yellowGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.workspace_premium_rounded,
                              color: FTColors.navy, size: 12),
                          const SizedBox(width: 4),
                          Text(
                            userId != null ? 'PRO' : 'FREE',
                            style: GoogleFonts.poppins(
                              color: FTColors.navy,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Member since 2024',
                      style: GoogleFonts.inter(
                        color: FTColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'futuretimesservices.co.zw',
                  style: GoogleFonts.inter(
                    color: FTColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {'label': 'Workouts', 'value': '18', 'icon': '💪'},
      {'label': 'Streak', 'value': '8d', 'icon': '🔥'},
      {'label': 'Badges', 'value': '3', 'icon': '🏆'},
    ];
    return Row(
      children: stats.asMap().entries.map((e) {
        final s = e.value;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: e.key < 2 ? 10 : 0),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: FTColors.navyCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: FTColors.navyBorder),
            ),
            child: Column(
              children: [
                Text(s['icon']!, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 6),
                Text(
                  s['value']!,
                  style: GoogleFonts.poppins(
                    color: FTColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  s['label']!,
                  style: GoogleFonts.inter(
                    color: FTColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMembershipCard() {
    return GestureDetector(
      onTap: () => context.go('/membership'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: FTColors.blueYellowGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: FTColors.blue.withOpacity(0.3),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded,
                color: Colors.white, size: 32),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upgrade to Elite',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Unlock all workouts, AI coaching & priority booking',
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: Colors.white, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.inter(
              color: FTColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: FTColors.navyCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: FTColors.navyBorder),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _menuItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: FTColors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: FTColors.blue, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.inter(
                  color: FTColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: FTColors.textMuted, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _menuItemToggle(
    IconData icon,
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: FTColors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: FTColors.blue, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                color: FTColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: FTColors.blue,
          ),
        ],
      ),
    );
  }
}
