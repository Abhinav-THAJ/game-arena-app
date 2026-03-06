import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/common_widgets.dart';
import '../providers/booking_provider.dart';
// models imported via provider

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with SingleTickerProviderStateMixin {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  int _step = 0; // 0=station, 1=datetime, 2=confirm

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgCard,
        title: GradientText(
          'BOOK A SLOT',
          style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: _buildStepIndicator(),
        ),
      ),
      body: Consumer<BookingProvider>(
        builder:
            (ctx, prov, _) => ScanlinesOverlay(
              opacity: 0.03,
              child:
                  _step == 0
                      ? _buildStationStep(prov)
                      : _step == 1
                      ? _buildDateTimeStep(prov)
                      : _buildConfirmStep(prov),
            ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = ['STATION', 'DATE & TIME', 'CONFIRM'];
    return Container(
      color: AppColors.bgCard,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children:
            steps.asMap().entries.map((e) {
              final active = e.key == _step;
              final done = e.key < _step;
              final color =
                  done
                      ? AppColors.green
                      : active
                      ? AppColors.primary
                      : AppColors.textMuted;
              return Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                            done
                                ? AppColors.green
                                : active
                                ? AppColors.primary
                                : AppColors.bgSurface,
                        border: Border.all(color: color, width: 1.5),
                      ),
                      child: Center(
                        child:
                            done
                                ? const Icon(
                                  Icons.check,
                                  color: Colors.black,
                                  size: 14,
                                )
                                : Text(
                                  '${e.key + 1}',
                                  style: GoogleFonts.outfit(
                                    color:
                                        active
                                            ? Colors.black
                                            : AppColors.textMuted,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      e.value,
                      style: GoogleFonts.outfit(
                        color: color,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    if (e.key < steps.length - 1) ...[
                      const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: done ? AppColors.green : AppColors.border,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              );
            }).toList(),
      ),
    );
  }

  // ── STEP 1: Station ──
  Widget _buildStationStep(BookingProvider prov) {
    final stations = AppData.stations;
    return Column(
      children: [
        // Location picker
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children:
                ['Ahmedabad', 'Gandhinagar'].map((loc) {
                  final sel = prov.selectedLocation == loc;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => prov.selectLocation(loc),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          gradient:
                              sel
                                  ? const LinearGradient(
                                    colors: [
                                      AppColors.primary,
                                      AppColors.purple,
                                    ],
                                  )
                                  : null,
                          color: sel ? null : AppColors.bgCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: sel ? AppColors.primary : AppColors.border,
                          ),
                        ),
                        child: Text(
                          loc,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color:
                                sel
                                    ? AppColors.bgDark
                                    : AppColors.textSecondary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: stations.length,
            itemBuilder: (ctx, i) {
              final s = stations[i];
              final typeColors = {
                'PC': AppColors.primary,
                'PS5': AppColors.secondary,
                'VR': AppColors.purple,
                'Xbox': AppColors.green,
              };
              final color = typeColors[s.type] ?? AppColors.primary;
              final selected = prov.selectedStation?.id == s.id;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GestureDetector(
                  onTap: s.isAvailable ? () => prov.selectStation(s) : null,
                  child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.bgCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected ? color : AppColors.border,
                            width: selected ? 2 : 1,
                          ),
                          boxShadow:
                              selected
                                  ? [
                                    BoxShadow(
                                      color: color.withOpacity(0.3),
                                      blurRadius: 16,
                                    ),
                                  ]
                                  : [],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.bgSurface,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  s.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (_, __, ___) => Icon(
                                        Icons.computer,
                                        color: color,
                                        size: 28,
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: color,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Text(
                                          s.type,
                                          style: GoogleFonts.outfit(
                                            color: Colors.black,
                                            fontSize: 9,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      if (!s.isAvailable)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.secondary
                                                .withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            border: Border.all(
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                          child: Text(
                                            'OCCUPIED',
                                            style: GoogleFonts.outfit(
                                              color: AppColors.secondary,
                                              fontSize: 9,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    s.name,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    s.specs,
                                    style: GoogleFonts.outfit(
                                      color: AppColors.textMuted,
                                      fontSize: 10,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                GradientText(
                                  'Rs.${s.pricePerHour.toInt()}',
                                  colors: [color, color.withOpacity(0.7)],
                                  style: GoogleFonts.outfit(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  '/hour',
                                  style: GoogleFonts.outfit(
                                    color: AppColors.textMuted,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                if (selected)
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppColors.green,
                                    size: 20,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      )
                      .animate(delay: (i * 60).ms)
                      .fade(duration: 300.ms)
                      .slideX(begin: 0.1),
                ),
              );
            },
          ),
        ),
        _buildNextButton(
          'SELECT DATE & TIME',
          AppColors.primary,
          prov.selectedStation != null,
          () => setState(() => _step = 1),
        ),
      ],
    );
  }

  // ── STEP 2: Date & Time ──
  Widget _buildDateTimeStep(BookingProvider prov) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Calendar
          NeonCard(
            glowColor: AppColors.primary,
            padding: const EdgeInsets.all(8),
            child: TableCalendar(
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(const Duration(days: 30)),
              focusedDay: prov.selectedDate,
              selectedDayPredicate: (d) => isSameDay(d, prov.selectedDate),
              onDaySelected: (sel, _) => prov.selectDate(sel),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: GoogleFonts.outfit(
                  color: AppColors.textSecondary,
                ),
                todayTextStyle: GoogleFonts.outfit(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
                selectedTextStyle: GoogleFonts.outfit(
                  color: AppColors.bgDark,
                  fontWeight: FontWeight.w800,
                ),
                weekendTextStyle: GoogleFonts.outfit(
                  color: AppColors.secondary,
                ),
                outsideTextStyle: GoogleFonts.outfit(
                  color: AppColors.textMuted,
                ),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
                leftChevronIcon: const Icon(
                  Icons.chevron_left,
                  color: AppColors.primary,
                ),
                rightChevronIcon: const Icon(
                  Icons.chevron_right,
                  color: AppColors.primary,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.outfit(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
                weekendStyle: GoogleFonts.outfit(
                  color: AppColors.secondary,
                  fontSize: 11,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'TIME SLOT',
            style: GoogleFonts.outfit(
              color: AppColors.textSecondary,
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                AppData.timeSlots.map((slot) {
                  final sel = prov.selectedTimeSlot == slot;
                  return GestureDetector(
                    onTap: () => prov.selectTimeSlot(slot),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        gradient:
                            sel
                                ? const LinearGradient(
                                  colors: [AppColors.primary, AppColors.purple],
                                )
                                : null,
                        color: sel ? null : AppColors.bgCard,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: sel ? AppColors.primary : AppColors.border,
                        ),
                      ),
                      child: Text(
                        slot,
                        style: GoogleFonts.outfit(
                          color:
                              sel ? AppColors.bgDark : AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: sel ? FontWeight.w800 : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
          const SizedBox(height: 20),
          Text(
            'DURATION (HOURS)',
            style: GoogleFonts.outfit(
              color: AppColors.textSecondary,
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children:
                AppData.durations.map((d) {
                  final sel = prov.selectedDuration == d;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => prov.selectDuration(d),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          gradient:
                              sel
                                  ? const LinearGradient(
                                    colors: [
                                      AppColors.accent,
                                      AppColors.secondary,
                                    ],
                                  )
                                  : null,
                          color: sel ? null : AppColors.bgCard,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: sel ? AppColors.accent : AppColors.border,
                          ),
                        ),
                        child: Text(
                          '$d HR',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color:
                                sel
                                    ? AppColors.bgDark
                                    : AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
          const SizedBox(height: 24),
          if (prov.selectedStation != null)
            NeonCard(
              glowColor: AppColors.accent,
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'TOTAL PRICE',
                    style: GoogleFonts.outfit(
                      color: AppColors.textMuted,
                      fontSize: 13,
                      letterSpacing: 1,
                    ),
                  ),
                  GradientText(
                    'Rs.${prov.totalPrice.toInt()}',
                    colors: [AppColors.accent, AppColors.secondary],
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildBackButton()),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: _buildNextButton(
                  'CONFIRM',
                  AppColors.primary,
                  prov.selectedTimeSlot != null,
                  () => setState(() => _step = 2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ── STEP 3: Confirm ──
  Widget _buildConfirmStep(BookingProvider prov) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary card
          NeonCard(
            glowColor: AppColors.primary,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GradientText(
                  'BOOKING SUMMARY',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 16),
                _summaryRow('Station', prov.selectedStation?.name ?? ''),
                _summaryRow('Type', prov.selectedStation?.type ?? ''),
                _summaryRow('Location', prov.selectedLocation),
                _summaryRow(
                  'Date',
                  DateFormat('EEE, dd MMM yyyy').format(prov.selectedDate),
                ),
                _summaryRow('Time', prov.selectedTimeSlot ?? ''),
                _summaryRow('Duration', '${prov.selectedDuration} hour(s)'),
                const Divider(color: AppColors.border, height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'TOTAL',
                      style: GoogleFonts.outfit(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    GradientText(
                      'Rs.${prov.totalPrice.toInt()}',
                      colors: [AppColors.accent, AppColors.secondary],
                      style: GoogleFonts.outfit(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fade(duration: 400.ms).slideY(begin: 0.1),
          const SizedBox(height: 20),

          // Customer info
          NeonCard(
            glowColor: AppColors.purple,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GradientText(
                  'YOUR DETAILS',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                  colors: [AppColors.purple, AppColors.secondary],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _nameCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneCtrl,
                  style: const TextStyle(color: Colors.white),
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),
              ],
            ),
          ).animate(delay: 100.ms).fade(duration: 400.ms).slideY(begin: 0.1),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(child: _buildBackButton()),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: NeonButton(
                  label: 'CONFIRM BOOKING',
                  icon: Icons.bolt,
                  gradientColors: [AppColors.green, AppColors.primary],
                  width: double.infinity,
                  height: 52,
                  onTap: () {
                    if (_nameCtrl.text.trim().isEmpty ||
                        _phoneCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: AppColors.secondary,
                          content: Text(
                            'Please fill in your details',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                      return;
                    }
                    final ok = prov.confirmBooking(
                      customerName: _nameCtrl.text.trim(),
                      customerPhone: _phoneCtrl.text.trim(),
                    );
                    if (ok) _showSuccess();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12),
          ),
          Text(
            value,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton(
    String label,
    Color color,
    bool enabled,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: NeonButton(
        label: label,
        gradientColors:
            enabled
                ? [color, color.withOpacity(0.7)]
                : [AppColors.border, AppColors.border],
        width: double.infinity,
        height: 52,
        onTap: enabled ? onTap : () {},
      ),
    );
  }

  Widget _buildBackButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 0, 16),
      child: NeonButton(
        label: 'BACK',
        icon: Icons.arrow_back,
        gradientColors: [AppColors.textMuted, AppColors.textMuted],
        outlined: true,
        width: double.infinity,
        height: 52,
        onTap: () => setState(() => _step = _step > 0 ? _step - 1 : 0),
      ),
    );
  }

  void _showSuccess() {
    setState(() {
      _step = 0;
      _nameCtrl.clear();
      _phoneCtrl.clear();
    });
    showDialog(
      context: context,
      builder:
          (_) => Dialog(
            backgroundColor: AppColors.bgCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.green, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.green.withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check,
                      color: AppColors.green,
                      size: 40,
                    ),
                  ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 16),
                  GradientText(
                    'BOOKED!',
                    colors: [AppColors.green, AppColors.primary],
                    style: GoogleFonts.outfit(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your gaming slot is confirmed.\nGet ready to dominate!',
                    style: GoogleFonts.outfit(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  NeonButton(
                    label: 'EPIC!',
                    gradientColors: [AppColors.green, AppColors.primary],
                    width: double.infinity,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
