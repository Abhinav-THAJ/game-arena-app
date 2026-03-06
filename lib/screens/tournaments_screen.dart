import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class TournamentsScreen extends StatefulWidget {
  const TournamentsScreen({super.key});
  @override
  State<TournamentsScreen> createState() => _TournamentsScreenState();
}

class _TournamentsScreenState extends State<TournamentsScreen> {
  String _filter = 'ALL';

  List<Tournament> get filtered {
    if (_filter == 'ALL') return AppData.tournaments;
    return AppData.tournaments.where((t) => t.status == _filter.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgCard,
        title: GradientText('TOURNAMENTS', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800), colors: [AppColors.secondary, AppColors.accent]),
      ),
      body: ScanlinesOverlay(
        opacity: 0.03,
        child: Column(
          children: [
            // Prize banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF1A0010), AppColors.bgCard], begin: Alignment.topLeft, end: Alignment.bottomRight),
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Column(children: [
                GlitchText('TOTAL PRIZE POOL', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11, letterSpacing: 3)),
                const SizedBox(height: 4),
                GradientText('Rs.70,000+', colors: [AppColors.secondary, AppColors.accent],
                  style: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.w900)),
                Text('Across all active tournaments', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12)),
              ]),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.1),

            // Filter tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: ['ALL', 'UPCOMING', 'ONGOING'].map((f) {
                  final sel = _filter == f;
                  final colors = {'ALL': AppColors.primary, 'UPCOMING': AppColors.accent, 'ONGOING': AppColors.green};
                  final c = colors[f]!;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _filter = f),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          gradient: sel ? LinearGradient(colors: [c, c.withOpacity(0.6)]) : null,
                          color: sel ? null : AppColors.bgCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: sel ? c : AppColors.border),
                        ),
                        child: Text(f, textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(color: sel ? AppColors.bgDark : AppColors.textSecondary, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.5)),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            // List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filtered.length,
                itemBuilder: (_, i) => _buildCard(filtered[i], i),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(Tournament t, int i) {
    final isLive = t.status == 'ongoing';
    final color = isLive ? AppColors.green : AppColors.primary;
    final fill = t.currentParticipants / t.maxParticipants;
    final daysLeft = t.date.difference(DateTime.now()).inDays;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: NeonCard(
        glowColor: color,
        padding: EdgeInsets.zero,
        onTap: () => _showDetail(t),
        child: Column(children: [
          Stack(children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(t.gameImage, height: 150, width: double.infinity, fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.5), colorBlendMode: BlendMode.darken,
                errorBuilder: (_, __, ___) => Container(height: 150, color: AppColors.bgSurface, child: const Icon(Icons.emoji_events, color: AppColors.accent, size: 60)),
              ),
            ),
            // Gradient bottom
            Positioned(bottom: 0, left: 0, right: 0,
              child: Container(height: 70, decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.transparent, AppColors.bgCard], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              )),
            ),
            // Status badge
            Positioned(top: 12, right: 12, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: color.withOpacity(0.9), borderRadius: BorderRadius.circular(6)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                if (isLive) ...[
                  Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))
                      .animate(onPlay: (c) => c.repeat()).fade(duration: 600.ms),
                  const SizedBox(width: 4),
                ],
                Text(isLive ? 'LIVE' : 'UPCOMING',
                  style: GoogleFonts.outfit(color: isLive ? AppColors.bgDark : Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
              ]),
            )),
            // Game badge
            Positioned(top: 12, left: 12, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
              child: Text(t.game, style: GoogleFonts.outfit(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
            )),
            // Title
            Positioned(bottom: 12, left: 14,
              child: Text(t.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800))),
          ]),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              Row(children: [
                _chip(Icons.emoji_events, t.prize, AppColors.accent),
                const SizedBox(width: 16),
                _chip(Icons.people, '${t.maxParticipants} players', AppColors.primary),
                const SizedBox(width: 16),
                _chip(Icons.attach_money, 'Rs.${t.entryFee.toInt()}', AppColors.green),
              ]),
              const SizedBox(height: 10),
              if (!isLive)
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  _chip(Icons.calendar_today, DateFormat('dd MMM').format(t.date), color),
                  Text(daysLeft > 0 ? 'In $daysLeft days' : 'Today!',
                    style: GoogleFonts.outfit(color: daysLeft <= 1 ? AppColors.accent : AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w700)),
                ]),
              const SizedBox(height: 10),
              Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Spots filled', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11)),
                  Text('${t.currentParticipants}/${t.maxParticipants}', style: GoogleFonts.outfit(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 5),
                ClipRRect(borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(value: fill, backgroundColor: AppColors.border, valueColor: AlwaysStoppedAnimation(color), minHeight: 6)),
              ]),
              const SizedBox(height: 14),
              NeonButton(
                label: isLive ? 'WATCH LIVE' : fill >= 1 ? 'FULL' : 'JOIN - Rs.${t.entryFee.toInt()}',
                gradientColors: isLive ? [AppColors.green, AppColors.primary] : fill >= 1 ? [AppColors.border, AppColors.border] : [AppColors.secondary, AppColors.accent],
                width: double.infinity,
                onTap: fill < 1 || isLive ? () => _showRegisterDialog(t) : () {},
              ),
            ]),
          ),
        ]),
      ).animate(delay: (i * 100).ms).fade(duration: 400.ms).slideY(begin: 0.2),
    );
  }

  Widget _chip(IconData icon, String label, Color color) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: color, size: 12),
      const SizedBox(width: 4),
      Text(label, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.w600)),
    ]);
  }

  void _showDetail(Tournament t) {
    // basic tap handled inline, could expand to full screen
  }

  void _showRegisterDialog(Tournament t) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: AppColors.bgCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: AppColors.border)),
      title: GradientText('REGISTER', colors: [AppColors.secondary, AppColors.accent],
        style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w900)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(t.name, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 13)),
        const SizedBox(height: 16),
        TextField(controller: nameCtrl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person))),
        const SizedBox(height: 10),
        TextField(controller: phoneCtrl, style: const TextStyle(color: Colors.white), keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone))),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Entry Fee', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 13)),
          GradientText('Rs.${t.entryFee.toInt()}', colors: [AppColors.accent, AppColors.secondary], style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900)),
        ]),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('CANCEL', style: GoogleFonts.outfit(color: AppColors.textMuted))),
        NeonButton(label: 'REGISTER', gradientColors: [AppColors.secondary, AppColors.accent], height: 44,
          onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: AppColors.green, content: Text('Registered for ${t.name}!', style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.w700)))); }),
      ],
    ));
  }
}
