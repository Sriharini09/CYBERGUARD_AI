import 'package:flutter/material.dart';

class CyberGuardDetailsScreen extends StatefulWidget {
  final String appName;
  final String appUrl;

  const CyberGuardDetailsScreen({
    super.key,
    this.appName = 'WhatsApp',
    this.appUrl = 'https://amazon-login-security.com',
  });

  @override
  State<CyberGuardDetailsScreen> createState() => _CyberGuardDetailsScreenState();
}

class _CyberGuardDetailsScreenState extends State<CyberGuardDetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _progressAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutCubic,
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0B3D91);
    const cyanAccent = Color(0xFF00B8D4);
    const successColor = Color(0xFF22C55E);
    const warningColor = Color(0xFFF59E0B);
    const dangerColor = Color(0xFFEF4444);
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
              // 1. Header Section
              _buildHeaderSection(cyanAccent, whiteColor),

              const SizedBox(height: 20),

              // 2. Website Information Card
              _buildWebsiteInfoCard(cyanAccent, successColor, whiteColor),

              const SizedBox(height: 16),

              // 3. AI Model Analysis Card
              _buildAIModelAnalysisCard(cyanAccent, successColor, whiteColor),

              const SizedBox(height: 16),

              // 4. Feature Importance Card
              _buildFeatureImportanceCard(cyanAccent, successColor, whiteColor),

              const SizedBox(height: 16),

              // 5. Security Verification Card
              _buildSecurityVerificationCard(cyanAccent, successColor, whiteColor),

              const SizedBox(height: 16),

              // 6. Explainable AI Card (XAI Explanation)
              _buildXAICard(cyanAccent, successColor, whiteColor),

              const SizedBox(height: 16),

              // 7. Risk Factor Card
              _buildRiskFactorCard(successColor, warningColor, dangerColor, cyanAccent, whiteColor),

              const SizedBox(height: 24),

              // 8. Bottom Navigation Action Buttons
              _buildBottomActionButtons(primaryColor, cyanAccent, whiteColor),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // --- 1. Header Section Helper ---
  Widget _buildHeaderSection(Color cyanAccent, Color whiteColor) {
    return Column(
      children: [
        const SizedBox(height: 4),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: whiteColor.withValues(alpha: 0.12),
            shape: BoxShape.circle,
            border: Border.all(color: cyanAccent.withValues(alpha: 0.5), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: cyanAccent.withValues(alpha: 0.3),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            Icons.verified_user_rounded,
            color: cyanAccent,
            size: 28,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'CyberGuard AI',
          style: TextStyle(
            color: whiteColor,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'AI Security Analysis Details',
          style: TextStyle(
            color: cyanAccent,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 12),
        // Dynamic Analyzed Website/App URL Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: whiteColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteColor.withValues(alpha: 0.15)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.language_rounded, color: cyanAccent, size: 16),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  widget.appUrl,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- 2. Website Information Card Helper ---
  Widget _buildWebsiteInfoCard(Color cyanAccent, Color successColor, Color whiteColor) {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(Icons.public_rounded, 'Target Information', cyanAccent, whiteColor),
          const Divider(color: Colors.white12, height: 20),
          _buildInfoRow(Icons.apps_rounded, 'App / Site', widget.appName, cyanAccent, whiteColor),
          _buildInfoRow(Icons.dns_rounded, 'Domain / Package', widget.appUrl, cyanAccent, whiteColor),
          _buildInfoRow(Icons.lock_rounded, 'Protocol', 'HTTPS / Secure', successColor, whiteColor),
          _buildInfoRow(Icons.calendar_today_rounded, 'Domain Age', '12 Years', cyanAccent, whiteColor),
          _buildInfoRow(Icons.workspace_premium_rounded, 'SSL Status', 'Valid (256-bit ECC)', successColor, whiteColor),
          _buildInfoRow(Icons.alt_route_rounded, 'Redirect Status', 'Direct (0 Redirects)', cyanAccent, whiteColor),
        ],
      ),
    );
  }

  // --- 3. AI Model Analysis Card Helper ---
  Widget _buildAIModelAnalysisCard(Color cyanAccent, Color successColor, Color whiteColor) {
    final features = [
      'URL Length',
      'HTTPS Availability',
      'Number of Dots',
      'Number of Hyphens',
      'Suspicious Keywords',
      'Special Characters',
      'Domain Reputation',
    ];

    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(Icons.psychology_rounded, 'AI Model Analysis', cyanAccent, whiteColor),
          const Divider(color: Colors.white12, height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: cyanAccent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: cyanAccent.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Model Used',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Text(
                  'Random Forest Classifier',
                  style: TextStyle(
                    color: cyanAccent,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Features Analyzed:',
            style: TextStyle(color: whiteColor, fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: features.map((feature) => _buildFeatureChip(feature, successColor, whiteColor)).toList(),
          ),
        ],
      ),
    );
  }

  // --- 4. Feature Importance Card Helper ---
  Widget _buildFeatureImportanceCard(Color cyanAccent, Color successColor, Color whiteColor) {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(Icons.tune_rounded, 'Feature Importance', cyanAccent, whiteColor),
          const Divider(color: Colors.white12, height: 20),
          AnimatedBuilder(
            animation: _progressAnim,
            builder: (context, child) {
              return Column(
                children: [
                  _buildProgressRow('HTTPS Security', 1.0 * _progressAnim.value, '100%', 'Safe', successColor, whiteColor),
                  const SizedBox(height: 12),
                  _buildProgressRow('URL Structure', 0.8 * _progressAnim.value, '80%', 'Normal', cyanAccent, whiteColor),
                  const SizedBox(height: 12),
                  _buildProgressRow('Domain Reputation', 0.9 * _progressAnim.value, '90%', 'Trusted', successColor, whiteColor),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // --- 5. Security Verification Card Helper ---
  Widget _buildSecurityVerificationCard(Color cyanAccent, Color successColor, Color whiteColor) {
    final checks = [
      'SSL Certificate Valid',
      'Domain Pattern Safe',
      'No Suspicious Keywords',
      'No Malware Indicators',
      'Trusted Domain Structure',
    ];

    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(Icons.fact_check_rounded, 'Security Checks', cyanAccent, whiteColor),
          const Divider(color: Colors.white12, height: 20),
          Column(
            children: checks.map((check) => _buildSecurityCheck(check, successColor, whiteColor)).toList(),
          ),
        ],
      ),
    );
  }

  // --- 6. Explainable AI Card Helper ---
  Widget _buildXAICard(Color cyanAccent, Color successColor, Color whiteColor) {
    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cyanAccent.withValues(alpha: 0.18),
            successColor.withValues(alpha: 0.10),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cyanAccent.withValues(alpha: 0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: cyanAccent.withValues(alpha: 0.2),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: cyanAccent.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.auto_awesome_rounded, color: cyanAccent, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                'AI Decision Explanation',
                style: TextStyle(
                  color: whiteColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: whiteColor.withValues(alpha: 0.1)),
            ),
            child: Text(
              '"The Random Forest model classified ${widget.appName} as Safe because security encryption is active, structural indicators are normal, and no phishing signatures were detected."',
              style: TextStyle(
                color: whiteColor.withValues(alpha: 0.95),
                fontSize: 13.5,
                height: 1.5,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 7. Risk Factor Card Helper ---
  Widget _buildRiskFactorCard(
    Color successColor,
    Color warningColor,
    Color dangerColor,
    Color cyanAccent,
    Color whiteColor,
  ) {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(Icons.security_rounded, 'Risk Factors & Probability', cyanAccent, whiteColor),
          const Divider(color: Colors.white12, height: 20),
          Row(
            children: [
              Expanded(
                child: _buildRiskTile(
                  label: 'Risk Level',
                  value: 'Low Risk',
                  color: successColor,
                  icon: Icons.shield_moon_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildRiskTile(
                  label: 'Threat Prob.',
                  value: '2%',
                  color: successColor,
                  icon: Icons.warning_amber_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildRiskTile(
                  label: 'Confidence',
                  value: '98%',
                  color: cyanAccent,
                  icon: Icons.verified_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- 8. Bottom Action Buttons Helper ---
  Widget _buildBottomActionButtons(Color primaryColor, Color cyanAccent, Color whiteColor) {
    return Column(
      children: [
        // Primary Button: Pop back to Result Screen
        SizedBox(
          width: double.infinity,
          height: 52,
          child: Container(
            decoration: BoxDecoration(
              gradient:  LinearGradient(
                colors: [cyanAccent, Color(0xFF00E5FF)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: cyanAccent.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_rounded, color: primaryColor),
              label: Text(
                'Back to Result',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Secondary Button: Restart flow back to main/home
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
            icon: Icon(Icons.language_rounded, color: whiteColor),
            label: Text(
              'Analyze Another Website',
              style: TextStyle(
                color: whiteColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: whiteColor.withValues(alpha: 0.3), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1.0,
        ),
      ),
      child: child,
    );
  }

  Widget _buildCardTitle(IconData icon, String title, Color accentColor, Color whiteColor) {
    return Row(
      children: [
        Icon(icon, color: accentColor, size: 20),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: whiteColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    Color valueColor,
    Color whiteColor,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: const Color(0xFF00B8D4)),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 13.5),
              ),
            ],
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(String label, Color successColor, Color whiteColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: whiteColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: whiteColor.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_rounded, size: 14, color: successColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: whiteColor.withValues(alpha: 0.9), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressRow(
    String label,
    double progress,
    String pctText,
    String status,
    Color progressColor,
    Color whiteColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
            Row(
              children: [
                Text(pctText, style: TextStyle(color: progressColor, fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: progressColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(color: progressColor, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: whiteColor.withValues(alpha: 0.12),
            valueColor: AlwaysStoppedAnimation<Color>(progressColor),
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityCheck(String label, Color successColor, Color whiteColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: successColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 12, color: Color(0xFF0B3D91)),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              color: whiteColor,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskTile({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}