import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/app_data.dart';

class BookingProvider extends ChangeNotifier {
  List<BookingSlot> _bookings = [];
  GamingStation? _selectedStation;
  DateTime _selectedDate = DateTime.now();
  String? _selectedTimeSlot;
  int _selectedDuration = 1;
  String _selectedLocation = 'Ahmedabad';

  List<BookingSlot> get bookings => _bookings;
  GamingStation? get selectedStation => _selectedStation;
  DateTime get selectedDate => _selectedDate;
  String? get selectedTimeSlot => _selectedTimeSlot;
  int get selectedDuration => _selectedDuration;
  String get selectedLocation => _selectedLocation;

  double get totalPrice =>
      (_selectedStation?.pricePerHour ?? 0) * _selectedDuration;

  List<GamingStation> get availableStations =>
      AppData.stations.where((s) => s.isAvailable).toList();

  void selectStation(GamingStation station) {
    _selectedStation = station;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void selectTimeSlot(String slot) {
    _selectedTimeSlot = slot;
    notifyListeners();
  }

  void selectDuration(int hours) {
    _selectedDuration = hours;
    notifyListeners();
  }

  void selectLocation(String location) {
    _selectedLocation = location;
    notifyListeners();
  }

  bool confirmBooking({
    required String customerName,
    required String customerPhone,
  }) {
    if (_selectedStation == null ||
        _selectedTimeSlot == null) {
      return false;
    }
    final booking = BookingSlot(
      id: 'BK${DateTime.now().millisecondsSinceEpoch}',
      stationId: _selectedStation!.id,
      stationName: _selectedStation!.name,
      date: _selectedDate,
      timeSlot: _selectedTimeSlot!,
      durationHours: _selectedDuration,
      totalPrice: totalPrice,
      status: 'confirmed',
      customerName: customerName,
      customerPhone: customerPhone,
    );
    _bookings.insert(0, booking);
    _selectedStation = null;
    _selectedTimeSlot = null;
    _selectedDuration = 1;
    notifyListeners();
    return true;
  }

  void cancelBooking(String bookingId) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      _bookings[index] = BookingSlot(
        id: _bookings[index].id,
        stationId: _bookings[index].stationId,
        stationName: _bookings[index].stationName,
        date: _bookings[index].date,
        timeSlot: _bookings[index].timeSlot,
        durationHours: _bookings[index].durationHours,
        totalPrice: _bookings[index].totalPrice,
        status: 'cancelled',
        customerName: _bookings[index].customerName,
        customerPhone: _bookings[index].customerPhone,
      );
      notifyListeners();
    }
  }

  List<BookingSlot> get activeBookings =>
      _bookings.where((b) => b.status == 'confirmed').toList();

  List<BookingSlot> get pastBookings =>
      _bookings.where((b) => b.status != 'confirmed').toList();
}
