import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/common_widgets.dart';
import '../providers/booking_provider.dart';
import '../models/models.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgCard,
        title: GradientText('MY PROFILE', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800), colors: [AppColors.purple, AppColors.primary]),
      ),
      body: Consumer<BookingProvider>(
        builder: (ctx, prov, _) => ScanlinesOverlay(
          opacity: 0.03,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              _buildProfileHeader(context),
              const SizedBox(height: 20),
              _buildMemberships(context),
              const SizedBox(height: 20),
              _buildMyBookings(context, prov),
              const SizedBox(height: 20),
              _buildContactSection(context),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext ctx) {
    return NeonCard(
      glowColor: AppColors.purple,
      padding: const EdgeInsets.all(24),
      child: Column(children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2.5),
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 16)],
              ),
              child: ClipOval(child: Image.network('https://i.pravatar.cc/150?img=5', fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: AppColors.bgSurface, child: const Icon(Icons.person, color: AppColors.textMuted, size: 40)))),
            ),
            Container(
              width: 24, height: 24,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.green),
              child: const Icon(Icons.verified, color: Colors.black, size: 14),
            ),
          ],
        ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
        const SizedBox(height: 12),
        GlitchText('APEX GAMER', style: GoogleFonts.outfit(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
        Text('Member since March 2025', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12)),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _statCol('48', 'Hours Played', AppColors.primary),
          Container(width: 1, height: 40, color: AppColors.border),
          _statCol('12', 'Bookings', AppColors.secondary),
          Container(width: 1, height: 40, color: AppColors.border),
          _statCol('3', 'Tournaments', AppColors.accent),
        ]),
      ]),
    ).animate().fade(duration: 400.ms).slideY(begin: 0.1);
  }

  Widget _statCol(String val, String label, Color color) => Column(children: [
    GradientText(val, colors: [color, color.withOpacity(0.6)], style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w900)),
    Text(label, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 10)),
  ]);

  Widget _buildMemberships(BuildContext ctx) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(title: 'MEMBERSHIPS', subtitle: 'Join for exclusive benefits', titleColors: [AppColors.purple, AppColors.secondary]),
      const SizedBox(height: 16),
      SizedBox(
        height: 260,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: AppData.memberships.length,
          itemBuilder: (_, i) {
            final m = AppData.memberships[i];
            final color = Color(int.parse(m.colorTag.replaceFirst('#', 'FF'), radix: 16));
            return Container(
              width: 200,
              margin: const EdgeInsets.only(right: 14),
              child: NeonCard(
                glowColor: color,
                glowIntensity: m.hasVIPAccess ? 0.6 : 0.2,
                padding: const EdgeInsets.all(18),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(m.hasVIPAccess ? Icons.workspace_premium : Icons.star, color: color, size: 20),
                    const SizedBox(width: 6),
                    GradientText(m.name, colors: [color, color.withOpacity(0.7)], style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w900)),
                  ]),
                  const SizedBox(height: 4),
                  GradientText('Rs.${m.monthlyPrice.toInt()}/mo', colors: [color, color.withOpacity(0.6)], style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w900)),
                  Text('${m.hoursPerMonth} hrs/month', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11)),
                  const Divider(color: AppColors.border, height: 14),
                  ...m.benefits.take(3).map((b) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(children: [
                      Icon(Icons.check_circle, color: color, size: 12),
                      const SizedBox(width: 6),
                      Expanded(child: Text(b, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ]),
                  )),
                  const Spacer(),
                  NeonButton(label: 'JOIN', gradientColors: [color, color.withOpacity(0.7)], width: double.infinity, height: 36, fontSize: 11, onTap: () {}),
                ]),
              ),
            ).animate(delay: (i * 100).ms).fade(duration: 400.ms).slideX(begin: 0.2);
          },
        ),
      ),
    ]);
  }

  Widget _buildMyBookings(BuildContext ctx, BookingProvider prov) {
    final bookings = prov.bookings;
    if (bookings.isEmpty) {
      return NeonCard(
        glowColor: AppColors.primary,
        padding: const EdgeInsets.all(32),
        child: Column(children: [
          const Icon(Icons.calendar_today_outlined, color: AppColors.textMuted, size: 48),
          const SizedBox(height: 12),
          Text('No bookings yet', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text('Book a station to see your history here', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12)),
        ]),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(title: 'MY BOOKINGS', titleColors: [AppColors.primary, AppColors.green]),
      const SizedBox(height: 16),
      ...bookings.asMap().entries.map((e) => _buildBookingCard(ctx, e.value, prov, e.key)),
    ]);
  }

  Widget _buildBookingCard(BuildContext ctx, BookingSlot b, BookingProvider prov, int i) {
    final statusColors = {'confirmed': AppColors.green, 'cancelled': AppColors.secondary, 'pending': AppColors.accent};
    final color = statusColors[b.status] ?? AppColors.primary;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: NeonCard(
        glowColor: color,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(b.stationName, style: GoogleFonts.outfit(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(6), border: Border.all(color: color)),
              child: Text(b.status.toUpperCase(), style: GoogleFonts.outfit(color: color, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            _bookingInfo(Icons.calendar_today, DateFormat('dd MMM yyyy').format(b.date)),
            const SizedBox(width: 16),
            _bookingInfo(Icons.access_time, b.timeSlot),
            const SizedBox(width: 16),
            _bookingInfo(Icons.timer, '${b.durationHours}h'),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('ID: ${b.id}', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 10)),
            GradientText('Rs.${b.totalPrice.toInt()}', colors: [color, color.withOpacity(0.7)], style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900)),
          ]),
          if (b.status == 'confirmed') ...[
            const SizedBox(height: 10),
            NeonButton(label: 'CANCEL BOOKING', gradientColors: [AppColors.secondary, AppColors.secondary.withOpacity(0.7)],
              outlined: true, width: double.infinity, height: 36, fontSize: 11,
              onTap: () => prov.cancelBooking(b.id)),
          ],
        ]),
      ).animate(delay: (i * 80).ms).fade(duration: 300.ms).slideX(begin: 0.1),
    );
  }

  Widget _bookingInfo(IconData icon, String text) => Row(children: [
    Icon(icon, color: AppColors.textMuted, size: 12),
    const SizedBox(width: 4),
    Text(text, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 11)),
  ]);

  Widget _buildContactSection(BuildContext ctx) {
    return NeonCard(
      glowColor: AppColors.green,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        GradientText('CONTACT & SUPPORT', colors: [AppColors.green, AppColors.primary], style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        _contactRow(Icons.phone, 'Ahmedabad: +91 98765 43210'),
        const SizedBox(height: 8),
        _contactRow(Icons.phone, 'Gandhinagar: +91 98765 43211'),
        const SizedBox(height: 8),
        _contactRow(Icons.email, 'info@gxarena.in'),
        const SizedBox(height: 8),
        _contactRow(Icons.language, 'www.gxarena.in'),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: NeonButton(label: 'CALL US', icon: Icons.phone, gradientColors: [AppColors.green, AppColors.primary], outlined: true, height: 44, onTap: () {})),
          const SizedBox(width: 10),
          Expanded(child: NeonButton(label: 'WHATSAPP', icon: Icons.chat, gradientColors: [AppColors.green, AppColors.green.withOpacity(0.7)], height: 44, onTap: () {})),
        ]),
      ]),
    ).animate().fade(duration: 400.ms).slideY(begin: 0.1);
  }

  Widget _contactRow(IconData icon, String text) => Row(children: [
    Icon(icon, color: AppColors.green, size: 15),
    const SizedBox(width: 10),
    Text(text, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 13)),
  ]);
}
