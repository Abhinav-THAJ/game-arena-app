import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class AppData {
  // === GAMING STATIONS ===
  static List<GamingStation> get stations => [
    GamingStation(
      id: 'pc1',
      name: 'OMEN BEAST',
      type: 'PC',
      specs: 'RTX 4090 • i9-14900K • 64GB DDR5 • 280Hz 4K',
      imageUrl: 'https://images.unsplash.com/photo-1587202372634-32705e3bf49c?w=600',
      pricePerHour: 120,
      isAvailable: true,
      availableGames: ['Valorant', 'CS2', 'GTA V', 'Cyberpunk 2077', 'Fortnite'],
      rating: 4.9,
      totalBookings: 1204,
    ),
    GamingStation(
      id: 'pc2',
      name: 'TITAN RIG',
      type: 'PC',
      specs: 'RTX 4080 • i7-14700K • 32GB DDR5 • 240Hz 2K',
      imageUrl: 'https://images.unsplash.com/photo-1593640408182-31c228b9f7a6?w=600',
      pricePerHour: 90,
      isAvailable: true,
      availableGames: ['Valorant', 'CS2', 'PUBG', 'Apex Legends', 'COD'],
      rating: 4.8,
      totalBookings: 987,
    ),
    GamingStation(
      id: 'ps5_1',
      name: 'PS5 PRO VIP',
      type: 'PS5',
      specs: 'PS5 Pro • 4K 120fps • DualSense Edge • OLED 55"',
      imageUrl: 'https://images.unsplash.com/photo-1606144042614-b2417e99c4e3?w=600',
      pricePerHour: 100,
      isAvailable: true,
      availableGames: ['God of War', 'Spider-Man 2', 'Last of Us', 'GT7', 'Wukong'],
      rating: 4.95,
      totalBookings: 2341,
    ),
    GamingStation(
      id: 'ps5_2',
      name: 'PS5 ARENA',
      type: 'PS5',
      specs: 'PS5 • 4K 60fps • 2x DualSense • 65" QLED',
      imageUrl: 'https://images.unsplash.com/photo-1607853202273-797f1c22a38e?w=600',
      pricePerHour: 80,
      isAvailable: false,
      availableGames: ['FIFA 25', 'NBA 2K25', 'Fortnite', 'Mortal Kombat'],
      rating: 4.7,
      totalBookings: 1876,
    ),
    GamingStation(
      id: 'vr1',
      name: 'VR DIMENSION',
      type: 'VR',
      specs: 'Meta Quest 3 Pro • Full Body Tracking • 8K Lenses',
      imageUrl: 'https://images.unsplash.com/photo-1593508512255-86ab42a8e620?w=600',
      pricePerHour: 150,
      isAvailable: true,
      availableGames: ['Beat Saber', 'Half-Life: Alyx', 'VR Chat', 'Superhot VR'],
      rating: 4.85,
      totalBookings: 654,
    ),
    GamingStation(
      id: 'xbox1',
      name: 'XBOX ELITE',
      type: 'Xbox',
      specs: 'Xbox Series X • 4K 120fps • Elite Controller S2',
      imageUrl: 'https://images.unsplash.com/photo-1621259182978-fbf93132d53d?w=600',
      pricePerHour: 85,
      isAvailable: true,
      availableGames: ['Halo Infinite', 'Forza Horizon 5', 'Starfield', 'Sea of Thieves'],
      rating: 4.75,
      totalBookings: 1122,
    ),
  ];

  // === PRICING PLANS ===
  static List<PricingPlan> get pricingPlans => [
    PricingPlan(
      id: 'casual',
      name: 'CASUAL',
      subtitle: 'Walk-in gaming',
      pricePerHour: 80,
      features: [
        'Access to all PC stations',
        'Standard peripherals',
        'HD 144Hz monitors',
        'Free beverages',
      ],
      isPopular: false,
      type: 'PC',
      highlightColor: AppColors.green,
      badgeText: 'STARTER',
    ),
    PricingPlan(
      id: 'pro',
      name: 'PRO GAMER',
      subtitle: 'Premium PC experience',
      pricePerHour: 120,
      features: [
        'RTX 4090 / 4080 PCs',
        'Pro peripherals (Logitech G Pro)',
        '240Hz+ 4K monitors',
        'Priority booking',
        'Free snacks & drinks',
        'Noise-cancelling headset',
      ],
      isPopular: true,
      type: 'PC',
      highlightColor: AppColors.primary,
      badgeText: 'MOST POPULAR',
    ),
    PricingPlan(
      id: 'console',
      name: 'CONSOLE KING',
      subtitle: 'PS5 & Xbox elite',
      pricePerHour: 100,
      features: [
        'PS5 Pro / Xbox Series X',
        'Latest game library (200+)',
        '4K OLED/QLED screens',
        'DualSense Edge controller',
        'Free beverages',
      ],
      isPopular: false,
      type: 'Console',
      highlightColor: AppColors.secondary,
      badgeText: 'CONSOLE',
    ),
    PricingPlan(
      id: 'vr',
      name: 'VR MASTER',
      subtitle: 'Full immersion VR',
      pricePerHour: 150,
      features: [
        'Meta Quest 3 Pro',
        'Full room-scale VR',
        'Full body tracking',
        'VR instructor (on request)',
        'Premium VR game library',
        'Exclusive experience',
      ],
      isPopular: false,
      type: 'VR',
      highlightColor: AppColors.purple,
      badgeText: 'PREMIUM',
    ),
  ];

  // === MEMBERSHIPS ===
  static List<Membership> get memberships => [
    Membership(
      id: 'bronze',
      name: 'BRONZE',
      monthlyPrice: 999,
      benefits: [
        '15 hours per month',
        '10% discount on extra hours',
        'Priority weekday booking',
        'Monthly newsletter',
      ],
      hoursPerMonth: 15,
      hasVIPAccess: false,
      colorTag: '#CD7F32',
    ),
    Membership(
      id: 'silver',
      name: 'SILVER',
      monthlyPrice: 1799,
      benefits: [
        '30 hours per month',
        '20% discount on extra hours',
        'Priority all-day booking',
        'Free 1 tournament entry/month',
        'Exclusive member events',
      ],
      hoursPerMonth: 30,
      hasVIPAccess: false,
      colorTag: '#C0C0C0',
    ),
    Membership(
      id: 'gold',
      name: 'GOLD VIP',
      monthlyPrice: 2999,
      benefits: [
        '60 hours per month',
        '30% discount on extra hours',
        'VIP lounge access',
        '2 free tournament entries/month',
        'Dedicated gaming station',
        'Free snacks & beverages',
        'Personalized game library',
        'Birthday special package',
      ],
      hoursPerMonth: 60,
      hasVIPAccess: true,
      colorTag: '#FFD700',
    ),
  ];

  // === TOURNAMENTS ===
  static List<Tournament> get tournaments => [
    Tournament(
      id: 't1',
      name: 'VALORANT CHAMPIONSHIP',
      game: 'Valorant',
      gameImage: 'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=400',
      date: DateTime.now().add(const Duration(days: 5)),
      prize: '₹25,000',
      maxParticipants: 32,
      currentParticipants: 24,
      entryFee: 299,
      status: 'upcoming',
    ),
    Tournament(
      id: 't2',
      name: 'FIFA 25 GRAND PRIX',
      game: 'FIFA 25',
      gameImage: 'https://images.unsplash.com/photo-1574717234979-fbdddbc25878?w=400',
      date: DateTime.now().add(const Duration(days: 12)),
      prize: '₹15,000',
      maxParticipants: 16,
      currentParticipants: 9,
      entryFee: 199,
      status: 'upcoming',
    ),
    Tournament(
      id: 't3',
      name: 'CS2 SHOWDOWN',
      game: 'CS2',
      gameImage: 'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=400',
      date: DateTime.now().subtract(const Duration(days: 1)),
      prize: '₹20,000',
      maxParticipants: 20,
      currentParticipants: 20,
      entryFee: 249,
      status: 'ongoing',
    ),
    Tournament(
      id: 't4',
      name: 'MORTAL KOMBAT CLASH',
      game: 'Mortal Kombat 1',
      gameImage: 'https://images.unsplash.com/photo-1493711662062-fa541adb3fc8?w=400',
      date: DateTime.now().add(const Duration(days: 20)),
      prize: '₹10,000',
      maxParticipants: 16,
      currentParticipants: 4,
      entryFee: 149,
      status: 'upcoming',
    ),
  ];

  // === REVIEWS ===
  static List<Review> get reviews => [
    Review(
      id: 'r1',
      userName: 'Arjun Mehta',
      userAvatar: 'https://i.pravatar.cc/100?img=11',
      rating: 5.0,
      comment: 'Best gaming centre in the city! The RTX 4090 PC is absolutely insane. Valorant at 280fps on a 4K screen is a different experience. Coming back every weekend!',
      date: DateTime.now().subtract(const Duration(days: 2)),
      stationType: 'PC',
    ),
    Review(
      id: 'r2',
      userName: 'Priya Shah',
      userAvatar: 'https://i.pravatar.cc/100?img=47',
      rating: 5.0,
      comment: 'VR experience was mind-blowing! Beat Saber with full body tracking is something else. Staff was super helpful. Totally worth every rupee.',
      date: DateTime.now().subtract(const Duration(days: 5)),
      stationType: 'VR',
    ),
    Review(
      id: 'r3',
      userName: 'Rahul Patel',
      userAvatar: 'https://i.pravatar.cc/100?img=33',
      rating: 4.8,
      comment: 'PS5 Pro section is outstanding. Played God of War Ragnarok on the 55" OLED - absolutely stunning. Gold membership is a steal at this quality.',
      date: DateTime.now().subtract(const Duration(days: 8)),
      stationType: 'PS5',
    ),
    Review(
      id: 'r4',
      userName: 'Kiran Desai',
      userAvatar: 'https://i.pravatar.cc/100?img=22',
      rating: 5.0,
      comment: 'Participated in Valorant tournament - super well organized, great prize pool. Friendly community. This place is a gem for serious gamers!',
      date: DateTime.now().subtract(const Duration(days: 14)),
      stationType: 'PC',
    ),
  ];

  // === TIME SLOTS ===
  static List<String> get timeSlots => [
    '9:00 AM', '10:00 AM', '11:00 AM',
    '12:00 PM', '1:00 PM', '2:00 PM',
    '3:00 PM', '4:00 PM', '5:00 PM',
    '6:00 PM', '7:00 PM', '8:00 PM',
    '9:00 PM', '10:00 PM',
  ];

  // === DURATIONS ===
  static List<int> get durations => [1, 2, 3, 4, 5, 6];

  // === LOCATION INFO ===
  static const Map<String, String> locationAhmedabad = {
    'city': 'Ahmedabad',
    'address': 'Shop 12, Tech Square, Satellite Road',
    'hours': '9:00 AM – 11:00 PM (Daily)',
    'phone': '+91 98765 43210',
  };
  static const Map<String, String> locationGandhinagar = {
    'city': 'Gandhinagar',
    'address': 'GX Plaza, Sector 21, Gandhinagar',
    'hours': '10:00 AM – 11:00 PM (Daily)',
    'phone': '+91 98765 43211',
  };
}
