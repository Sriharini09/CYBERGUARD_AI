import 'dart:math' as math;
import 'package:flutter/material.dart';

class CyberGuardResultScreen extends StatefulWidget {
  final Map<String, dynamic> result;

  const CyberGuardResultScreen({
    super.key,
    required this.result,
  });

  @override
  State<CyberGuardResultScreen> createState() => _CyberGuardResultScreenState();
}

class _CyberGuardResultScreenState extends State<CyberGuardResultScreen>
    with SingleTickerProviderStateMixin {
  late Map<String, dynamic> result;
  late AnimationController _progressController;
  late Animation<double> _scoreAnimation;

  static const Color primaryColor = Color(0xFF0B3D91);
  static const Color cyanAccent = Color(0xFF00B8D4);
  static const Color whiteColor = Colors.white;

  @override
  void initState() {
    super.initState();
    result = widget.result;
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    // 1. Dynamic trust score calculation for animation progress
    final double score = ((widget.result["trust_score"] ?? 0) as num).toDouble();
    _scoreAnimation = Tween<double>(begin: 0.0, end: (score / 100).clamp(0.0, 1.0)).animate(
      CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeOutCubic,
      ),
    );

    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  // 6. Dynamic Risk Level Color
  Color _getRiskColor(String? riskLevel) {
    switch (riskLevel) {
      case "Low Risk":
        return Colors.green;
      case "Medium Risk":
        return Colors.orange;
      case "High Risk":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // 8. Dynamic Recommendation Color
  Color _getRecommendationColor(String? rec) {
    if (rec == null) return Colors.grey;
    if (rec.contains("Safe") || rec.contains("Install")) {
      return Colors.green;
    } else if (rec.contains("Warning") || rec.contains("Caution")) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // 16. Dynamic Trust Badge Text
  String _getTrustBadgeText(double score) {
    if (score >= 90) return "Trusted";
    if (score >= 70) return "Caution";
    return "Danger";
  }

  // 17. Dynamic Circular Progress Color
  Color _getScoreColor(double score) {
    if (score > 80) return Colors.green;
    if (score >= 60) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final double trustScore = ((widget.result["trust_score"] ?? 0) as num).toDouble();
    final Color currentScoreColor = _getScoreColor(trustScore);
    final String riskLevel = widget.result["risk_level"] ?? "N/A";
    final Color riskColor = _getRiskColor(riskLevel);
    final String recommendation = widget.result["recommendation"] ?? "N/A";
    final Color recColor = _getRecommendationColor(recommendation);

    // Safe extraction of app_info map
    final Map<String, dynamic> appInfo = widget.result["app_info"] is Map<String, dynamic>
        ? widget.result["app_info"]
        : {};

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: whiteColor),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                children: [
                  const Text(
                    'CyberGuard AI',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: whiteColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 18. Dynamic Header Icon based on Trust Score
                      Icon(
                        trustScore >= 70 ? Icons.shield : Icons.warning,
                        color: trustScore >= 70 ? Colors.green : Colors.red,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        // 16. Dynamic Trust Badge Display
                        'Application Assessment (${_getTrustBadgeText(trustScore)})',
                        style: const TextStyle(
                          color: Color(0xD9FFFFFF),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Center(
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: const Color(0x14FFFFFF),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0x1FFFFFFF),
                      width: 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: currentScoreColor.withValues(alpha: 0.2),
                        blurRadius: 28,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _scoreAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(140, 140),
                            painter: _TrustScorePainter(
                              progress: _scoreAnimation.value,
                              trackColor: const Color(0x1FFFFFFF),
                              progressColor: currentScoreColor, // 17. Circular Progress Color
                              strokeWidth: 10,
                            ),
                            child: SizedBox(
                              width: 140,
                              height: 140,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // 2. Dynamic Trust Score Text
                                  Text(
                                    "${widget.result["trust_score"] ?? "N/A"}%",
                                    style: const TextStyle(
                                      color: whiteColor,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      height: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Trust Score',
                        style: TextStyle(
                          color: whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              _SectionCard(
                icon: Icons.analytics_rounded,
                title: 'Assessment Prediction',
                children: [
                  // 3. Dynamic Prediction Row
                  _buildResultRow(
                    icon: Icons.verified_user_rounded,
                    label: 'Prediction',
                    value: widget.result["prediction"] ?? "N/A",
                    valueColor: (widget.result["prediction"] == "Legitimate") ? Colors.green : Colors.red,
                  ),
                  const SizedBox(height: 12),
                  // 4. Dynamic Confidence
                  _buildResultRow(
                    icon: Icons.speed_rounded,
                    label: 'Confidence',
                    value: widget.result["confidence"] != null ? "${widget.result["confidence"]}%" : "N/A",
                    valueColor: cyanAccent,
                  ),
                  const SizedBox(height: 12),
                  // 5 & 6. Dynamic Risk Level & Color
                  _buildResultRow(
                    icon: Icons.shield_moon_rounded,
                    label: 'Risk Level',
                    value: riskLevel,
                    valueColor: riskColor,
                  ),
                  const SizedBox(height: 12),
                  // 7 & 8. Dynamic Recommendation & Color
                  _buildResultRow(
                    icon: Icons.check_circle_rounded,
                    label: 'Recommendation',
                    value: recommendation,
                    valueColor: recColor,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // 9. App Information Card (Data from backend)
              _SectionCard(
                icon: Icons.info_outline_rounded,
                title: 'Application Information',
                children: [
                  // 21. Fixed 3 positional arguments for all calls
                  _buildInfoRow(Icons.apps_rounded, 'App Name', appInfo["app_name"]?.toString() ?? "N/A"),
                  _buildInfoRow(Icons.code_rounded, 'Package Name', appInfo["package_name"]?.toString() ?? "N/A"),
                  _buildInfoRow(Icons.business_rounded, 'Developer', appInfo["developer"]?.toString() ?? "N/A"),
                  _buildInfoRow(Icons.category_rounded, 'Category', appInfo["category"]?.toString() ?? "N/A"),
                  _buildInfoRow(Icons.download_rounded, 'Downloads', appInfo["downloads"]?.toString() ?? "N/A"),
                  _buildInfoRow(Icons.star_rounded, 'Rating', appInfo["rating"] != null ? "${appInfo["rating"]} ★" : "N/A"),
                  _buildInfoRow(Icons.rate_review_rounded, 'Reviews', appInfo["reviews"]?.toString() ?? "N/A"),
                  // 10. Developer Verification
                  _buildInfoRow(
                    Icons.verified_rounded, 
                    'Developer Verified', 
                    appInfo["developer_verified"] == true ? "Verified" : (appInfo["developer_verified"] == false ? "Not Verified" : "N/A")
                  ),
                  // 11. Sensitive Permissions
                  _buildInfoRow(
                    Icons.warning_amber_rounded, 
                    'Sensitive Permissions', 
                    widget.result["contains_sensitive_permissions"] == true ? "Yes" : (widget.result["contains_sensitive_permissions"] == false ? "No" : "N/A")
                  ),
                  // 12. Permissions Count
                  _buildInfoRow(Icons.security_rounded, 'Permissions', appInfo["permissions_count"] != null ? "${appInfo["permissions_count"]}" : "N/A"),
                  // 13. App Age
                  _buildInfoRow(Icons.calendar_today_rounded, 'App Age', appInfo["app_age"] != null ? "${appInfo["app_age"]} days" : "N/A"),
                  // 14. Last Update
                  _buildInfoRow(Icons.update_rounded, 'Updated', appInfo["last_update"] != null ? "${appInfo["last_update"]}" : "N/A"),
                ],
              ),

              const SizedBox(height: 16),

              // 15. Real AI Analysis Checks from Backend
              _SectionCard(
                icon: Icons.auto_awesome_rounded,
                title: 'AI Security Analysis',
                children: _buildActualChecks(widget.result),
              ),

              const SizedBox(height: 24),

              // Action Buttons Section
              Column(
                children: [
                  // 19. Details Button: Pass entire widget.result map to DetailsScreen
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/details',   
                          arguments: widget.result,
                        );
                      },
                      icon: const Icon(Icons.analytics_outlined, color: primaryColor),
                      label: const Text(
                        'View Detailed AI Analysis',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cyanAccent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      icon: const Icon(Icons.refresh_rounded, color: whiteColor),
                      label: const Text(
                        'Analyze Another App',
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
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // 15. Helper function to generate actual analysis check items
  List<Widget> _buildActualChecks(Map<String, dynamic> result) {
    final List<Widget> items = [];
    final Map<String, dynamic> appInfo = result["app_info"] is Map<String, dynamic>
        ? result["app_info"]
        : {};

    // Check List based on actual backend dynamic responses
    if (appInfo["developer_verified"] == true) {
      items.add(_buildCheckItem('Developer Verified', isPassed: true));
    } else {
      items.add(_buildCheckItem('Developer Not Verified', isPassed: false));
    }

    if (result["contains_sensitive_permissions"] == true) {
      items.add(_buildCheckItem('Contains Sensitive Permissions', isPassed: false));
    } else {
      items.add(_buildCheckItem('Low Permission Risk', isPassed: true));
    }

    if (appInfo["app_age"] != null && (appInfo["app_age"] as num) < 30) {
      items.add(_buildCheckItem('Recently Created App', isPassed: false));
    } else if (appInfo["app_age"] != null) {
      items.add(_buildCheckItem('Established App History', isPassed: true));
    }

    if (appInfo["rating"] != null && (appInfo["rating"] as num) < 3.0) {
      items.add(_buildCheckItem('Low User Rating', isPassed: false));
    } else if (appInfo["rating"] != null) {
      items.add(_buildCheckItem('High User Rating', isPassed: true));
    }

    if (result["prediction"] == "Legitimate") {
      items.add(_buildCheckItem('Official Package Verified', isPassed: true));
    } else {
      items.add(_buildCheckItem('Suspicious Package Risk', isPassed: false));
    }

    if (items.isEmpty) {
      items.add(_buildCheckItem('No specific dynamic checks available', isPassed: true));
    }

    return items;
  }

  Widget _buildResultRow({
    required IconData icon,
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.white70),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // 21. _buildInfoRow signature strictly expecting 3 positional arguments
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: cyanAccent),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 13.5),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value.isNotEmpty ? value : "N/A", // 20. Handle missing or empty strings
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String text, {bool isPassed = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isPassed ? Colors.green : Colors.red,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPassed ? Icons.check : Icons.close,
              size: 14,
              color: primaryColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0x14FFFFFF),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: Color(0x1FFFFFFF),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF00B8D4), size: 22),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(color: Colors.white12, height: 24),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _TrustScorePainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  _TrustScorePainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TrustScorePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.progressColor != progressColor;
  }
}