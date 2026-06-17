import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/booking_model.dart';
import '../models/temple_model.dart';

class BookingService {
  // Connect to Go Fiber local server. 
  // Under Android Emulator, localhost is 10.0.2.2.
  static const String baseUrl = 'http://localhost:8081/api';
  static const String androidEmulatorUrl = 'http://10.0.2.2:8081/api';

  static String get _effectiveUrl {
    // In a production context, this would check host platform or environment.
    // For local paired testing, we return localhost. 
    return baseUrl;
  }

  Future<BookingModel> createBooking({
    required String userName,
    required String userAddress,
    required String templeId,
    required String templeName,
    required String deityName,
    required String bookingDate,
    required String bookingTime,
    required String devoteeName,
    required String devoteeRelationship,
    required String devoteeNakshatra,
    required String devoteeGothram,
    required bool hasPrasadamDelivery,
    String? shippingName,
    String? shippingPhone,
    String? shippingAddressLine1,
    String? shippingAddressLine2,
    String? shippingCity,
    String? shippingState,
    String? shippingPincode,
  }) async {
    final response = await http.post(
      Uri.parse('$_effectiveUrl/bookings'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'user_id': 'a284c526-6e96-403a-a8a1-6343eca6b03f',
        'user_name': userName,
        'user_address': userAddress,
        'temple_id': templeId,
        'temple_name': templeName,
        'deity_name': deityName,
        'booking_date': bookingDate,
        'booking_time': bookingTime,
        'devotee_name': devoteeName,
        'devotee_relationship': devoteeRelationship,
        'devotee_nakshatra': devoteeNakshatra,
        'devotee_gothram': devoteeGothram,
        'has_prasadam_delivery': hasPrasadamDelivery,
        if (hasPrasadamDelivery) ...{
          'shipping_name': shippingName ?? '',
          'shipping_phone': shippingPhone ?? '',
          'shipping_address_line1': shippingAddressLine1 ?? '',
          'shipping_address_line2': shippingAddressLine2 ?? '',
          'shipping_city': shippingCity ?? '',
          'shipping_state': shippingState ?? '',
          'shipping_pincode': shippingPincode ?? '',
        }
      }),
    );

    if (response.statusCode == 201) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        return BookingModel.fromJson(decoded['data']);
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to create booking');
  }

  Future<List<BookingModel>> fetchBookings() async {
    final response = await http.get(
      Uri.parse('$_effectiveUrl/bookings?user_id=devotee_user_123'),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        final list = decoded['data'] as List;
        return list.map((item) => BookingModel.fromJson(item)).toList();
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to fetch bookings');
  }

  Future<List<TempleModel>> fetchTemples() async {
    final response = await http.get(
      Uri.parse('$_effectiveUrl/temples'),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        final list = decoded['data'] as List;
        return list.map((item) => TempleModel.fromJson(item)).toList();
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to fetch temples');
  }

  Future<BookingModel> fetchBookingDetails(String bookingId) async {
    final response = await http.get(Uri.parse('$_effectiveUrl/bookings/$bookingId'));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        return BookingModel.fromJson(decoded['data']);
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to fetch booking details');
  }
}
