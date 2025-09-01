
/// Helpers (ثابتة في ملف utils مثلاً)
int parseInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is double) return value.toInt();
  return int.tryParse(value.toString()) ?? 0;
}

double parseDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}

/// Dashboard Model
class DashboardModel {
  final int totalOrders;
  final int totalUsers;
  final int totalCategories;
  final int totalItems;
  final int totalDeliveries;

  final List<OrderStatusGroup> ordersByStatus; // ✅ أضفناها صح
  final List<TopUser> topUsers;
  final List<Item> topSelling;
  final List<Item> topRated;

  final List<Item> newItems;
  final List<UserModel> newUsers;
  final List<DeliveryModel> newDeliveries;
  final List<OrderModel> orders;

  final int pendingDelivery;
  final int approveDelivery;

  final int pendingOrders;
  final int acceptedOrders;
  final int onDeliveryOrders;
  final int approvedByDriver;
  final int paidOrders;
  final int canceledOrders;
  final int deliveredOrders;

  final double totalSales;

  DashboardModel({
    required this.totalOrders,
    required this.totalUsers,
    required this.totalCategories,
    required this.totalItems,
    required this.totalDeliveries,
    required this.ordersByStatus,
    required this.topUsers,
    required this.topSelling,
    required this.topRated,
    required this.newItems,
    required this.newUsers,
    required this.newDeliveries,
    required this.pendingDelivery,
    required this.approveDelivery,
    required this.pendingOrders,
    required this.acceptedOrders,
    required this.onDeliveryOrders,
    required this.approvedByDriver,
    required this.paidOrders,
    required this.canceledOrders,
    required this.deliveredOrders,
    required this.totalSales,
    required this.orders,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalOrders: parseInt(json['totalOrders']),
      totalUsers: parseInt(json['totalUsers']),
      totalCategories: parseInt(json['totalCategories']),
      totalItems: parseInt(json['totalItems']),
      totalDeliveries: parseInt(json['totalDeliveries']),

      ordersByStatus: (json['ordersByStatus'] as List? ?? [])
          .map((e) => OrderStatusGroup.fromJson(e))
          .toList(), // ✅ عملنا لها parsing

      topUsers: (json['topUsers'] as List? ?? [])
          .map((e) => TopUser.fromJson(e))
          .toList(),
      topSelling: (json['topSelling'] as List? ?? [])
          .map((e) => Item.fromJson(e))
          .toList(),
      topRated: (json['topRated'] as List? ?? [])
          .map((e) => Item.fromJson(e))
          .toList(),
      newItems: (json['newItems'] as List? ?? [])
          .map((e) => Item.fromJson(e))
          .toList(),
      newUsers: (json['newUsers'] as List? ?? [])
          .map((e) => UserModel.fromJson(e))
          .toList(),
      newDeliveries: (json['newDeliveries'] as List? ?? [])
          .map((e) => DeliveryModel.fromJson(e))
          .toList(),
      orders: (json['orders'] as List? ?? [])
          .map((e) => OrderModel.fromJson(e))
          .toList(),

      pendingDelivery: parseInt(json['PendingDelivery']),
      approveDelivery: parseInt(json['ApproveDelivery']),
      pendingOrders: parseInt(json['pendingOrders']),
      acceptedOrders: parseInt(json['acceptedOrders']),
      onDeliveryOrders: parseInt(json['onDeliveryOrders']),
      approvedByDriver: parseInt(json['approvedByDriver']),
      paidOrders: parseInt(json['paidOrders']),
      canceledOrders: parseInt(json['canceledOrders']),
      deliveredOrders: parseInt(json['deliveredOrders']),
      totalSales: parseDouble(json['totalSales']),
    );
  }
}
/// Top Users
class TopUser {
  final int userId;
  final String name;
  final String email;
  final String phone;
  final String city;
  final String address;
  final String street;
  final int totalOrders;
  final double totalSpent;

