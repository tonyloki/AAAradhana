import '../../prasadam/models/prasadam_order_model.dart';

class BookingModel {
  final String id;
  final String userId;
  final String userName;
  final String userAddress;
  final String templeId;
  final String templeName;
  final String deityName;
  final String bookingDate;
  final String bookingTime;
  final String devoteeName;
  final String devoteeRelationship;
  final String devoteeNakshatra;
  final String devoteeGothram;
  final bool hasPrasadamDelivery;
  final double abhishekamFee;
  final double platformFee;
  final double gst;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<BookingItemModel>? items;
  final PrasadamOrderModel? prasadamOrder;

  BookingModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAddress,
    required this.templeId,
    required this.templeName,
    required this.deityName,
    required this.bookingDate,
    required this.bookingTime,
    required this.devoteeName,
    required this.devoteeRelationship,
    required this.devoteeNakshatra,
    required this.devoteeGothram,
    required this.hasPrasadamDelivery,
    required this.abhishekamFee,
    required this.platformFee,
    required this.gst,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.items,
    this.prasadamOrder,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      userName: json['user_name'] ?? '',
      userAddress: json['user_address'] ?? '',
      templeId: json['temple_id'] ?? '',
      templeName: json['temple_name'] ?? '',
      deityName: json['deity_name'] ?? '',
      bookingDate: json['booking_date'] ?? '',
      bookingTime: json['booking_time'] ?? '',
      devoteeName: json['devotee_name'] ?? '',
      devoteeRelationship: json['devotee_relationship'] ?? 'Self',
      devoteeNakshatra: json['devotee_nakshatra'] ?? '',
      devoteeGothram: json['devotee_gothram'] ?? '',
      hasPrasadamDelivery: json['has_prasadam_delivery'] ?? false,
      abhishekamFee: (json['abhishekam_fee'] as num?)?.toDouble() ?? 0.0,
      platformFee: (json['platform_fee'] as num?)?.toDouble() ?? 0.0,
      gst: (json['gst'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'PENDING',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : DateTime.now(),
      items: json['items'] != null
          ? (json['items'] as List).map((i) => BookingItemModel.fromJson(i)).toList()
          : null,
      prasadamOrder: json['prasadam_order'] != null
          ? PrasadamOrderModel.fromJson(json['prasadam_order'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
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
      'abhishekam_fee': abhishekamFee,
      'platform_fee': platformFee,
      'gst': gst,
      'total_amount': totalAmount,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'items': items?.map((i) => i.toJson()).toList(),
      'prasadam_order': prasadamOrder?.toJson(),
    };
  }
}

class BookingItemModel {
  final String id;
  final String bookingId;
  final String itemName;
  final double price;
  final int quantity;

  BookingItemModel({
    required this.id,
    required this.bookingId,
    required this.itemName,
    required this.price,
    required this.quantity,
  });

  factory BookingItemModel.fromJson(Map<String, dynamic> json) {
    return BookingItemModel(
      id: json['id'] ?? '',
      bookingId: json['booking_id'] ?? '',
      itemName: json['item_name'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'item_name': itemName,
      'price': price,
      'quantity': quantity,
    };
  }
}
