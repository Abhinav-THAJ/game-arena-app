import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class StationsScreen extends StatefulWidget {
  const StationsScreen({super.key});
  @override
  State<StationsScreen> createState() => _StationsScreenState();
}

class _StationsScreenState extends State<StationsScreen> {
  String _filterType = 'ALL';
  GamingStation? _selectedStation;

  final types = ['ALL', 'PC', 'PS5', 'Xbox', 'VR'];

  List<GamingStation> get filtered => _filterType == 'ALL'
      ? AppData.stations
      : AppData.stations.where((s) => s.type == _filterType).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgCard,
        title: GradientText('STATIONS', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: types.length,
              itemBuilder: (_, i) {
                final t = types[i];
                final sel = _filterType == t;
                return GestureDetector(
                  onTap: () => setState(() => _filterType = t),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: sel ? const LinearGradient(colors: [AppColors.primary, AppColors.purple]) : null,
                      color: sel ? null : AppColors.bgSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sel ? AppColors.primary : AppColors.border),
                    ),
                    child: Text(t, style: GoogleFonts.outfit(color: sel ? AppColors.bgDark : AppColors.textSecondary, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      body: ScanlinesOverlay(
        opacity: 0.03,
        child: _selectedStation != null
            ? _buildDetail(_selectedStation!)
            : _buildGrid(),
      ),
    );
  }

  Widget _buildGrid() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (_, i) {
        final s = filtered[i];
        final typeColors = {'PC': AppColors.primary, 'PS5': AppColors.secondary, 'VR': AppColors.purple, 'Xbox': AppColors.green};
        final color = typeColors[s.type] ?? AppColors.primary;
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: NeonCard(
            glowColor: color,
            padding: EdgeInsets.zero,
            onTap: () => setState(() => _selectedStation = s),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.network(s.imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover,
                        color: Colors.black.withOpacity(0.3), colorBlendMode: BlendMode.darken,
                        errorBuilder: (_, __, ___) => Container(height: 160, color: AppColors.bgSurface, child: Icon(Icons.computer, color: color, size: 60)),
                      ),
                    ),
                    Positioned(top: 12, left: 12, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
                      child: Text(s.type, style: GoogleFonts.outfit(color: Colors.black, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    )),
                    Positioned(top: 12, right: 12, child: Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: s.isAvailable ? AppColors.green : AppColors.secondary,
                        boxShadow: [BoxShadow(color: s.isAvailable ? AppColors.green : AppColors.secondary, blurRadius: 6)],
                      ),
                    )),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(s.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                      GradientText('Rs.${s.pricePerHour.toInt()}/hr', colors: [color, color.withOpacity(0.7)],
                        style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900)),
                    ]),
                    const SizedBox(height: 4),
                    Text(s.specs, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11)),
                    const SizedBox(height: 10),
                    Row(children: [
                      RatingBarIndicator(rating: s.rating, itemBuilder: (_, __) => const Icon(Icons.star, color: AppColors.accent), itemCount: 5, itemSize: 14),
                      const SizedBox(width: 6),
                      Text('${s.rating} (${s.totalBookings} bookings)',
                        style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11)),
                    ]),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6, runSpacing: 4,
                      children: s.availableGames.take(4).map((g) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(4), border: Border.all(color: color.withOpacity(0.3))),
                        child: Text(g, style: GoogleFonts.outfit(color: color, fontSize: 10, fontWeight: FontWeight.w600)),
                      )).toList(),
                    ),
                    const SizedBox(height: 14),
                    NeonButton(label: s.isAvailable ? 'BOOK NOW' : 'UNAVAILABLE',
                      gradientColors: s.isAvailable ? [color, color.withOpacity(0.7)] : [AppColors.border, AppColors.border],
                      width: double.infinity, height: 44,
                      onTap: () {},
                    ),
                  ]),
                ),
              ],
            ),
          ).animate(delay: (i * 80).ms).fade(duration: 400.ms).slideY(begin: 0.15),
        );
      },
    );
  }

  Widget _buildDetail(GamingStation s) {
    final typeColors = {'PC': AppColors.primary, 'PS5': AppColors.secondary, 'VR': AppColors.purple, 'Xbox': AppColors.green};
    final color = typeColors[s.type] ?? AppColors.primary;
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(children: [
            Image.network(s.imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.4), colorBlendMode: BlendMode.darken,
              errorBuilder: (_, __, ___) => Container(height: 250, color: AppColors.bgSurface, child: Icon(Icons.computer, color: color, size: 80)),
            ),
            Positioned(
              top: 12, left: 12,
              child: IconButton(
                onPressed: () => setState(() => _selectedStation = null),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                style: IconButton.styleFrom(backgroundColor: Colors.black45),
              ),
            ),
            Positioned(bottom: 0, left: 0, right: 0,
              child: Container(height: 80, decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.transparent, AppColors.bgDark], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              )),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GlitchText(s.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                GradientText('Rs.${s.pricePerHour.toInt()}/hr', colors: [color, color.withOpacity(0.7)],
                  style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w900)),
              ]),
              const SizedBox(height: 6),
              Text(s.specs, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12)),
              const SizedBox(height: 12),
              RatingBarIndicator(rating: s.rating, itemBuilder: (_, __) => const Icon(Icons.star, color: AppColors.accent), itemCount: 5, itemSize: 18),
              const SizedBox(height: 20),
              Text('AVAILABLE GAMES', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: s.availableGames.map((g) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8), border: Border.all(color: color.withOpacity(0.4))),
                  child: Text(g, style: GoogleFonts.outfit(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
                )).toList(),
              ),
              const SizedBox(height: 24),
              NeonButton(label: s.isAvailable ? 'BOOK THIS STATION' : 'CURRENTLY OCCUPIED',
                gradientColors: s.isAvailable ? [color, color.withOpacity(0.7)] : [AppColors.border, AppColors.border],
                width: double.infinity, height: 54, icon: s.isAvailable ? Icons.bolt : Icons.block,
                onTap: () {},
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