  TopUser({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
    required this.address,
    required this.street,
    required this.totalOrders,
    required this.totalSpent,
  });

  factory TopUser.fromJson(Map<String, dynamic> json) {
    return TopUser(
      userId: parseInt(json['user_id']),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      street: json['street'] ?? '',
      totalOrders: parseInt(json['total_orders']),
      totalSpent: parseDouble(json['total_spent']),
    );
  }
}

/// Items (Top Selling / Top Rated / New Items)
class Item {
  final int id;
  final String name;
  final double price;
  final int count;
  final double averageRating;

  Item({
    required this.id,
    required this.name,
    required this.price,
    required this.count,
    required this.averageRating,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: parseInt(json['id']),
      name: json['items_name'] ?? "",
      price: parseDouble(json['items_price']),
      count: parseInt(json['items_count']),
      averageRating: parseDouble(json['average_rating']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items_name': name,
      'items_price': price,
      'items_count': count,
      'average_rating': averageRating,
    };
  }
}

/// User
class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final List<AddressModel> addresses; // مستخدم ممكن يبقى ليه أكتر من عنوان

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.addresses,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: int.tryParse(json['user_id'].toString()) ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      
      
      addresses: (json['addresses'] as List<dynamic>? ?? [])
          .map((e) => AddressModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'addresses': addresses.map((e) => e.toJson()).toList(),
    };
  }
}
/// Delivery
class DeliveryModel {
  final int id;
  final String name;

  DeliveryModel({required this.id, required this.name});

  factory DeliveryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryModel(
      id: parseInt(json['delivery_id']),
      name: json['delivery_name'] ?? '',
    );
  }
}

/// Order (للتكامل لاحقاً)
class OrderModel {
  final int id;
  final int status;
  final double total;
  final UserModel? user;
  final DeliveryModel? delivery;
    final List<AddressModel> addresses; 

  OrderModel({
    required this.id,
    required this.status,
    required this.total,
    this.user,
    this.delivery,
    required this.addresses, // Add this.
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: parseInt(json['id'] ?? json['orders_id']),
      status: parseInt(json['orders_status']),
      total: parseDouble(json['orders_totalprice']), 

      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      delivery: json['delivery'] != null
          ? DeliveryModel.fromJson(json['delivery'])
          : null,
           addresses: (json['addresses'] as List<dynamic>? ?? [])
          .map((e) => AddressModel.fromJson(e))
          .toList(),
    );
  }


}




  class OrderStatusGroup {
  final String status;
  final int total;
  final List<OrderModel> orders;

  OrderStatusGroup({
    required this.status,
    required this.total,
    required this.orders,
  });

  factory OrderStatusGroup.fromJson(Map<String, dynamic> json) {
    return OrderStatusGroup(
      status: json['status'] ?? '',
      total: parseInt(json['total']),
      orders: (json['orders'] as List? ?? [])
          .map((e) => OrderModel.fromJson(e))
          .toList(),
    );
  }
}


class AddressModel {
  final int id;
  final int userId;
  final String city;
  final String name;
  final String street;
  final double lat;
  final double long;

  AddressModel({
    required this.id,
    required this.userId,
    required this.city,
    required this.name,
    required this.street,
    required this.lat,
    required this.long,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: int.tryParse(json['address_id'].toString()) ?? 0,
      userId: int.tryParse(json['address_usersid'].toString()) ?? 0,
      city: json['address_city'] ?? '',
      name: json['address_name'] ?? '',
      street: json['address_street'] ?? '',
      lat: double.tryParse(json['address_lat'].toString()) ?? 0.0,
      long: double.tryParse(json['address_long'].toString()) ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address_id': id,
      'address_usersid': userId,
      'address_city': city,
      'address_name': name,
      'address_street': street,
      'address_lat': lat,
      'address_long': long,
    };
  }

  /// 🔥 Helper لعرض العنوان
  String get fullAddress => "$city, $street ($name)";
}
