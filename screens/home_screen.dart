import 'package:flutter/material.dart';
import 'loading_screen.dart'; // Update path if located in a subdirectory like 'screens/loading_screen.dart'

/// CyberGuard AI - Home Screen
/// AI-Powered Mobile App Trust Assessment
/// Material 3 Design
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final TextEditingController _appNameController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();

  // CyberGuard Theme Palette
  static const Color primaryDeepBlue = Color(0xFF0B3D91);
  static const Color accentGreen = Color(0xFF00E676);
  static const Color bgLight = Color(0xFFF5F7FA);
  static const Color textDark = Color(0xFF1E293B);
  static const Color dangerRed = Color(0xFFEF4444);

  @override
  void dispose() {
    _appNameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  void _analyzeApplication() {
    final appName = _appNameController.text.trim();
    final url = _urlController.text.trim();

    // Validate that at least one field has input
    if (appName.isEmpty && url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an application name or URL'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Navigate to LoadingScreen passing the input values
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoadingScreen(
          appName: appName,
          appUrl: url,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 2,
          titleSpacing: 16,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: primaryDeepBlue,
                    size: 26,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'CyberGuard AI',
                    style: TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Text(
                'AI-Powered Mobile App Trust Assessment',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No new notifications')),
                  );
                },
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: textDark,
                  size: 26,
                ),
                tooltip: 'Notifications',
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // WELCOME CARD
            _buildWelcomeCard(),
            const SizedBox(height: 24),

            // SCAN SECTION
            _buildScanSection(),
            const SizedBox(height: 24),

            // QUICK FEATURES GRID
            _buildQuickFeatures(),
            const SizedBox(height: 24),

            // RECENT SCANS
            _buildRecentScans(),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        elevation: 8,
        indicatorColor: primaryDeepBlue.withValues(alpha: 0.12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: textDark),
            selectedIcon: Icon(Icons.home_rounded, color: primaryDeepBlue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined, color: textDark),
            selectedIcon: Icon(Icons.history_rounded, color: primaryDeepBlue),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined, color: textDark),
            selectedIcon: Icon(Icons.settings_rounded, color: primaryDeepBlue),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  /// Welcome Card Widget
  Widget _buildWelcomeCard() {
    return Card(
      elevation: 2,
      shadowColor: primaryDeepBlue.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Colors.white,
              primaryDeepBlue.withValues(alpha: 0.03),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Welcome 👋',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Protect yourself from fake Android applications using AI-powered trust assessment.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF475569),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Small shield illustration placeholder
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: primaryDeepBlue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: primaryDeepBlue.withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.verified_user_rounded,
                  color: primaryDeepBlue,
                  size: 34,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Scan Section Widget
  Widget _buildScanSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Analyze Mobile Application',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        const SizedBox(height: 14),

        // Field 1: Application Name
        TextField(
          controller: _appNameController,
          style: const TextStyle(color: textDark, fontSize: 15),
          decoration: InputDecoration(
            labelText: 'Application Name',
            hintText: 'Example: WhatsApp',
            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
            prefixIcon: const Icon(Icons.android, color: primaryDeepBlue),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: primaryDeepBlue, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Field 2: Google Play Store URL
        TextField(
          controller: _urlController,
          style: const TextStyle(color: textDark, fontSize: 15),
          decoration: InputDecoration(
            labelText: 'Google Play Store URL',
            hintText: 'https://play.google.com/store/apps/details?id=com.whatsapp',
            hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
            prefixIcon: const Icon(Icons.link, color: primaryDeepBlue),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: primaryDeepBlue, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Primary Button
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton.icon(
            onPressed: _analyzeApplication,
            icon: const Icon(Icons.security, size: 22),
            label: const Text(
              'Analyze Application',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryDeepBlue,
              foregroundColor: Colors.white,
              elevation: 3,
              shadowColor: primaryDeepBlue.withValues(alpha: 0.35),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Quick Features Grid Widget
  Widget _buildQuickFeatures() {
    final features = [
      {
        'icon': Icons.verified_user_rounded,
        'title': 'App Trust Assessment',
        'subtitle': 'Check application authenticity.',
        'badge': null,
      },
      {
        'icon': Icons.language_rounded,
        'title': 'Website Scanner',
        'subtitle': 'Coming Soon',
        'badge': 'Soon',
      },
      {
        'icon': Icons.qr_code_scanner_rounded,
        'title': 'QR Code Scanner',
        'subtitle': 'Coming Soon',
        'badge': 'Soon',
      },
      {
        'icon': Icons.mark_email_read_rounded,
        'title': 'Email Scanner',
        'subtitle': 'Coming Soon',
        'badge': 'Soon',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: features.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final item = features[index];
        final isComingSoon = item['badge'] != null;

        return Card(
          elevation: 1.5,
          shadowColor: Colors.black.withValues(alpha: 0.06),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          color: Colors.white,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isComingSoon
                        ? '${item['title']} feature is coming soon!'
                        : 'App Trust Assessment active above.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isComingSoon
                              ? const Color(0xFFF1F5F9)
                              : primaryDeepBlue.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item['icon'] as IconData,
                          color: isComingSoon
                              ? const Color(0xFF64748B)
                              : primaryDeepBlue,
                          size: 22,
                        ),
                      ),
                      if (isComingSoon)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E8F0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Soon',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item['subtitle'] as String,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: isComingSoon
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF64748B),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Recent Scans Section Widget
  Widget _buildRecentScans() {
    final recentScans = [
      {
        'appName': 'WhatsApp',
        'score': '96/100',
        'isSafe': true,
        'badgeText': 'Safe',
        'badgeColor': accentGreen,
        'iconColor': const Color(0xFF25D366),
        'icon': Icons.message_rounded,
      },
      {
        'appName': 'Instagram',
        'score': '94/100',
        'isSafe': true,
        'badgeText': 'Safe',
        'badgeColor': accentGreen,
        'iconColor': const Color(0xFFE1306C),
        'icon': Icons.camera_alt_rounded,
      },
      {
        'appName': 'Fake Telegram',
        'score': '22/100',
        'isSafe': false,
        'badgeText': 'High Risk',
        'badgeColor': dangerRed,
        'iconColor': dangerRed,
        'icon': Icons.warning_amber_rounded,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Scans',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedIndex = 1; // Switch to History tab
                });
              },
              child: const Text(
                'See All',
                style: TextStyle(
                  color: primaryDeepBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: recentScans.length,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final scan = recentScans[index];
            final isSafe = scan['isSafe'] as bool;
            final badgeColor = scan['badgeColor'] as Color;

            return Card(
              elevation: 1,
              shadowColor: Colors.black.withValues(alpha: 0.04),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: Colors.white,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: (scan['iconColor'] as Color).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    scan['icon'] as IconData,
                    color: scan['iconColor'] as Color,
                    size: 24,
                  ),
                ),
                title: Text(
                  scan['appName'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: textDark,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Text(
                    'Trust Score: ${scan['score']}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isSafe ? badgeColor.withValues(alpha: 0.15) : badgeColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSafe ? badgeColor.withValues(alpha: 0.3) : badgeColor.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        scan['badgeText'] as String,
                        style: TextStyle(
                          color: isSafe ? const Color(0xFF047857) : dangerRed,
                          fontWeight: FontWeight.bold,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF94A3B8),
                    ),
                  ],
                ),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    builder: (context) => Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: (scan['iconColor'] as Color).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  scan['icon'] as IconData,
                                  color: scan['iconColor'] as Color,
                                  size: 26,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    scan['appName'] as String,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: textDark,
                                    ),
                                  ),
                                  Text(
                                    'Trust Score: ${scan['score']}',
                                    style: const TextStyle(color: Color(0xFF64748B)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            isSafe
                                ? 'This app has verified developer credentials, valid Play Store signature, and no malware signals detected.'
                                : 'WARNING: Critical risk signals detected! Unverified developer signature, suspicious permission requests, and potential phishing vector.',
                            style: const TextStyle(fontSize: 14, color: textDark, height: 1.5),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryDeepBlue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Dismiss Report'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}