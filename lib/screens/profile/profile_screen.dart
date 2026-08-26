import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsOn = true;
  String _language = 'English';
  String _userName = 'Guest User';
  String _email = 'guest@smartscan.app';

  // ============================================================
  // LANGUAGE
  // ============================================================

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Select Language',
              style: TextStyle(fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _languageOption(dialogContext, 'English'),
              _languageOption(dialogContext, 'Urdu'),
            ],
          ),
        );
      },
    );
  }

  Widget _languageOption(BuildContext dialogContext, String language) {
    final selected = _language == language;
    return ListTile(
      leading: Icon(
        selected
            ? Icons.radio_button_checked_rounded
            : Icons.radio_button_off_rounded,
        color: selected ? AppColors.primary : AppColors.textSecondary,
      ),
      title: Text(language),
      onTap: () {
        setState(() => _language = language);
        Navigator.pop(dialogContext);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$language selected'),
            backgroundColor: AppColors.primaryDark,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
    );
  }

  // ============================================================
  // EDIT PROFILE
  // ============================================================

  void _editProfile() {
    final nameController = TextEditingController(text: _userName);
    final emailController = TextEditingController(text: _email);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Profile',
              style: TextStyle(fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border:
                      OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border:
                      OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final email = emailController.text.trim();
                if (name.isEmpty || email.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter name and email')),
                  );
                  return;
                }
                setState(() {
                  _userName = name;
                  _email = email;
                });
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile updated successfully'),
                    backgroundColor: AppColors.primaryDark,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _openPrivacyPolicy() {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const _PrivacyPolicyScreen()));
  }

  void _openHelpSupport() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const _HelpSupportScreen()));
  }

  void _openAbout() {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => const _AboutSmartScanScreen()));
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title:
              const Text('Log Out', style: TextStyle(fontWeight: FontWeight.w800)),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.of(context)
                    .pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
              },
              style: TextButton.styleFrom(foregroundColor: AppColors.statusBad),
              child: const Text('Log Out'),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    // Reads the ambient theme set globally by ThemeController/app.dart —
    // this screen no longer creates its own local Theme() override.
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final primaryText = isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;
    final secondaryText =
        isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;
    final surfaceColor = isDark ? AppColors.darkSurface : Colors.white;
    final borderColor = isDark ? AppColors.darkBorder : const Color(0xFFE7EDE9);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Text(
              'Profile',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 20),

            // Profile card
            GestureDetector(
              onTap: _editProfile,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Icons.person_rounded,
                          color: AppColors.primary, size: 32),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Roboto',
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Roboto',
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _editProfile,
                      icon: Icon(Icons.edit_outlined,
                          color: Colors.white.withValues(alpha: 0.9)),
                    ),
                                      ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Stats
            Row(
              children: [
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.qr_code_2_rounded,
                    value: '3',
                    label: 'Scans',
                    surfaceColor: surfaceColor,
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                    borderColor: borderColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.favorite_rounded,
                    value: '3',
                    label: 'Favorites',
                    surfaceColor: surfaceColor,
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                    borderColor: borderColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ProfileStat(
                    icon: Icons.eco_rounded,
                    value: '78%',
                    label: 'Eco Score',
                    surfaceColor: surfaceColor,
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                    borderColor: borderColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),
            Text(
              'Preferences',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 10),
            _SettingsGroup(
              surfaceColor: surfaceColor,
              borderColor: borderColor,
              children: [
                _SettingsSwitchTile(
                  icon: Icons.notifications_none_rounded,
                  title: 'Notifications',
                  value: _notificationsOn,
                  primaryText: primaryText,
                  onChanged: (v) => setState(() => _notificationsOn = v),
                ),
                // Dark Mode — now controlled globally via ThemeController,
                // so flipping this switch changes the WHOLE app's theme.
                ValueListenableBuilder<ThemeMode>(
                  valueListenable: ThemeController.themeMode,
                  builder: (context, mode, _) {
                    return _SettingsSwitchTile(
                      icon: Icons.dark_mode_outlined,
                      title: 'Dark Mode',
                      value: mode == ThemeMode.dark,
                      primaryText: primaryText,
                      onChanged: (value) {
                        ThemeController.setDarkMode(value);
                      },
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  trailingText: _language,
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  onTap: _showLanguageDialog,
                ),
              ],
            ),

            const SizedBox(height: 24),
            Text(
              'Support',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 10),
            _SettingsGroup(
              surfaceColor: surfaceColor,
              borderColor: borderColor,
              children: [
                _SettingsTile(
                  icon: Icons.lock_outline_rounded,
                  title: 'Privacy Policy',
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  onTap: _openPrivacyPolicy,
                ),
                _SettingsTile(
                  icon: Icons.help_outline_rounded,
                  title: 'Help & Support',
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  onTap: _openHelpSupport,
                ),
                _SettingsTile(
                  icon: Icons.info_outline_rounded,
                  title: 'About Smart Scan',
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  onTap: _openAbout,
                ),
              ],
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout_rounded, color: AppColors.statusBad),
                label: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    color: AppColors.statusBad,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.statusBad),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape:
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// PROFILE STAT
// ================================================================

class _ProfileStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _ProfileStat({
    required this.icon,
    required this.value,
    required this.label,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: primaryText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontFamily: 'Roboto', fontSize: 10, color: secondaryText),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// SETTINGS GROUP
// ================================================================

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  final Color surfaceColor;
  final Color borderColor;

  const _SettingsGroup({
    required this.children,
    required this.surfaceColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: List.generate(children.length * 2 - 1, (i) {
          if (i.isEven) return children[i ~/ 2];
          return Divider(height: 1, color: borderColor);
        }),
      ),
    );
  }
}

// ================================================================
// SETTINGS TILE
// ================================================================

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;
  final Color primaryText;
  final Color secondaryText;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.primaryText,
    required this.secondaryText,
    required this.onTap,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: primaryText,
                ),
              ),
            ),
            if (trailingText != null)
              Text(
                trailingText!,
                style: TextStyle(
                    fontFamily: 'Roboto', fontSize: 13, color: secondaryText),
              ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: secondaryText, size: 20),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// SETTINGS SWITCH
