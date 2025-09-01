import 'package:flutter/material.dart';
import 'address_model.dart';

enum OrderStatus {
  pending,
  approvedByAdmin,
  approvedBydelivery,
  delivered,
  collected,
  canceled
}

class OrderModel {
  final int ordersId;
  final int ordersUsersid;
  final String ordersAddress;
  final int ordersType;
  final int ordersPricedelivery;
  final int ordersPaymentmethod;
  final int ordersPrice;
  final int ordersTotalprice;
  final int ordersStatus;
  final dynamic ordersCoupon;
  final String ordersDate;
  final double? rating;
  final String? comment;
  final Map<String, dynamic>? user;
  final List<Map<String, dynamic>> carts;
  final AddressModel? address;

  OrderModel({
    required this.ordersId,
    required this.ordersUsersid,
    required this.ordersAddress,
    required this.ordersType,
    required this.ordersPricedelivery,
    required this.ordersPaymentmethod,
    required this.ordersPrice,
    required this.ordersTotalprice,
    required this.ordersStatus,
    required this.ordersCoupon,
    required this.ordersDate,
    required this.user,
    required this.carts,
    this.rating,
    this.comment,
    this.address,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      ordersId: json['orders_id'] ?? 0,
      ordersUsersid: json['orders_usersid'] ?? 0,
      ordersType: json['orders_type'] ?? 0,
      ordersPricedelivery: json['orders_pricedelivery'] ?? 0,
      ordersPaymentmethod: json['orders_paymentmethod'] ?? 0,
      ordersPrice: json['orders_price'] ?? 0,
      ordersTotalprice: json['orders_totalprice'] ?? 0,
      ordersStatus: json['orders_status'] ?? 0,
      ordersAddress: json['ordersAddress']?.toString() ?? "",
      ordersCoupon: json['ordersCoupon'],
      ordersDate: json['orders_date']?.toString() ?? '',
      rating: json['rating'] != null
          ? double.tryParse(json['rating'].toString())
          : null,
      comment: json['comment']?.toString(),
      user:
          json['user'] != null ? Map<String, dynamic>.from(json['user']) : null,
      carts: List<Map<String, dynamic>>.from(
        json['carts'].map((e) => Map<String, dynamic>.from(e)).toList(),
      ),
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : null,
    );
  }

  // 🧠 Getters للـ Items
  Map<String, dynamic>? get firstCart => carts.isNotEmpty ? carts[0] : null;
  Map<String, dynamic>? get firstItem => firstCart?['item'];
  String get firstItemName => firstItem?['items_name'] ?? 'غير متوفر';
  String get firstItemPrice =>
      firstItem?['items_price'].toString() ?? 'غير معروف';
  String get totalprice => ordersTotalprice.toString() ?? 'غير معروف';

  // 🧠 Getters للـ User
  String get userName => user?['name'] ?? 'غير معروف';
  String get userPhone => user?['phone'] ?? 'غير متاح';

  // 🧠 تحويل status → Enum
  OrderStatus get status {
    switch (ordersStatus) {
      case 1:
        return OrderStatus.pending;
      case 2:
        return OrderStatus.approvedByAdmin;
      case 3:
        return OrderStatus.approvedBydelivery;
      case 4:
        return OrderStatus.delivered;
      case 5:
        return OrderStatus.collected;
      case 6:
        return OrderStatus.canceled;

      default:
        return OrderStatus.pending;
    }
  }

  // 🧠 نصوص للحالة
  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return "في الانتظار ⏳";
      case OrderStatus.approvedByAdmin:
        return " موافق عليها ✅";
      case OrderStatus.approvedBydelivery:
        return " تم استلام الطلب 📦";
      case OrderStatus.delivered:
        return "تم التوصيل على المستلم 🚚";
      case OrderStatus.collected:
        return " 💰تم التحصيل";
      case OrderStatus.canceled:
        return "ملغي 🚫";
    }
  }

  // 🧠 أيقونات للحالة
  IconData get statusIcon {
    switch (status) {
      case OrderStatus.pending:
        return Icons.hourglass_empty;
      case OrderStatus.approvedByAdmin:
        return Icons.verified_user;
      case OrderStatus.approvedBydelivery:
        return Icons.person_pin;
      case OrderStatus.delivered:
        return Icons.delivery_dining;
      case OrderStatus.collected:
        return Icons.check_circle;
      case OrderStatus.canceled:
        return Icons.cancel;
    }
  }

  // 🧠 ألوان للحالة
  Color get statusColor {
    switch (status) {
      case OrderStatus.pending:
        return Colors.grey;
      case OrderStatus.approvedByAdmin:
        return Colors.green;
      case OrderStatus.approvedBydelivery:
        return Colors.blue;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.collected:
        return Colors.green;
      case OrderStatus.canceled:
        return Colors.red;
    }
  }
}
