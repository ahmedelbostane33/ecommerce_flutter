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
      'address_id': addressid,
      'address_usersid': userId,
      'address_city': city,
      'address_name': name,
      'address_street': street,
      'address_lat': lat?.toString(),
      'address_long': long?.toString(),
    };
  }
}
