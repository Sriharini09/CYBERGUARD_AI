import 'dart:async';
import 'package:flutter/material.dart';
import 'result_screen.dart'; // Add this import at top
import '../services/api_service.dart';

/// CyberGuard AI Loading Screen
/// Receives appName and appUrl from HomeScreen
class LoadingScreen extends StatefulWidget {
  final String appName;
  final String appUrl;

  const LoadingScreen({
    super.key,
    required this.appName,
    required this.appUrl,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState(); 
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _shieldController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  final List<String> _statusMessages = [
    'Fetching Play Store Information',
    'Checking Developer Verification',
    'Extracting Application Metadata',
    'Evaluating Permissions',
    'Running AI Trust Assessment',
    'Calculating Trust Score',
    'Preparing Security Report',
  ];

  int _completedStepIndex = -1;
  Timer? _stepTimer;

  @override
  void initState() {
    super.initState();

    // Shield scale and fade pulse animation
    _shieldController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(
        parent: _shieldController,
        curve: Curves.easeInOut,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _shieldController,
        curve: Curves.easeInOut,
      ),
    );

    // Sequence status message playback
    _startStatusSequence();
    
    _predictApplication();
  }
Future<void> _predictApplication() async {
  try {
    final result = await ApiService.predictApp(
      appName: widget.appName,
      url: widget.appUrl,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => CyberGuardResultScreen(
          result: result,
        ),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Prediction Failed: $e"),
      ),
    );

    Navigator.pop(context);
  }
}
  void _startStatusSequence() {
    _completedStepIndex = -1;
    _stepTimer?.cancel();

    _stepTimer = Timer.periodic(
      const Duration(milliseconds: 1200),
      (timer) {
        if (_completedStepIndex < _statusMessages.length - 1) {
          setState(() {
            _completedStepIndex++;
          });
        } else {
          timer.cancel();
          
          // Trigger navigation to ResultScreen
          if (mounted) {
            Navigator.pushReplacementNamed(
              context,
              '/result',
              arguments: {
                'appName': widget.appName,
                'appUrl': widget.appUrl,
              },
            );
          }
        }
      },
    );
  }
  @override
  void dispose() {
    _shieldController.dispose();
    _stepTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0B3D91); // Deep Blue
    const cyanAccent = Color(0xFF00E5FF); // Electric Cyan
    const whiteColor = Colors.white;

    // Fallback display text if inputs were left blank
    final targetAppText = widget.appName.isNotEmpty
        ? widget.appName
        : (widget.appUrl.isNotEmpty ? widget.appUrl : 'Mobile Application');

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),

              // Top & Center Branding Area
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated Shield Icon
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        padding: const EdgeInsets.all(28.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteColor.withValues(alpha: 0.08),
                          border: Border.all(
                            color: cyanAccent.withValues(alpha: 0.4),
                            width: 2.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: cyanAccent.withValues(alpha: 0.25),
                              blurRadius: 30,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.security_rounded,
                          size: 80.0,
                          color: cyanAccent,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Title: CyberGuard AI
                  const Text(
                    'CyberGuard AI',
                    style: TextStyle(
                      color: whiteColor,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Subtitle displaying passed App Name or URL
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: cyanAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Analyzing $targetAppText...',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: whiteColor.withValues(alpha: 0.85),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Material 3 CircularProgressIndicator
                  const SizedBox(
                    width: 44,
                    height: 44,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(cyanAccent),
                      strokeWidth: 3.5,
                      backgroundColor: Colors.white24,
                    ),
                  ),
                ],
              ),

              // Animated Status List in Material 3 Card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Card(
                    color: whiteColor.withValues(alpha: 0.07),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: whiteColor.withValues(alpha: 0.12),
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _statusMessages.length,
                        separatorBuilder: (context, index) => Divider(
                          color: whiteColor.withValues(alpha: 0.06),
                          height: 12,
                        ),
                        itemBuilder: (context, index) {
                          final isDone = index <= _completedStepIndex;
                          final isCurrent = index == _completedStepIndex + 1;

                          return AnimatedOpacity(
                            duration: const Duration(milliseconds: 350),
                            opacity: isDone || isCurrent ? 1.0 : 0.35,
                            child: Row(
                              children: [
                                // Checkmark Icon or Dot
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDone
                                        ? cyanAccent
                                        : (isCurrent
                                            ? cyanAccent.withValues(alpha: 0.2)
                                            : Colors.transparent),
                                    border: isDone
                                        ? null
                                        : Border.all(
                                            color: isCurrent
                                                ? cyanAccent
                                                : whiteColor.withValues(alpha: 0.3),
                                            width: 1.5,
                                          ),
                                  ),
                                  child: isDone
                                      ? const Icon(
                                          Icons.check,
                                          size: 16,
                                          color: primaryColor,
                                        )
                                      : (isCurrent
                                          ? Center(
                                              child: Container(
                                                width: 8,
                                                height: 8,
                                                decoration: const BoxDecoration(
                                                  color: cyanAccent,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            )
                                          : null),
                                ),
                                const SizedBox(width: 14),

                                // Status Message Text
                                Expanded(
                                  child: Text(
                                    '${isDone ? "✔ " : ""}${_statusMessages[index]}',
                                    style: TextStyle(
                                      color: isDone
                                          ? whiteColor
                                          : (isCurrent
                                              ? cyanAccent
                                              : whiteColor.withValues(alpha: 0.5)),
                                      fontSize: 14,
                                      fontWeight: isDone || isCurrent
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom Footer Text
              Column(
                children: [
                  Text(
                    'Please wait...',
                    style: TextStyle(
                      color: whiteColor.withValues(alpha: 0.9),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'This may take a few seconds.',
                    style: TextStyle(
                      color: whiteColor.withValues(alpha: 0.65),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}