import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CyberGuardRoot());
}

class CyberGuardRoot extends StatefulWidget {
  const CyberGuardRoot({super.key});

  @override
  State<CyberGuardRoot> createState() => _CyberGuardRootState();
}

class _CyberGuardRootState extends State<CyberGuardRoot> {
  ThemeMode _themeMode = ThemeMode.dark;

  void toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberGuard AI',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF0284C7),
          surface: Colors.white,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060B13),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF),
          surface: Color(0xFF111827),
        ),
      ),
      home: AuthScreen(
        onThemeToggle: toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

// -------------------------------------------------------------
// 1. AUTHENTICATION SCREEN WITH LOCAL STORAGE
// -------------------------------------------------------------
class AuthScreen extends StatefulWidget {
  final Function(bool) onThemeToggle;
  final bool isDarkMode;

  const AuthScreen({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isSignUp = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  Future<void> _submitAuth() async {
    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text.trim();
    final name = _nameController.text.trim();

    if (email.isEmpty || password.isEmpty || (isSignUp && name.isEmpty)) {
      _showSnackbar("Please fill in all required fields", Colors.orangeAccent);
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final String? usersRaw = prefs.getString('cyberguard_registered_users');
    Map<String, dynamic> users = usersRaw != null ? jsonDecode(usersRaw) : {};

    if (isSignUp) {
      if (users.containsKey(email)) {
        _showSnackbar(
          "An account with this email already exists! Please Sign In.",
          Colors.amber,
        );
        return;
      }

      users[email] = {'name': name, 'email': email, 'password': password};
      await prefs.setString('cyberguard_registered_users', jsonEncode(users));
      _showSnackbar(
        "Account created successfully! Welcome, $name",
        const Color(0xFF10B981),
      );
      _navigateToDashboard(name, email);
    } else {
      if (!users.containsKey(email)) {
        _showSnackbar(
          "User does not exist. Please create an account first.",
          Colors.redAccent,
        );
        return;
      }

      final userData = users[email];
      if (userData['password'] != password) {
        _showSnackbar(
          "Incorrect password. Please verify and try again.",
          Colors.redAccent,
        );
        return;
      }

      final loggedInName = userData['name'] ?? "Security Analyst";
      _navigateToDashboard(loggedInName, email);
    }
  }

  void _navigateToDashboard(String name, String email) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => CyberGuardDashboard(
          userName: name,
          userEmail: email,
          onThemeToggle: widget.onThemeToggle,
          isDarkMode: widget.isDarkMode,
        ),
      ),
    );
  }

  void _showSnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF060B13)
          : const Color(0xFFF1F5F9),
      body: Stack(
        children: [
          // Background Ambient Glow Orbs
          Positioned(
            top: -120,
            right: -120,
            child: IgnorePointer(
              child: Container(
                width: 420,
                height: 420,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? const Color(0xFF00E5FF).withValues(alpha: 0.14)
                      : const Color(0xFF0284C7).withValues(alpha: 0.08),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -140,
            left: -140,
            child: IgnorePointer(
              child: Container(
                width: 440,
                height: 440,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? const Color(0xFF1E3A8A).withValues(alpha: 0.22)
                      : const Color(0xFF3B82F6).withValues(alpha: 0.08),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF111827).withValues(alpha: 0.9)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isDark ? Colors.white10 : Colors.black12,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00E5FF).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF00E5FF).withValues(alpha: 0.3),
                              ),
                            ),
                            child: const Icon(
                              Icons.shield_outlined,
                              color: Color(0xFF00E5FF),
                              size: 36,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "CyberGuard AI",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.orbitron(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isSignUp
                              ? "Create your security workspace account"
                              : "Sign in to access app threat intelligence",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 24),

                        if (isSignUp) ...[
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: "Full Name",
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                size: 20,
                                color: Color(0xFF00E5FF),
                              ),
                              filled: true,
                              fillColor: isDark
                                  ? const Color(0xFF0A0F1D)
                                  : const Color(0xFFF8FAFC),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],

                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: "Email Address",
                            prefixIcon: const Icon(
                              Icons.email_outlined,
                              size: 20,
                              color: Color(0xFF00E5FF),
                            ),
                            filled: true,
                            fillColor: isDark
                                ? const Color(0xFF0A0F1D)
                                : const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              size: 20,
                              color: Color(0xFF00E5FF),
                            ),
                            filled: true,
                            fillColor: isDark
                                ? const Color(0xFF0A0F1D)
                                : const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),

                        SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _submitAuth,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00E5FF),
                              foregroundColor: const Color(0xFF070B14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              isSignUp ? "Create Account" : "Sign In",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        TextButton(
                          onPressed: () {
                            setState(() => isSignUp = !isSignUp);
                          },
                          child: Text(
                            isSignUp
                                ? "Already have an account? Sign In"
                                : "Don't have an account? Sign Up",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF00E5FF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// 2. MAIN DASHBOARD SCREEN
// -------------------------------------------------------------
class CyberGuardDashboard extends StatefulWidget {
  final String userName;
  final String userEmail;
  final Function(bool) onThemeToggle;
  final bool isDarkMode;

  const CyberGuardDashboard({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<CyberGuardDashboard> createState() => _CyberGuardDashboardState();
}

class _CyberGuardDashboardState extends State<CyberGuardDashboard> {
  final TextEditingController _appNameController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _websiteUrlController = TextEditingController();

  int _selectedTab = 0; // 0: Mobile App / Play Store, 1: Website URL Detection
  bool _isLoading = false;
  Map<String, dynamic>? _result;
  String? _errorMessage;
  List<Map<String, dynamic>> _scanHistory = [];
  late bool _isDark;

  @override
  void initState() {
    super.initState();
    _isDark = widget.isDarkMode;
    _loadHistory();
  }

  @override
  void dispose() {
    _appNameController.dispose();
    _urlController.dispose();
    _websiteUrlController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getString('cyberguard_history');
    if (historyJson != null) {
      setState(() {
        _scanHistory = List<Map<String, dynamic>>.from(jsonDecode(historyJson));
      });
    }
  }

  Future<void> _saveToHistory(Map<String, dynamic> result) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _scanHistory.insert(0, {
        'app_name': result['app_name'],
        'package_name': result['package_name'],
        'trust_score': result['trust_score'],
        'risk_level': result['risk_level'],
        'scan_type': result['scan_type'] ?? (_selectedTab == 1 ? 'url' : 'app'),
        'date':
            "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}",
      });
    });
    await prefs.setString('cyberguard_history', jsonEncode(_scanHistory));
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cyberguard_history');
    setState(() => _scanHistory.clear());
  }

  Future<void> _analyzeApplication() async {
    if (_selectedTab == 0) {
      final url = _urlController.text.trim();
      final appName = _appNameController.text.trim();

      if (url.isEmpty) {
        _showValidationSnackbar(
          "Please enter a valid Google Play Store URL or Package ID",
        );
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _result = null;
      });

      try {
        final response = await http.post(
          Uri.parse('http://127.0.0.1:5000/predict'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'app_name': appName, 'url': url}),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          setState(() => _result = data);
          _saveToHistory(data);
        } else {
          setState(
            () => _errorMessage =
                "Server responded with error: ${response.statusCode}",
          );
        }
      } catch (e) {
        setState(
          () => _errorMessage =
              "Unable to connect to backend. Please ensure Python server is running.",
        );
      } finally {
        setState(() => _isLoading = false);
      }
    } else {
      final websiteUrl = _websiteUrlController.text.trim();

      if (websiteUrl.isEmpty) {
        _showValidationSnackbar(
          "Please enter a target website or phishing URL to analyze",
        );
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _result = null;
      });

      try {
        final response = await http.post(
          Uri.parse('http://127.0.0.1:5000/analyze/url'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'url': websiteUrl}),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          setState(() => _result = data);
          _saveToHistory(data);
        } else {
          setState(
            () => _errorMessage =
                "Server responded with error: ${response.statusCode}",
          );
        }
      } catch (e) {
        setState(
          () => _errorMessage =
              "Unable to connect to backend. Please ensure Python server is running.",
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showValidationSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.redAccent.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(num score) {
    if (score >= 80) return const Color(0xFF10B981);
    if (score >= 50) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  void _openProfileSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _isDark ? const Color(0xFF111827) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: const Color(0xFF00E5FF),
                    child: Text(
                      widget.userName.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.userName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    widget.userEmail,
                    style: TextStyle(
                      fontSize: 13,
                      color: _isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                  const Divider(height: 30),

                  ListTile(
                    leading: Icon(
                      _isDark ? Icons.dark_mode : Icons.light_mode,
                      color: const Color(0xFF00E5FF),
                    ),
                    title: const Text("Dark Theme (Black / White)"),
                    trailing: Switch(
                      value: _isDark,
                      activeThumbColor: const Color(0xFF00E5FF),
                      onChanged: (val) {
                        setSheetState(() => _isDark = val);
                        setState(() => _isDark = val);
                        widget.onThemeToggle(val);
                      },
                    ),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.delete_sweep_outlined,
                      color: Colors.redAccent,
                    ),
                    title: const Text("Clear Scan History"),
                    onTap: () {
                      _clearHistory();
                      Navigator.pop(ctx);
                    },
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: Colors.grey,
                    ),
                    title: const Text("Sign Out"),
                    onTap: () {
                      Navigator.pop(ctx);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AuthScreen(
                            onThemeToggle: widget.onThemeToggle,
                            isDarkMode: _isDark,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDark
          ? const Color(0xFF060B13)
          : const Color(0xFFF1F5F9),
      body: Stack(
        children: [
          // 1. TOP-RIGHT AMBIENT CIRCULAR ORB
          Positioned(
            top: -120,
            right: -120,
            child: IgnorePointer(
              child: Container(
                width: 420,
                height: 420,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isDark
                      ? const Color(0xFF00E5FF).withValues(alpha: 0.14)
                      : const Color(0xFF0284C7).withValues(alpha: 0.08),
                ),
              ),
            ),
          ),

          // 2. BOTTOM-LEFT AMBIENT CIRCULAR ORB
          Positioned(
            bottom: -140,
            left: -140,
            child: IgnorePointer(
              child: Container(
                width: 440,
                height: 440,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isDark
                      ? const Color(0xFF1E3A8A).withValues(alpha: 0.22)
                      : const Color(0xFF3B82F6).withValues(alpha: 0.08),
                ),
              ),
            ),
          ),

          // Foreground Content
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 20.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeader(),
                            const SizedBox(height: 28),
                            _buildInputCard(),
                            const SizedBox(height: 24),
                            if (_errorMessage != null) _buildErrorBanner(),
                            if (_isLoading) _buildLoadingCard(),
                            if (_result != null && !_isLoading)
                              _buildResultSection(),
                            const SizedBox(height: 32),
                            _buildHistorySection(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF00E5FF).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF00E5FF).withValues(alpha: 0.3),
                ),
              ),
              child: const Icon(
                Icons.shield_outlined,
                color: Color(0xFF00E5FF),
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "CyberGuard AI",
                  style: GoogleFonts.orbitron(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  "Real-Time App Impersonation & Malware Intelligence",
                  style: TextStyle(
                    fontSize: 12,
                    color: _isDark ? Colors.white54 : Colors.black54,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.4),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(radius: 4, backgroundColor: Color(0xFF10B981)),
                  SizedBox(width: 6),
                  Text(
                    "ENGINE LIVE",
                    style: TextStyle(
                      color: Color(0xFF10B981),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              borderRadius: BorderRadius.circular(25),
              onTap: _openProfileSettings,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00E5FF).withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: const Color(0xFF00E5FF),
                  child: Text(
                    widget.userName.substring(0, 1).toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF070B14),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildTabSelector() {
    return Container(
      decoration: BoxDecoration(
        color: _isDark ? const Color(0xFF0A0F1D) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black12,
        ),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: _buildTabOption(
              index: 0,
              label: "Mobile App / Play Store",
              icon: Icons.android,
            ),
          ),
          Expanded(
            child: _buildTabOption(
              index: 1,
              label: "Website URL Detection",
              icon: Icons.language,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabOption({
    required int index,
    required String label,
    required IconData icon,
  }) {
    final isSelected = _selectedTab == index;
    const activeColor = Color(0xFF00E5FF);

    return InkWell(
      onTap: () {
        if (_selectedTab != index) {
          setState(() {
            _selectedTab = index;
            _errorMessage = null;
          });
        }
      },
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? (_isDark
                    ? activeColor.withValues(alpha: 0.16)
                    : const Color(0xFF0284C7).withValues(alpha: 0.12))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(
                  color: _isDark
                      ? activeColor.withValues(alpha: 0.5)
                      : const Color(0xFF0284C7).withValues(alpha: 0.4),
                  width: 1.2,
                )
              : Border.all(color: Colors.transparent, width: 1.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected
                  ? (_isDark ? activeColor : const Color(0xFF0284C7))
                  : (_isDark ? Colors.white54 : Colors.black54),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? (_isDark ? activeColor : const Color(0xFF0284C7))
                      : (_isDark ? Colors.white70 : Colors.black87),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: _isDark
            ? const Color(0xFF111827).withValues(alpha: 0.85)
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black12,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Scan & Verify Application",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            _selectedTab == 0
                ? "Input the Play Store package details to inspect live metrics, developer legitimacy, and risk indices."
                : "Enter a domain or website URL to analyze SSL encryption, brand spoofing, and phishing threat score.",
            style: TextStyle(
              fontSize: 12.5,
              color: _isDark ? Colors.white54 : Colors.black54,
            ),
          ),
          const SizedBox(height: 18),

          _buildTabSelector(),
          const SizedBox(height: 20),

          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: _selectedTab == 0
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: Column(
              key: const ValueKey('mobile_app_fields'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Claimed App Name (Optional)",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _appNameController,
                  style: const TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    hintText: "e.g., WhatsApp",
                    hintStyle: TextStyle(
                      fontSize: 13.5,
                      color: _isDark ? Colors.white38 : Colors.black38,
                    ),
                    prefixIcon: const Icon(
                      Icons.apps_rounded,
                      color: Color(0xFF00E5FF),
                      size: 20,
                    ),
                    filled: true,
                    fillColor: _isDark
                        ? const Color(0xFF0A0F1D)
                        : const Color(0xFFF8FAFC),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black12,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF00E5FF),
                        width: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Google Play Store Link or Package ID *",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _urlController,
                  style: const TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    hintText:
                        "https://play.google.com/store/apps/details?id=com.whatsapp",
                    hintStyle: TextStyle(
                      fontSize: 13.5,
                      color: _isDark ? Colors.white38 : Colors.black38,
                    ),
                    prefixIcon: const Icon(
                      Icons.link_rounded,
                      color: Color(0xFF00E5FF),
                      size: 20,
                    ),
                    filled: true,
                    fillColor: _isDark
                        ? const Color(0xFF0A0F1D)
                        : const Color(0xFFF8FAFC),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black12,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF00E5FF),
                        width: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            secondChild: Column(
              key: const ValueKey('website_url_fields'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Target Website / Phishing URL *",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _websiteUrlController,
                  style: const TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    hintText: "https://example-phishing.com or domain.com",
                    hintStyle: TextStyle(
                      fontSize: 13.5,
                      color: _isDark ? Colors.white38 : Colors.black38,
                    ),
                    prefixIcon: const Icon(
                      Icons.public,
                      color: Color(0xFF00E5FF),
                      size: 20,
                    ),
                    filled: true,
                    fillColor: _isDark
                        ? const Color(0xFF0A0F1D)
                        : const Color(0xFFF8FAFC),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black12,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF00E5FF),
                        width: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _analyzeApplication,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E5FF),
                foregroundColor: const Color(0xFF070B14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFF070B14),
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.radar_rounded, size: 20),
                        SizedBox(width: 8),
                        Text(
                          "Run Deep Threat Analysis",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildLoadingCard() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: BoxDecoration(
        color: _isDark ? const Color(0xFF111827) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black12,
        ),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(
            color: Color(0xFF00E5FF),
            strokeWidth: 3,
          ),
          const SizedBox(height: 18),
          Text(
            _selectedTab == 0
                ? "Scraping Live Metadata & Running Model Heuristics..."
                : "Scanning Domain Security, SSL & Phishing Indicators...",
            style: TextStyle(
              color: _isDark ? Colors.white70 : Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ).animate().fadeIn();
  }

  Widget _buildErrorBanner() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: Colors.redAccent,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _errorMessage!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 13),
            ),
          ),
        ],
      ),
    ).animate().shake(duration: 400.ms);
  }

  Widget _buildResultSection() {
    final num trustScore = _result!['trust_score'] ?? 0;
    final statusColor = _getStatusColor(trustScore);
    final String riskLevel = _result!['risk_level'] ?? 'UNKNOWN';
    final List<dynamic> factors = _result!['risk_factors'] ?? [];
    final bool isUrlScan = _result!['scan_type'] == 'url';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _isDark ? const Color(0xFF111827) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: statusColor.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.12),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _result!['app_name'] ?? 'Analysis Result',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUrlScan
                          ? "Target URL: ${_result!['package_name'] ?? 'N/A'}"
                          : "Package: ${_result!['package_name'] ?? 'N/A'}",
                      style: TextStyle(
                        fontSize: 12.5,
                        color: _isDark ? Colors.white54 : Colors.black54,
                      ),
                    ),
                    Text(
                      isUrlScan
                          ? "Protocol: ${_result!['developer'] ?? 'N/A'}"
                          : "Developer: ${_result!['developer'] ?? 'Unknown'}",
                      style: TextStyle(
                        fontSize: 12.5,
                        color: _isDark ? Colors.white54 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor.withValues(alpha: 0.4)),
                ),
                child: Text(
                  riskLevel,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _isDark
                  ? const Color(0xFF0A0F1D)
                  : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCircularScore(trustScore, statusColor),
                if (isUrlScan) ...[
                  _buildStatMetric(
                    "Protocol",
                    "${_result!['installs'] ?? 'HTTPS'}",
                    Icons.lock_outline_rounded,
                  ),
                  _buildStatMetric(
                    "Risk Rating",
                    "${_result!['rating'] ?? 0.0} / 5.0",
                    Icons.shield_outlined,
                  ),
                  _buildStatMetric(
                    "Category",
                    "${_result!['category'] ?? 'Web Threat'}",
                    Icons.language_rounded,
                  ),
                ] else ...[
                  _buildStatMetric(
                    "Installs",
                    "${_result!['installs'] ?? 'N/A'}",
                    Icons.download_rounded,
                  ),
                  _buildStatMetric(
                    "Rating",
                    "${_result!['rating'] ?? 0.0} ★",
                    Icons.star_rounded,
                  ),
                  _buildStatMetric(
                    "Category",
                    "${_result!['category'] ?? 'General'}",
                    Icons.category_rounded,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Threat Assessment & Breakdown",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...factors.map(
            (factor) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: _isDark
                    ? const Color(0xFF0A0F1D)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : Colors.black12,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _result!['is_fake'] == true
                        ? Icons.dangerous_outlined
                        : Icons.verified_user_outlined,
                    color: statusColor,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      factor.toString(),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildCircularScore(num score, Color color) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 70,
              height: 70,
              child: CircularProgressIndicator(
                value: score / 100,
                strokeWidth: 6,
                backgroundColor: _isDark ? Colors.white10 : Colors.black12,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            Text(
              "${score.toInt()}%",
              style: TextStyle(
                color: color,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          "Trust Score",
          style: TextStyle(
            fontSize: 11,
            color: _isDark ? Colors.white54 : Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildStatMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF00E5FF), size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: _isDark ? Colors.white54 : Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Prediction History",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            if (_scanHistory.isNotEmpty)
              TextButton(
                onPressed: _clearHistory,
                child: const Text(
                  "Clear History",
                  style: TextStyle(color: Colors.redAccent, fontSize: 13),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (_scanHistory.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _isDark
                  ? const Color(0xFF111827).withValues(alpha: 0.6)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isDark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black12,
              ),
            ),
            child: Text(
              "No previous scans recorded yet.",
              style: TextStyle(
                color: _isDark ? Colors.white38 : Colors.black38,
                fontSize: 13,
              ),
            ),
          )
        else
          ..._scanHistory.map((item) {
            final score = item['trust_score'] ?? 0;
            final color = _getStatusColor(score);
            final bool isUrlItem = item['scan_type'] == 'url';
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _isDark ? const Color(0xFF111827) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.black12,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isUrlItem
                          ? Icons.language_rounded
                          : Icons.history_rounded,
                      color: color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['app_name'] ?? 'App',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item['package_name'] ?? '',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: _isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      "${score.toInt()}%",
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
