class PrasadamOrderModel {
  final String id;
  final String bookingId;
  final String userId;
  final String shippingName;
  final String shippingPhone;
  final String shippingAddressLine1;
  final String shippingAddressLine2;
  final String shippingCity;
  final String shippingState;
  final String shippingPincode;
  final double flatFee;
  final String status;
  final String shiprocketOrderId;
  final String shiprocketShipmentId;
  final String trackingNumber;
  final String trackingUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  PrasadamOrderModel({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.shippingName,
    required this.shippingPhone,
    required this.shippingAddressLine1,
    required this.shippingAddressLine2,
    required this.shippingCity,
    required this.shippingState,
    required this.shippingPincode,
    required this.flatFee,
    required this.status,
    required this.shiprocketOrderId,
    required this.shiprocketShipmentId,
    required this.trackingNumber,
    required this.trackingUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PrasadamOrderModel.fromJson(Map<String, dynamic> json) {
    return PrasadamOrderModel(
      id: json['id'] ?? '',
      bookingId: json['booking_id'] ?? '',
      userId: json['user_id'] ?? '',
      shippingName: json['shipping_name'] ?? '',
      shippingPhone: json['shipping_phone'] ?? '',
      shippingAddressLine1: json['shipping_address_line1'] ?? '',
      shippingAddressLine2: json['shipping_address_line2'] ?? '',
      shippingCity: json['shipping_city'] ?? '',
      shippingState: json['shipping_state'] ?? '',
      shippingPincode: json['shipping_pincode'] ?? '',
      flatFee: (json['flat_fee'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'PENDING',
      shiprocketOrderId: json['shiprocket_order_id'] ?? '',
      shiprocketShipmentId: json['shiprocket_shipment_id'] ?? '',
      trackingNumber: json['tracking_number'] ?? '',
      trackingUrl: json['tracking_url'] ?? '',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'user_id': userId,
      'shipping_name': shippingName,
      'shipping_phone': shippingPhone,
      'shipping_address_line1': shippingAddressLine1,
      'shipping_address_line2': shippingAddressLine2,
      'shipping_city': shippingCity,
      'shipping_state': shippingState,
      'shipping_pincode': shippingPincode,
      'flat_fee': flatFee,
      'status': status,
      'shiprocket_order_id': shiprocketOrderId,
      'shiprocket_shipment_id': shiprocketShipmentId,
      'tracking_number': trackingNumber,
      'tracking_url': trackingUrl,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
