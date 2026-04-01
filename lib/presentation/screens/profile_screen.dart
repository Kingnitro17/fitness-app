import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/gym_theme.dart';

/// Profile Screen
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? GymColors.darkBgPrimary : GymColors.bgPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  gradient: GymColors.primaryGradient,
                ),
                child: Column(
                  children: [
                    // Avatar
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 4,
                        ),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://randomuser.me/api/portraits/men/32.jpg',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'John Doe',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: GymColors.dark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pro Member',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: GymColors.dark.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Member since January 2024',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: GymColors.dark.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              // Stats
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
                  borderRadius: BorderRadius.circular(GymRadius.radiusMd),
                  boxShadow: GymShadows.cardShadow,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStat('Workouts', '48'),
                    _buildDivider(),
                    _buildStat('Hours', '36'),
                    _buildDivider(),
                    _buildStat('Calories', '45K'),
                  ],
                ),
              ),

              // Membership Info
              _buildSection(
                title: 'Membership',
                isDark: isDark,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
                    borderRadius: BorderRadius.circular(GymRadius.radiusMd),
                    border: Border.all(
                      color: GymColors.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12, 
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              gradient: GymColors.primaryGradient,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'PRO PLAN',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: GymColors.dark,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '\$99/month',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: GymColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Renews on Feb 28, 2026',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isDark 
                            ? GymColors.darkTextSecondary 
                            : GymColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text(
                                'Upgrade',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text(
                                'Cancel',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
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

              // Settings
              _buildSection(
                title: 'Settings',
                isDark: isDark,
                child: Column(
                  children: [
                    _buildSettingTile(
                      icon: Icons.dark_mode,
                      title: 'Dark Mode',
                      isDark: isDark,
                      trailing: Switch(
                        value: isDarkMode,
                        onChanged: (value) {
                          setState(() => isDarkMode = value);
                        },
                        activeColor: GymColors.primary,
                      ),
                    ),
                    _buildSettingTile(
                      icon: Icons.notifications,
                      title: 'Notifications',
                      isDark: isDark,
                      trailing: Switch(
                        value: notificationsEnabled,
                        onChanged: (value) {
                          setState(() => notificationsEnabled = value);
                        },
                        activeColor: GymColors.primary,
                      ),
                    ),
                    _buildSettingTile(
                      icon: Icons.person,
                      title: 'Edit Profile',
                      isDark: isDark,
                      onTap: () {},
                    ),
                    _buildSettingTile(
                      icon: Icons.lock,
                      title: 'Change Password',
                      isDark: isDark,
                      onTap: () {},
                    ),
                    _buildSettingTile(
                      icon: Icons.payment,
                      title: 'Payment Methods',
                      isDark: isDark,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              // Support
              _buildSection(
                title: 'Support',
                isDark: isDark,
                child: Column(
                  children: [
                    _buildSettingTile(
                      icon: Icons.help,
                      title: 'Help Center',
                      isDark: isDark,
                      onTap: () {},
                    ),
                    _buildSettingTile(
                      icon: Icons.privacy_tip,
                      title: 'Privacy Policy',
                      isDark: isDark,
                      onTap: () {},
                    ),
                    _buildSettingTile(
                      icon: Icons.description,
                      title: 'Terms of Service',
                      isDark: isDark,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              // Logout
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.logout),
                    label: Text(
                      'Logout',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: GymColors.primary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: GymColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 40,
      color: GymColors.borderLight,
    );
  }

  Widget _buildSection({
    required String title,
    required bool isDark,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark 
                ? GymColors.darkTextPrimary 
                : GymColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required bool isDark,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? GymColors.darkBgSecondary : GymColors.bgSecondary,
        borderRadius: BorderRadius.circular(GymRadius.radiusMd),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: GymColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: GymColors.primary, size: 20),
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isDark 
              ? GymColors.darkTextPrimary 
              : GymColors.textPrimary,
          ),
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
