import 'package:flutter/material.dart';

/// CyberGuard AI - Analysis History Screen
/// File: history_screen.dart
void main() {
  runApp(const CyberGuardHistoryApp());
}

class CyberGuardHistoryApp extends StatelessWidget {
  const CyberGuardHistoryApp({super.key});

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
      home: const CyberGuardHistoryScreen(),
    );
  }
}

class HistoryItem {
  final String id;
  final String name;
  final String packageName;
  final int trustScore;
  final String prediction;
  final String riskLevel; // 'Low Risk', 'Medium Risk', 'High Risk'
  final String dateTime;
  final IconData icon;

  HistoryItem({
    required this.id,
    required this.name,
    required this.packageName,
    required this.trustScore,
    required this.prediction,
    required this.riskLevel,
    required this.dateTime,
    required this.icon,
  });
}

class CyberGuardHistoryScreen extends StatefulWidget {
  const CyberGuardHistoryScreen({super.key});

  @override
  State<CyberGuardHistoryScreen> createState() => _CyberGuardHistoryScreenState();
}

class _CyberGuardHistoryScreenState extends State<CyberGuardHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All'; // 'All', 'Safe', 'Medium Risk', 'High Risk'
  String _searchQuery = '';

  final List<HistoryItem> _historyItems = [
    HistoryItem(
      id: '1',
      name: 'WhatsApp Messenger',
      packageName: 'com.whatsapp',
      trustScore: 95,
      prediction: 'Legitimate',
      riskLevel: 'Low Risk',
      dateTime: '24 Jul 2026 • 10:45 AM',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    HistoryItem(
      id: '2',
      name: 'Instagram',
      packageName: 'com.instagram.android',
      trustScore: 93,
      prediction: 'Legitimate',
      riskLevel: 'Low Risk',
      dateTime: '24 Jul 2026 • 09:30 AM',
      icon: Icons.camera_alt_outlined,
    ),
    HistoryItem(
      id: '3',
      name: 'Fake WhatsApp Premium',
      packageName: 'com.whatsapp.gold.phish',
      trustScore: 22,
      prediction: 'High Risk',
      riskLevel: 'High Risk',
      dateTime: '23 Jul 2026 • 08:15 PM',
      icon: Icons.g_translate_rounded,
    ),
    HistoryItem(
      id: '4',
      name: 'Telegram Messenger',
      packageName: 'org.telegram.messenger',
      trustScore: 91,
      prediction: 'Safe',
      riskLevel: 'Low Risk',
      dateTime: '22 Jul 2026 • 04:20 PM',
      icon: Icons.send_rounded,
    ),
    HistoryItem(
      id: '5',
      name: 'Mobile Banking Portal',
      packageName: 'com.banking.secure.auth',
      trustScore: 68,
      prediction: 'Medium Risk',
      riskLevel: 'Medium Risk',
      dateTime: '21 Jul 2026 • 11:10 AM',
      icon: Icons.account_balance_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HistoryItem> get _filteredList {
    return _historyItems.where((item) {
      final matchesQuery = item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.packageName.toLowerCase().contains(_searchQuery.toLowerCase());

      if (_selectedFilter == 'All') return matchesQuery;
      if (_selectedFilter == 'Safe') {
        return matchesQuery && (item.riskLevel == 'Low Risk' || item.prediction == 'Safe' || item.prediction == 'Legitimate');
      }
      if (_selectedFilter == 'Medium Risk') return matchesQuery && item.riskLevel == 'Medium Risk';
      if (_selectedFilter == 'High Risk') return matchesQuery && item.riskLevel == 'High Risk';

      return matchesQuery;
    }).toList();
  }

  void _confirmClearAllHistory() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0B3D91),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: const Color(0xFF00B8D4).withValues(alpha: 0.4)),
          ),
          title: const Row(
            children: [
              Icon(Icons.delete_forever_rounded, color: Color(0xFFEF4444)),
              SizedBox(width: 8),
              Text('Clear History?', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: const Text(
            'Are you sure you want to delete all analysis history? This action cannot be undone.',
            style: TextStyle(color: Colors.white70, fontSize: 13.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel', style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                setState(() {
                  _historyItems.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All history items deleted.'),
                    backgroundColor: Color(0xFFEF4444),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text('Clear All', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _deleteSingleItem(HistoryItem item) {
    setState(() {
      _historyItems.removeWhere((element) => element.id == item.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} removed from history.'),
        backgroundColor: const Color(0xFF00B8D4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _analyzeAgain(HistoryItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Re-analyzing ${item.name}...'),
        backgroundColor: const Color(0xFF22C55E),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0B3D91);
    const cyanAccent = Color(0xFF00B8D4);
    const whiteColor = Colors.white;

    final filtered = _filteredList;

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: cyanAccent.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(color: cyanAccent.withValues(alpha: 0.4)),
              ),
              child: const Icon(Icons.shield_outlined, color: cyanAccent, size: 20),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CyberGuard AI', style: TextStyle(color: whiteColor, fontSize: 18, fontWeight: FontWeight.w800,)),
                Text('Analysis History', style: TextStyle(color: cyanAccent, fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Clear All History',
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.white70),
            onPressed: _historyItems.isEmpty ? null : _confirmClearAllHistory,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header Stats & Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Column(
                children: [
                  // Total Scans Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Analyses: 35',
                        style: TextStyle(
                          color: whiteColor.withValues(alpha: 0.9),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: cyanAccent.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: cyanAccent.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          '${_historyItems.length} Saved Records',
                          style: const TextStyle(color: cyanAccent, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Search Bar
                  buildSearchBar(cyanAccent, whiteColor),

                  const SizedBox(height: 12),

                  // Filter Chips Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        buildFilterChip('All', cyanAccent),
                        const SizedBox(width: 8),
                        buildFilterChip('Safe', const Color(0xFF22C55E)),
                        const SizedBox(width: 8),
                        buildFilterChip('Medium Risk', const Color(0xFFF59E0B)),
                        const SizedBox(width: 8),
                        buildFilterChip('High Risk', const Color(0xFFEF4444)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // History List or Empty State
            Expanded(
              child: filtered.isEmpty
                  ? buildEmptyState(cyanAccent, whiteColor)
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Dismissible(
                            key: ValueKey(item.id),
                            background: Container(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(left: 20.0),
                              decoration: BoxDecoration(
                                color: cyanAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.refresh_rounded, color: cyanAccent),
                                  SizedBox(width: 8),
                                  Text('Re-analyze', style: TextStyle(color: cyanAccent, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            secondaryBackground: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20.0),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEF4444).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text('Delete', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.bold)),
                                  SizedBox(width: 8),
                                  Icon(Icons.delete_outline_rounded, color: Color(0xFFEF4444)),
                                ],
                              ),
                            ),
                            confirmDismiss: (direction) async {
                              if (direction == DismissDirection.startToEnd) {
                                _analyzeAgain(item);
                                return false; // Prevents swipe dismiss for re-analyze
                              }
                              return true; // Allows swipe dismiss for delete
                            },
                            onDismissed: (direction) {
                              if (direction == DismissDirection.endToStart) {
                                _deleteSingleItem(item);
                              }
                            },
                            child: buildHistoryCard(item, cyanAccent, whiteColor),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widget: buildSearchBar() ---
  Widget buildSearchBar(Color cyanAccent, Color whiteColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: whiteColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: whiteColor.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: Colors.white54, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
              style: TextStyle(color: whiteColor, fontSize: 13.5),
              decoration: const InputDecoration(
                hintText: 'Search application...',
                hintStyle: TextStyle(color: Colors.white38, fontSize: 13.5),
                border: InputBorder.none,
              ),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                });
              },
              child: const Icon(Icons.close_rounded, color: Colors.white54, size: 18),
            )
          else
            const Icon(Icons.filter_list_rounded, color: Color(0xFF00B8D4), size: 20),
        ],
      ),
    );
  }

  // --- Helper Widget: buildFilterChip() ---
  Widget buildFilterChip(String label, Color activeColor) {
    final isSelected = _selectedFilter == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedFilter = label;
          });
        }
      },
      selectedColor: activeColor.withValues(alpha: 0.25),
      backgroundColor: Colors.white.withValues(alpha: 0.06),
      labelStyle: TextStyle(
        color: isSelected ? activeColor : Colors.white70,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        fontSize: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? activeColor : Colors.white.withValues(alpha: 0.12),
          width: isSelected ? 1.5 : 1.0,
        ),
      ),
      showCheckmark: false,
    );
  }

  // --- Helper Widget: buildHistoryCard() ---
  Widget buildHistoryCard(HistoryItem item, Color cyanAccent, Color whiteColor) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: cyanAccent.withValues(alpha: 0.1),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cyanAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: cyanAccent.withValues(alpha: 0.3)),
                ),
                child: Icon(item.icon, color: cyanAccent, size: 22),
              ),

              const SizedBox(width: 12),

              // Title and Package Name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        color: whiteColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.packageName,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),

              // Popup Action Menu
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded, color: Colors.white54, size: 20),
                color: const Color(0xFF0B3D91),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: cyanAccent.withValues(alpha: 0.3)),
                ),
                onSelected: (value) {
                  if (value == 'details') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Viewing details for ${item.name}'), backgroundColor: cyanAccent),
                    );
                  } else if (value == 'reanalyze') {
                    _analyzeAgain(item);
                  } else if (value == 'delete') {
                    _deleteSingleItem(item);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'details',
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded, color: Color(0xFF00B8D4), size: 18),
                        SizedBox(width: 8),
                        Text('View Details', style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'reanalyze',
                    child: Row(
                      children: [
                        Icon(Icons.refresh_rounded, color: Color(0xFF22C55E), size: 18),
                        SizedBox(width: 8),
                        Text('Analyze Again', style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline_rounded, color: Color(0xFFEF4444), size: 18),
                        SizedBox(width: 8),
                        Text('Delete', style: TextStyle(color: Color(0xFFEF4444), fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 12),

          // Prediction & Trust Score Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Prediction', style: TextStyle(color: Colors.white54, fontSize: 11)),
                  const SizedBox(height: 2),
                  Text(
                    item.prediction,
                    style: TextStyle(
                      color: whiteColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text('Trust Score', style: TextStyle(color: Colors.white54, fontSize: 11)),
                  const SizedBox(height: 2),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${item.trustScore}',
                          style: TextStyle(
                            color: item.trustScore > 80
                                ? const Color(0xFF22C55E)
                                : item.trustScore > 50
                                    ? const Color(0xFFF59E0B)
                                    : const Color(0xFFEF4444),
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const TextSpan(
                          text: ' / 100',
                          style: TextStyle(color: Colors.white38, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Status Badge Helper
              buildStatusBadge(item.riskLevel),
            ],
          ),

          const SizedBox(height: 10),

          // Date & Time Footer
          Text(
            item.dateTime,
            style: const TextStyle(color: Colors.white38, fontSize: 10.5, fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: buildStatusBadge() ---
  Widget buildStatusBadge(String riskLevel) {
    Color badgeColor = const Color(0xFF22C55E); // Green
    if (riskLevel == 'Medium Risk') {
      badgeColor = const Color(0xFFF59E0B); // Amber
    } else if (riskLevel == 'High Risk') {
      badgeColor = const Color(0xFFEF4444); // Red
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: badgeColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            riskLevel,
            style: TextStyle(
              color: badgeColor,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widget: buildEmptyState() ---
  Widget buildEmptyState(Color cyanAccent, Color whiteColor) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.06),
                shape: BoxShape.circle,
                border: Border.all(color: whiteColor.withValues(alpha: 0.12)),
              ),
              child: const Icon(Icons.history_toggle_off_rounded, color: Colors.white38, size: 40),
            ),
            const SizedBox(height: 16),
            Text(
              'No Analysis History',
              style: TextStyle(
                color: whiteColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Analyze an application to start building your cybersecurity history logs.',
              style: TextStyle(
                color: whiteColor.withValues(alpha: 0.6),
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _searchQuery = '';
                  _selectedFilter = 'All';
                });
              },
              icon: const Icon(Icons.security_rounded, size: 18),
              label: const Text('Analyze App'),
              style: ElevatedButton.styleFrom(
                backgroundColor: cyanAccent,
                foregroundColor: const Color(0xFF0B3D91),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}