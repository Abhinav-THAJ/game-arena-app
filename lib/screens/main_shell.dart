import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'stations_screen.dart';
import 'booking_screen.dart';
import 'tournaments_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _navController;

  final _screens = const [
    HomeScreen(),
    StationsScreen(),
    BookingScreen(),
    TournamentsScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _navController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  }

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  void _onTab(int i) {
    if (i == _currentIndex) return;
    _navController.forward(from: 0);
    setState(() => _currentIndex = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildNav(),
    );
  }

  Widget _buildNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'HOME'},
      {'icon': Icons.computer_rounded, 'label': 'STATIONS'},
      {'icon': Icons.bolt_rounded, 'label': 'BOOK'},
      {'icon': Icons.emoji_events_rounded, 'label': 'COMPETE'},
      {'icon': Icons.person_rounded, 'label': 'PROFILE'},
    ];
    final colors = [AppColors.primary, AppColors.secondary, AppColors.accent, AppColors.green, AppColors.purple];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        border: const Border(top: BorderSide(color: AppColors.border, width: 1)),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.08), blurRadius: 20, spreadRadius: 0, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: items.asMap().entries.map((e) {
              final idx = e.key;
              final item = e.value;
              final selected = _currentIndex == idx;
              final color = selected ? colors[idx] : AppColors.textMuted;

              return Expanded(
                child: GestureDetector(
                  onTap: () => _onTab(idx),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: selected ? colors[idx] : Colors.transparent, width: 2),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(4),
                          decoration: selected
                              ? BoxDecoration(
                                  color: colors[idx].withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [BoxShadow(color: colors[idx].withOpacity(0.3), blurRadius: 8)])
                              : null,
                          child: Icon(item['icon'] as IconData, color: color, size: selected ? 22 : 20),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item['label'] as String,
                          style: GoogleFonts.outfit(
                            color: color,
                            fontSize: 8,
                            fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
