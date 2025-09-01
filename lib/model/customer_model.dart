class CustomerModel {
  final int userId;
  final String name;
  final String email;
  final String phone;
  final int usersApprove;
  final String? verifycode;
  final String? expireAt;
  final String? emailVerifiedAt;
  final String? createdAt;
  final String? updatedAt;
  final AddressModel? address; // Define the address property here

  CustomerModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.usersApprove,
    this.verifycode,
    this.expireAt,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.address,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      userId: json['user_id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      usersApprove: json['users_approve'] ?? 0,
      verifycode: json['verifycode'],
      expireAt: json['expire_at'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'address': address?.toJson(), // Use address?.toJson() to handle null safety
      'phone': phone,
    };
  }
}


class AddressModel {
  final int addressid;
  final int userId;
  final String city;
  final String street;
  final String name;
  final double? lat;
  final double? long;

  AddressModel({
    required this.addressid,
    required this.userId,
    required this.city,
    required this.name,
    required this.street,
    this.lat,
    this.long,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      addressid: int.parse(json['address_id'].toString()),
      userId: int.parse(json['address_usersid'].toString()),
      city: json['address_city'] ?? '',
      name: json['address_name'] ?? '',
      street: json['address_street'] ?? '',
      lat: json['address_lat'] != null ? double.tryParse(json['address_lat'].toString()) : null,
      long: json['address_long'] != null ? double.tryParse(json['address_long'].toString()) : null,
    );
  }
  
  toJson() {
    return {
      'address_city': city,
      'address_name': name,
      'address_street': street,
      'address_lat': lat?.toString(),
      'address_long': long?.toString(),
    };
  }
}
