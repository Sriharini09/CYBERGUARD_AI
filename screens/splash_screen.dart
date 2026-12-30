import 'package:flutter/material.dart';
import 'home_screen.dart';

/// CyberGuard AI - Material 3 Splash Screen Widget
/// 
/// Theme: Deep Blue (#0B3D91), White, and Cybersecurity Green (#00E676) accents.
/// Features:
/// - Smooth fade-in and subtle scale-in animations for logo, title, and subtitle
/// - Material 3 design tokens & rounded shield container
/// - Responsive layout with layout bounds and clean spacing
/// - Minimalist CircularProgressIndicator at the bottom
class CyberGuardSplashScreen extends StatefulWidget {
  const CyberGuardSplashScreen({super.key});

  @override
  State<CyberGuardSplashScreen> createState() => _CyberGuardSplashScreenState();
}

class _CyberGuardSplashScreenState extends State<CyberGuardSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleAnimation;

  @override
void initState() {
  super.initState();

  // Initialize animation controller for smooth 1.2 second entrance
  _animationController = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  );

  // Fade-in animation
  _fadeInAnimation = CurvedAnimation(
    parent: _animationController,
    curve: Curves.easeOutCubic,
  );

  // Scale animation
  _scaleAnimation = Tween<double>(
    begin: 0.85,
    end: 1.0,
  ).animate(
    CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ),
  );

  // Start animation
  _animationController.forward();

  // Navigate to Home Screen after 3 seconds
  Future.delayed(const Duration(seconds: 3), () {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    }
  });
}

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Deep Blue base color: #0B3D91
    const deepBlue = Color(0xFF0B3D91);
    // Cybersecurity Green accent color: #00E676
    const greenAccent = Color(0xFF00E676);

    return Scaffold(
      backgroundColor: deepBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Center Section: Shield Logo, Title, and Subtitle
              FadeTransition(
                opacity: _fadeInAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Shield Logo Placeholder Container with Scale Transition
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: greenAccent.withValues(alpha: 0.4),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: greenAccent.withValues(alpha: 0.15),
                              blurRadius: 24,
                              spreadRadius: 4,
                            ),
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.25),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Glowing background shield aura
                              Icon(
                                Icons.shield_rounded,
                                size: 72,
                                color: greenAccent.withValues(alpha: 0.2),
                              ),
                              // Primary Shield Icon
                              const Icon(
                                Icons.shield_outlined,
                                size: 64,
                                color: Colors.white,
                              ),
                              // Security Check / AI Accent Icon Overlay
                              const Positioned(
                                child: Icon(
                                  Icons.verified_user_rounded,
                                  size: 32,
                                  color: greenAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // App Title
                    const Text(
                      'CyberGuard AI',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    Text(
                      'Intelligent Mobile App Trust Assessment',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.8),
                        letterSpacing: 0.2,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 3),

              // Bottom Section: CircularProgressIndicator & Status Label
              FadeTransition(
                opacity: _fadeInAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Material 3 Circular Progress Indicator with Green Accent
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        strokeWidth: 3.0,
                        valueColor: AlwaysStoppedAnimation<Color>(greenAccent),
                        backgroundColor: Colors.white.withValues(alpha: 0.15),
                        strokeCap: StrokeCap.round,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Subtle Trust & Security Tag
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.lock_outline_rounded,
                          size: 14,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Secured & Encrypted',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.6),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
