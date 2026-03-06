import 'package:flutter/material.dart';

// Booking Model
class BookingSlot {
  final String id;
  final String stationId;
  final String stationName;
  final DateTime date;
  final String timeSlot;
  final int durationHours;
  final double totalPrice;
  final String status; // 'confirmed', 'pending', 'cancelled'
  final String customerName;
  final String customerPhone;

  BookingSlot({
    required this.id,
    required this.stationId,
    required this.stationName,
    required this.date,
    required this.timeSlot,
    required this.durationHours,
    required this.totalPrice,
    required this.status,
    required this.customerName,
    required this.customerPhone,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'stationId': stationId,
    'stationName': stationName,
    'date': date.toIso8601String(),
    'timeSlot': timeSlot,
    'durationHours': durationHours,
    'totalPrice': totalPrice,
    'status': status,
    'customerName': customerName,
    'customerPhone': customerPhone,
  };

  factory BookingSlot.fromJson(Map<String, dynamic> json) => BookingSlot(
    id: json['id'],
    stationId: json['stationId'],
    stationName: json['stationName'],
    date: DateTime.parse(json['date']),
    timeSlot: json['timeSlot'],
    durationHours: json['durationHours'],
    totalPrice: (json['totalPrice'] as num).toDouble(),
    status: json['status'],
    customerName: json['customerName'],
    customerPhone: json['customerPhone'],
  );
}

// Gaming Station Model
class GamingStation {
  final String id;
  final String name;
  final String type; // 'PC', 'PS5', 'Xbox', 'VR'
  final String specs;
  final String imageUrl;
  final double pricePerHour;
  final bool isAvailable;
  final List<String> availableGames;
  final double rating;
  final int totalBookings;

  GamingStation({
    required this.id,
    required this.name,
    required this.type,
    required this.specs,
    required this.imageUrl,
    required this.pricePerHour,
    required this.isAvailable,
    required this.availableGames,
    required this.rating,
    required this.totalBookings,
  });
}

// Pricing Plan Model
class PricingPlan {
  final String id;
  final String name;
  final String subtitle;
  final double pricePerHour;
  final List<String> features;
  final bool isPopular;
  final String type;
  final Color? highlightColor;
  final String badgeText;

  PricingPlan({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.pricePerHour,
    required this.features,
    required this.isPopular,
    required this.type,
    this.highlightColor,
    this.badgeText = '',
  });
}

// Tournament Model
class Tournament {
  final String id;
  final String name;
  final String game;
  final String gameImage;
  final DateTime date;
  final String prize;
  final int maxParticipants;
  final int currentParticipants;
  final double entryFee;
  final String status;

  Tournament({
    required this.id,
    required this.name,
    required this.game,
    required this.gameImage,
    required this.date,
    required this.prize,
    required this.maxParticipants,
    required this.currentParticipants,
    required this.entryFee,
    required this.status,
  });
}

// Review Model
class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final DateTime date;
  final String stationType;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
    required this.stationType,
  });
}

// Membership Model
class Membership {
  final String id;
  final String name;
  final double monthlyPrice;
  final List<String> benefits;
  final int hoursPerMonth;
  final bool hasVIPAccess;
  final String colorTag;

  Membership({
    required this.id,
    required this.name,
    required this.monthlyPrice,
    required this.benefits,
    required this.hoursPerMonth,
    required this.hasVIPAccess,
    required this.colorTag,
  });
}
