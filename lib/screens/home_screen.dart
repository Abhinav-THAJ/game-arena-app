import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../theme/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _bgController;
  late AnimationController _pulseController;
  late Animation<double> _bgAnim;
  late Animation<double> _pulseAnim;
  int _carouselIndex = 0;
  final CarouselSliderController _carouselCtrl = CarouselSliderController();
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  final List<Map<String, dynamic>> _heroSlides = [
    {
      'title': 'GX ARENA',
      'subtitle': 'GAMING CENTRE',
      'tag': "AHMEDABAD'S #1",
      'description': 'Experience next-gen gaming with RTX 4090 PCs, PS5 Pro, and full-immersion VR.',
      'color': AppColors.primary,
      'color2': AppColors.purple,
      'image': 'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200&q=90',
    },
    {
      'title': 'BOOK YOUR',
      'subtitle': 'BATTLE STATION',
      'tag': 'INSTANT BOOKING',
      'description': 'Reserve your favourite gaming rig in seconds. No waiting, no hassle.',
      'color': AppColors.secondary,
      'color2': AppColors.accent,
      'image': 'https://images.unsplash.com/photo-1593640408182-31c228b9f7a6?w=1200&q=90',
    },
    {
      'title': 'WIN BIG IN',
      'subtitle': 'TOURNAMENTS',
      'tag': 'PRIZE POOL Rs.25K+',
      'description': 'Compete in weekly Valorant, FIFA, and CS2 tournaments. Glory awaits.',
      'color': AppColors.green,
      'color2': AppColors.primary,
      'image': 'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=1200&q=90',
    },
  ];

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat(reverse: true);
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _bgAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _bgController, curve: Curves.easeInOut));
    _pulseAnim = Tween<double>(begin: 0.5, end: 1.0).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _scrollController.addListener(() => setState(() => _scrollOffset = _scrollController.offset));
  }

  @override
  void dispose() {
    _bgController.dispose();
    _pulseController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: ScanlinesOverlay(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              _buildHero(),
              _buildStatsBar(),
              _buildStationsSection(),
              _buildPricingSection(),
              _buildTournamentSection(),
              _buildReviewsSection(),
              _buildLocationsSection(),
              _buildCTA(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero() {
    final h = MediaQuery.of(context).size.height;
    return SizedBox(
      height: h,
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _bgAnim,
            builder: (_, __) => Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-0.5 + _bgAnim.value, -0.5 + _bgAnim.value * 0.5),
                  radius: 1.8,
                  colors: [
                    (_heroSlides[_carouselIndex]['color'] as Color).withOpacity(0.15),
                    AppColors.bgDark,
                  ],
                ),
              ),
            ),
          ),
          CarouselSlider(
            carouselController: _carouselCtrl,
            options: CarouselOptions(
              height: h,
              viewportFraction: 1.0,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 5),
              autoPlayAnimationDuration: const Duration(milliseconds: 1200),
              autoPlayCurve: Curves.easeInOutCubic,
              onPageChanged: (i, _) => setState(() => _carouselIndex = i),
            ),
            items: _heroSlides.map(_buildSlide).toList(),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _pulseAnim,
                builder: (_, __) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.primary.withOpacity(_pulseAnim.value * 0.4),
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Column(
              children: [
                AnimatedBuilder(
                  animation: _pulseAnim,
                  builder: (_, __) => Transform.translate(
                    offset: Offset(0, (_pulseAnim.value - 0.75) * 14),
                    child: Icon(Icons.keyboard_arrow_down,
                        color: AppColors.primary.withOpacity(_pulseAnim.value), size: 28),
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedSmoothIndicator(
                  activeIndex: _carouselIndex,
                  count: _heroSlides.length,
                  effect: ExpandingDotsEffect(
                    dotColor: AppColors.border,
                    activeDotColor: _heroSlides[_carouselIndex]['color'],
                    dotHeight: 6,
                    dotWidth: 6,
                    expansionFactor: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlide(Map<String, dynamic> s) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.network(s['image'],
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.65),
            colorBlendMode: BlendMode.darken,
            errorBuilder: (_, __, ___) => Container(color: AppColors.bgDark),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, AppColors.bgDark.withOpacity(0.5), AppColors.bgDark],
                stops: const [0.3, 0.65, 1.0],
              ),
            ),
          ),
        ),
        Positioned(
          left: -80,
          top: 120,
          child: Container(
            width: 350,
            height: 350,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [(s['color'] as Color).withOpacity(0.25), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: 100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: s['color']),
                  borderRadius: BorderRadius.circular(4),
                  color: (s['color'] as Color).withOpacity(0.1),
                ),
                child: Text(s['tag'],
                  style: GoogleFonts.outfit(color: s['color'], fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 3),
                ),
              ).animate().fade(duration: 600.ms, delay: 200.ms).slideX(begin: -0.2),
              const SizedBox(height: 14),
              GlitchText(s['title'],
                style: GoogleFonts.outfit(fontSize: 52, fontWeight: FontWeight.w900, color: Colors.white, height: 1.0),
              ).animate().fade(duration: 800.ms, delay: 300.ms).slideY(begin: 0.3),
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (b) => LinearGradient(colors: [s['color'], s['color2']]).createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
                child: Text(s['subtitle'],
                  style: GoogleFonts.outfit(fontSize: 50, fontWeight: FontWeight.w900, height: 1.0),
                ),
              ).animate().fade(duration: 800.ms, delay: 400.ms).slideY(begin: 0.3),
              const SizedBox(height: 16),
              Text(s['description'],
                style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
                maxLines: 2,
              ).animate().fade(duration: 800.ms, delay: 500.ms),
              const SizedBox(height: 28),
              Row(
                children: [
                  NeonButton(label: 'BOOK NOW', icon: Icons.bolt, gradientColors: [s['color'], s['color2']], onTap: () {}),
                  const SizedBox(width: 14),
                  NeonButton(label: 'EXPLORE', gradientColors: [s['color'], s['color2']], outlined: true, onTap: () {}),
                ],
              ).animate().fade(duration: 800.ms, delay: 600.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsBar() {
    final stats = [
      {'v': '50+', 'l': 'Stations', 'i': Icons.computer, 'c': AppColors.primary},
      {'v': '10K+', 'l': 'Gamers', 'i': Icons.people, 'c': AppColors.secondary},
      {'v': '200+', 'l': 'Games', 'i': Icons.sports_esports, 'c': AppColors.purple},
      {'v': '4.9★', 'l': 'Rating', 'i': Icons.star, 'c': AppColors.accent},
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: const BoxDecoration(
        color: AppColors.bgCard,
        border: Border.symmetric(horizontal: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: stats.asMap().entries.map((e) {
          final s = e.value;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(s['i'] as IconData, color: s['c'] as Color, size: 20),
              const SizedBox(height: 4),
              GradientText(s['v'] as String,
                colors: [s['c'] as Color, (s['c'] as Color).withOpacity(0.6)],
                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900),
              ),
              Text(s['l'] as String,
                style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 10),
              ),
            ],
          ).animate(delay: (e.key * 100).ms).fade(duration: 400.ms).scale(begin: const Offset(0.8, 0.8));
        }).toList(),
      ),
    ).animate().fade(duration: 600.ms).slideY(begin: 0.3);
  }

  Widget _buildStationsSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'GAMING STATIONS', subtitle: 'Choose your ultimate battle setup'),
          const SizedBox(height: 24),
          SizedBox(
            height: 290,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AppData.stations.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (ctx, i) => _buildStationCard(AppData.stations[i], i),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStationCard(GamingStation s, int i) {
    final typeColors = {'PC': AppColors.primary, 'PS5': AppColors.secondary, 'VR': AppColors.purple, 'Xbox': AppColors.green};
    final color = typeColors[s.type] ?? AppColors.primary;
    return SizedBox(
      width: 210,
      child: NeonCard(
        glowColor: color,
        padding: EdgeInsets.zero,
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Stack(
                children: [
                  Image.network(s.imageUrl, height: 130, width: double.infinity, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(height: 130, color: AppColors.bgSurface, child: Icon(Icons.computer, color: color, size: 48)),
                  ),
                  Positioned(top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
                      child: Text(s.type, style: GoogleFonts.outfit(color: AppColors.bgDark, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    ),
                  ),
                  if (!s.isAvailable)
                    Positioned.fill(child: Container(
                      color: Colors.black.withOpacity(0.6),
                      child: Center(child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.9), borderRadius: BorderRadius.circular(6)),
                        child: Text('OCCUPIED', style: GoogleFonts.outfit(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                      )),
                    )),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 3),
                  Text(s.specs, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 9), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GradientText('Rs.${s.pricePerHour.toInt()}/hr',
                        colors: [color, color.withOpacity(0.7)],
                        style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w900),
                      ),
                      Row(children: [
                        const Icon(Icons.star, color: AppColors.accent, size: 12),
                        const SizedBox(width: 2),
                        Text(s.rating.toString(), style: GoogleFonts.outfit(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700)),
                      ]),
                    ],
                  ),
                  const SizedBox(height: 10),
                  NeonButton(label: 'BOOK', gradientColors: [color, color.withOpacity(0.7)], height: 36, fontSize: 11, width: double.infinity, onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ).animate(delay: (i * 100).ms).fade(duration: 400.ms).slideX(begin: 0.3),
    );
  }

  Widget _buildPricingSection() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.bgCard, AppColors.bgDark], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
      child: Column(
        children: [
          const SectionHeader(title: 'PRICING', subtitle: 'Transparent rates, no hidden charges', titleColors: [AppColors.accent, AppColors.secondary]),
          const SizedBox(height: 24),
          ...AppData.pricingPlans.asMap().entries.map((e) => _buildPlanCard(e.value, e.key)),
        ],
      ),
    );
  }

  Widget _buildPlanCard(PricingPlan p, int i) {
    final color = p.highlightColor ?? AppColors.primary;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: NeonCard(
        glowColor: color,
        glowIntensity: p.isPopular ? 0.5 : 0.2,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    GradientText(p.name, colors: [color, color.withOpacity(0.7)],
                      style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(width: 8),
                    if (p.badgeText.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.6)]), borderRadius: BorderRadius.circular(4)),
                        child: Text(p.badgeText, style: GoogleFonts.outfit(color: AppColors.bgDark, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 1)),
                      ),
                  ]),
                  Text(p.subtitle, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  GradientText('Rs.${p.pricePerHour.toInt()}', colors: [color, color.withOpacity(0.7)],
                    style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.w900),
                  ),
                  Text('per hour', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 10)),
                ]),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 10),
            ...p.features.map((f) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(children: [
                Icon(Icons.check_circle, color: color, size: 15),
                const SizedBox(width: 8),
                Expanded(child: Text(f, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 12))),
              ]),
            )),
            const SizedBox(height: 14),
            NeonButton(label: 'BOOK THIS PLAN', gradientColors: [color, color.withOpacity(0.7)], width: double.infinity, onTap: () {}),
          ],
        ),
      ).animate(delay: (i * 150).ms).fade(duration: 400.ms).slideY(begin: 0.2),
    );
  }

  Widget _buildTournamentSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'TOURNAMENTS', subtitle: 'Compete. Dominate. Win.', titleColors: [AppColors.secondary, AppColors.accent]),
          const SizedBox(height: 24),
          ...AppData.tournaments.asMap().entries.map((e) => _buildTournamentCard(e.value, e.key)),
        ],
      ),
    );
  }

  Widget _buildTournamentCard(Tournament t, int i) {
    final isLive = t.status == 'ongoing';
    final color = isLive ? AppColors.green : AppColors.primary;
    final fill = t.currentParticipants / t.maxParticipants;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: NeonCard(
        glowColor: color,
        padding: EdgeInsets.zero,
        onTap: () {},
        child: Column(children: [
          Stack(children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(t.gameImage, height: 110, width: double.infinity, fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.55), colorBlendMode: BlendMode.darken,
                errorBuilder: (_, __, ___) => Container(height: 110, color: AppColors.bgSurface, child: const Icon(Icons.emoji_events, color: AppColors.accent, size: 48)),
              ),
            ),
            Positioned(top: 10, left: 14,
              child: Text(t.name, style: GoogleFonts.outfit(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800, shadows: [const Shadow(blurRadius: 8)])),
            ),
            Positioned(top: 10, right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.9), borderRadius: BorderRadius.circular(6)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (isLive) ...[
                    Container(width: 5, height: 5, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))
                        .animate(onPlay: (c) => c.repeat()).fade(duration: 600.ms),
                    const SizedBox(width: 4),
                  ],
                  Text(isLive ? 'LIVE' : 'UPCOMING',
                    style: GoogleFonts.outfit(color: isLive ? AppColors.bgDark : Colors.white, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                ]),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              Row(children: [
                _chip(Icons.emoji_events, t.prize, AppColors.accent),
                const SizedBox(width: 12),
                _chip(Icons.sports_esports, t.game, AppColors.primary),
              ]),
              const SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Participants', style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11)),
                Text('${t.currentParticipants}/${t.maxParticipants}', style: GoogleFonts.outfit(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(value: fill, backgroundColor: AppColors.border, valueColor: AlwaysStoppedAnimation(color), minHeight: 5),
              ),
              const SizedBox(height: 14),
              NeonButton(
                label: isLive ? 'WATCH LIVE' : 'JOIN - Rs.${t.entryFee.toInt()}',
                gradientColors: isLive ? [AppColors.green, AppColors.primary] : [AppColors.secondary, AppColors.accent],
                width: double.infinity,
                onTap: () {},
              ),
            ]),
          ),
        ]),
      ).animate(delay: (i * 100).ms).fade(duration: 400.ms).slideX(begin: i.isEven ? -0.15 : 0.15),
    );
  }

  Widget _chip(IconData icon, String label, Color color) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: color, size: 12),
      const SizedBox(width: 4),
      Text(label, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget _buildReviewsSection() {
    return Container(
      color: AppColors.bgCard,
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
      child: Column(children: [
        const SectionHeader(title: 'GAMERS SPEAK', subtitle: 'Real reviews from real warriors', titleColors: [AppColors.purple, AppColors.secondary]),
        const SizedBox(height: 24),
        ...AppData.reviews.asMap().entries.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: NeonCard(
            glowColor: AppColors.purple,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                CircleAvatar(radius: 20, backgroundColor: AppColors.bgLight, backgroundImage: NetworkImage(e.value.userAvatar)),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e.value.userName, style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                  Text(e.value.stationType, style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 10)),
                ])),
                RatingBarIndicator(rating: e.value.rating,
                  itemBuilder: (_, __) => const Icon(Icons.star, color: AppColors.accent),
                  itemCount: 5, itemSize: 13),
              ]),
              const SizedBox(height: 10),
              Text('"${e.value.comment}"', style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 12, fontStyle: FontStyle.italic, height: 1.5), maxLines: 4, overflow: TextOverflow.ellipsis),
            ]),
          ).animate(delay: (e.key * 100).ms).fade(duration: 400.ms).slideY(begin: 0.15),
        )),
      ]),
    );
  }

  Widget _buildLocationsSection() {
    final locs = [AppData.locationAhmedabad, AppData.locationGandhinagar];
    final colors = [AppColors.primary, AppColors.green];
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
      child: Column(children: [
        const SectionHeader(title: 'FIND US', subtitle: 'Two premium locations in Gujarat', titleColors: [AppColors.green, AppColors.primary]),
        const SizedBox(height: 24),
        ...locs.asMap().entries.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: NeonCard(
            glowColor: colors[e.key],
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.location_on, color: colors[e.key], size: 22),
                const SizedBox(width: 10),
                GradientText('GX ARENA ${e.value['city']!.toUpperCase()}',
                  colors: [colors[e.key], colors[e.key].withOpacity(0.7)],
                  style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800),
                ),
              ]),
              const SizedBox(height: 8),
              _locRow(Icons.place, e.value['address']!, colors[e.key]),
              const SizedBox(height: 5),
              _locRow(Icons.access_time, e.value['hours']!, colors[e.key]),
              const SizedBox(height: 5),
              _locRow(Icons.phone, e.value['phone']!, colors[e.key]),
              const SizedBox(height: 14),
              NeonButton(label: 'GET DIRECTIONS', icon: Icons.map, gradientColors: [colors[e.key], colors[e.key].withOpacity(0.7)], outlined: true, width: double.infinity, onTap: () {}),
            ]),
          ).animate(delay: (e.key * 200).ms).fade(duration: 400.ms).slideX(begin: e.key == 0 ? -0.15 : 0.15),
        )),
      ]),
    );
  }

  Widget _locRow(IconData icon, String text, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 2),
    child: Row(children: [
      Icon(icon, color: color, size: 13),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 12))),
    ]),
  );

  Widget _buildCTA() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF0A0A2A), Color(0xFF130030)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.purple.withOpacity(0.4)),
          boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.2), blurRadius: 40, spreadRadius: 5)],
        ),
        child: Column(children: [
          GlitchText('READY TO GAME?',
            style: GoogleFonts.outfit(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text('Book your slot now and step into the arena',
            style: GoogleFonts.outfit(color: AppColors.textSecondary, fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          NeonButton(label: 'BOOK SLOT NOW', icon: Icons.bolt, gradientColors: [AppColors.secondary, AppColors.purple], height: 56, fontSize: 15, onTap: () {}),
        ]),
      ).animate().fade(duration: 600.ms).scale(begin: const Offset(0.95, 0.95)),
    );
  }
}