// ================================================================

class _SettingsSwitchTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final Color primaryText;
  final ValueChanged<bool> onChanged;

  const _SettingsSwitchTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.primaryText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: primaryText,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

// ================================================================
// PRIVACY POLICY SCREEN
// ================================================================

class _PrivacyPolicyScreen extends StatelessWidget {
  const _PrivacyPolicyScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Smart Scan Privacy Policy',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              SizedBox(height: 16),
              Text(
                'Smart Scan is designed to help users understand '
                'product information including health, halal, '
                'environmental and ethical indicators.',
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              SizedBox(height: 20),
              Text('Information We Use',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text(
                'The application may use product information '
                'provided through barcode scanning or manual '
                'search to generate product analysis.',
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              SizedBox(height: 20),
              Text('Your Privacy',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text(
                'We aim to keep the application simple and '
                'transparent. Product analysis is provided '
                'for informational purposes.',
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
// HELP & SUPPORT SCREEN
// ================================================================

class _HelpSupportScreen extends StatelessWidget {
  const _HelpSupportScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('How can we help?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 20),
          _helpCard(context, Icons.qr_code_scanner_rounded, 'How to Scan a Product',
              'Open the scanner and point your camera towards the product barcode.'),
          _helpCard(context, Icons.favorite_rounded, 'Favorites',
              'Products marked as favorites can be viewed from the Favorites section.'),
          _helpCard(context, Icons.history_rounded, 'Scan History',
              'Previously scanned products can be viewed from Scan History.'),
          _helpCard(context, Icons.contact_support_rounded, 'Need More Help?',
              'Contact support when the support system is connected to the backend.'),
        ],
      ),
    );
  }

  Widget _helpCard(
      BuildContext context, IconData icon, String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE7EDE9)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 26),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                Text(description,
                    style: TextStyle(color: Colors.grey.shade600, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// ABOUT SCREEN
// ================================================================

class _AboutSmartScanScreen extends StatelessWidget {
  const _AboutSmartScanScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Smart Scan', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(Icons.qr_code_scanner_rounded,
                    color: AppColors.primary, size: 48),
              ),
              const SizedBox(height: 20),
              const Text('Smart Scan',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              const Text(
                'Smart Product Analysis',
                style: TextStyle(
                    color: AppColors.primary, fontSize: 15, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              const Text(
                'Smart Scan helps users make informed '
                'product choices by providing analysis '
                'related to health, halal status, '
                'environmental impact and ethics.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              const SizedBox(height: 28),
              const Text('Version 1.0.0',
                  style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}