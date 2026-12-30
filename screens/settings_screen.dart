import 'package:flutter/material.dart';

/// CyberGuard AI - Settings & Preferences Screen
/// File: settings_screen.dart
void main() {
  runApp(const CyberGuardSettingsApp());
}

class CyberGuardSettingsApp extends StatelessWidget {
  const CyberGuardSettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberGuard AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B3D91),
          brightness: Brightness.dark,
          primary: const Color(0xFF0B3D91),
          secondary: const Color(0xFF00B8D4),
        ),
        fontFamily: 'Roboto',
      ),
      home: const CyberGuardSettingsScreen(),
    );
  }
}

class CyberGuardSettingsScreen extends StatefulWidget {
  const CyberGuardSettingsScreen({super.key});

  @override
  State<CyberGuardSettingsScreen> createState() => _CyberGuardSettingsScreenState();
}

class _CyberGuardSettingsScreenState extends State<CyberGuardSettingsScreen>
    with SingleTickerProviderStateMixin {
  bool _darkModeEnabled = true;
  bool _notificationsEnabled = true;
  int _userRating = 5;

  late AnimationController _shieldAnimController;
  late Animation<double> _shieldScale;

  @override
  void initState() {
    super.initState();
    _shieldAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _shieldScale = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _shieldAnimController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _shieldAnimController.dispose();
    super.dispose();
  }

  void _showRatingDialog() {
    int tempRating = _userRating;
    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (builderContext, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF0B3D91),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: const Color(0xFF00B8D4).withValues(alpha: 0.4)),
              ),
              title: const Row(
                children: [
                  Icon(Icons.star_rounded, color: Color(0xFF00B8D4)),
                  SizedBox(width: 8),
                  Text(
                    'Rate CyberGuard AI',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'How is your security assessment experience?',
                    style: TextStyle(color: Colors.white70, fontSize: 13.5),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < tempRating ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: const Color(0xFF00B8D4),
                          size: 32,
                        ),
                        onPressed: () {
                          setDialogState(() {
                            tempRating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel', style: TextStyle(color: Colors.white60)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00B8D4),
                    foregroundColor: const Color(0xFF0B3D91),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    setState(() {
                      _userRating = tempRating;
                    });
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Thank you for rating us $tempRating Stars!'),
                        backgroundColor: const Color(0xFF22C55E),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: const Text('Submit', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showNoticeSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF00B8D4),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0B3D91);
    const cyanAccent = Color(0xFF00B8D4);
    const whiteColor = Colors.white;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Profile & App Info Card
              _buildHeaderProfileCard(cyanAccent, whiteColor),

              const SizedBox(height: 20),

              // Section: Appearance
              buildSectionTitle('Appearance', Icons.palette_outlined, cyanAccent),
              const SizedBox(height: 8),
              buildInfoCard(
                child: buildSwitchTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  subtitle: 'Use high-contrast cybersecurity theme',
                  value: _darkModeEnabled,
                  onChanged: (val) {
                    setState(() {
                      _darkModeEnabled = val;
                    });
                  },
                  cyanAccent: cyanAccent,
                ),
              ),

              const SizedBox(height: 20),

              // Section: Notifications
              buildSectionTitle('Notifications', Icons.notifications_none_outlined, cyanAccent),
              const SizedBox(height: 8),
              buildInfoCard(
                child: buildSwitchTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Scan Notifications',
                  subtitle: 'Alerts when website assessment completes',
                  value: _notificationsEnabled,
                  onChanged: (val) {
                    setState(() {
                      _notificationsEnabled = val;
                    });
                  },
                  cyanAccent: cyanAccent,
                ),
              ),

              const SizedBox(height: 20),

              // Section: Security & Privacy
              buildSectionTitle('Security & Privacy', Icons.security_outlined, cyanAccent),
              const SizedBox(height: 8),
              buildInfoCard(
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.lock_outline_rounded,
                      title: 'Privacy Policy',
                      subtitle: 'How we protect your website scan data',
                      onTap: () => _showNoticeSnackBar('Navigating to Privacy Policy...'),
                      cyanAccent: cyanAccent,
                    ),
                    const Divider(color: Colors.white12, height: 1),
                    buildSettingTile(
                      icon: Icons.description_outlined,
                      title: 'Terms & Conditions',
                      subtitle: 'User license and usage agreement',
                      onTap: () => _showNoticeSnackBar('Navigating to Terms & Conditions...'),
                      cyanAccent: cyanAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Section: Application
              buildSectionTitle('Application', Icons.apps_outlined, cyanAccent),
              const SizedBox(height: 8),
              buildInfoCard(
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.info_outline_rounded,
                      title: 'About CyberGuard AI',
                      subtitle: 'XAI Phishing & Security Engine',
                      onTap: () => _showNoticeSnackBar('CyberGuard AI v1.0.0 - Explainable AI Suite'),
                      cyanAccent: cyanAccent,
                    ),
                    const Divider(color: Colors.white12, height: 1),
                    buildSettingTile(
                      icon: Icons.verified_outlined,
                      title: 'App Version',
                      subtitle: 'Version 1.0.0 • Build 2026.07',
                      trailingText: 'Latest',
                      onTap: () => _showNoticeSnackBar('You are on the latest build (2026.07)'),
                      cyanAccent: cyanAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Section: Support
              buildSectionTitle('Support', Icons.headset_mic_outlined, cyanAccent),
              const SizedBox(height: 8),
              buildInfoCard(
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.support_agent_rounded,
                      title: 'Contact Support',
                      subtitle: '24/7 Security Assistance Desk',
                      onTap: () => _showNoticeSnackBar('Opening Support Portal...'),
                      cyanAccent: cyanAccent,
                    ),
                    const Divider(color: Colors.white12, height: 1),
                    buildSettingTile(
                      icon: Icons.feedback_outlined,
                      title: 'Send Feedback',
                      subtitle: 'Help improve AI model accuracy',
                      onTap: () => _showNoticeSnackBar('Opening Feedback Form...'),
                      cyanAccent: cyanAccent,
                    ),
                    const Divider(color: Colors.white12, height: 1),
                    buildSettingTile(
                      icon: Icons.star_outline_rounded,
                      title: 'Rate App',
                      subtitle: 'Currently rated $_userRating/5 Stars',
                      trailingText: '$_userRating ★',
                      onTap: _showRatingDialog,
                      cyanAccent: cyanAccent,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Footer
              buildFooter(cyanAccent, whiteColor),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // --- Header Profile Card Helper ---
  Widget _buildHeaderProfileCard(Color cyanAccent, Color whiteColor) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: whiteColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cyanAccent.withValues(alpha: 0.35), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: cyanAccent.withValues(alpha: 0.25),
            blurRadius: 24,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Hero(
            tag: 'app_logo',
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: cyanAccent, width: 2.0),
                boxShadow: [
                  BoxShadow(
                    color: cyanAccent.withValues(alpha: 0.35),
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(Icons.shield_rounded, color: cyanAccent, size: 36),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'CyberGuard AI',
            style: TextStyle(
              color: whiteColor,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: cyanAccent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cyanAccent.withValues(alpha: 0.3)),
            ),
            child: Text(
              'v1.0.0 • Pro License',
              style: TextStyle(
                color: cyanAccent,
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'AI-Powered Website Trust Assessment',
            style: TextStyle(
              color: whiteColor.withValues(alpha: 0.8),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // --- Reusable Widget: buildSectionTitle() ---
  Widget buildSectionTitle(String title, IconData icon, Color cyanAccent) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 2.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: cyanAccent),
          const SizedBox(width: 8),
          Text(
            title,
            style:  TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  // --- Reusable Widget: buildInfoCard() ---
  Widget buildInfoCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: child,
      ),
    );
  }

  // --- Reusable Widget: buildSettingTile() ---
  Widget buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    String? trailingText,
    required VoidCallback onTap,
    required Color cyanAccent,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cyanAccent.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: cyanAccent, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText != null) ...[
              Text(
                trailingText,
                style: TextStyle(color: cyanAccent, fontSize: 12.5, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 6),
            ],
            const Icon(Icons.chevron_right_rounded, color: Colors.white38, size: 22),
          ],
        ),
      ),
    );
  }

  // --- Reusable Widget: buildSwitchTile() ---
  Widget buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color cyanAccent,
  }) {
    return Material(
      color: Colors.transparent,
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        activeThumbColor: cyanAccent,
        activeTrackColor: cyanAccent.withValues(alpha: 0.3),
        inactiveThumbColor: Colors.white54,
        inactiveTrackColor: Colors.white12,
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cyanAccent.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: cyanAccent, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
      ),
    );
  }

  // --- Reusable Widget: buildFooter() ---
  Widget buildFooter(Color cyanAccent, Color whiteColor) {
    return Column(
      children: [
        ScaleTransition(
          scale: _shieldScale,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: cyanAccent.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(color: cyanAccent.withValues(alpha: 0.4)),
            ),
            child: Icon(Icons.verified_user_rounded, color: cyanAccent, size: 24),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Powered by',
          style: TextStyle(color: whiteColor.withValues(alpha: 0.5), fontSize: 11),
        ),
        const SizedBox(height: 2),
        Text(
          'CyberGuard AI',
          style: TextStyle(
            color: whiteColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'AI Website Security Analyzer',
          style: TextStyle(color: cyanAccent, fontSize: 12, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Text(
          '© 2026 CyberGuard AI • All Rights Reserved',
          style: TextStyle(color: whiteColor.withValues(alpha: 0.4), fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          'Made with Flutter & Machine Learning',
          style: TextStyle(color: whiteColor.withValues(alpha: 0.5), fontSize: 10.5, fontStyle: FontStyle.italic),
        ),
      ],
    );
  }
}