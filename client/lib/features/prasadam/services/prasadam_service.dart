import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prasadam_order_model.dart';
import '../../booking/services/booking_service.dart';

class PrasadamService {
  static const String baseUrl = BookingService.baseUrl;
  static const String androidEmulatorUrl = BookingService.androidEmulatorUrl;

  static String get _effectiveUrl {
    return baseUrl; // localhost
  }

  Future<PrasadamOrderModel> fetchOrderDetails(String orderId) async {
    final response = await http.get(Uri.parse('$_effectiveUrl/prasadam/orders/$orderId'));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        return PrasadamOrderModel.fromJson(decoded['data']);
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to fetch order details');
  }

  Future<List<PrasadamOrderModel>> fetchOrders() async {
    final response = await http.get(
      Uri.parse('$_effectiveUrl/prasadam/orders?user_id=devotee_user_123'),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        final list = decoded['data'] as List;
        return list.map((item) => PrasadamOrderModel.fromJson(item)).toList();
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to fetch orders');
  }

  // Simulate updating status (e.g. for testing timeline changes in UI)
  Future<PrasadamOrderModel> updateOrderStatus(String orderId, String status) async {
    final response = await http.put(
      Uri.parse('$_effectiveUrl/prasadam/orders/$orderId/status'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'status': status}),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['success'] == true) {
        return PrasadamOrderModel.fromJson(decoded['data']);
      }
    }
    throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to update order status');
  }
}
