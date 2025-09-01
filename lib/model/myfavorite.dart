import 'package:flutter/foundation.dart';

@immutable
class MyFavoriteModel {
  @override
  String toString() {
    return 'MyFavoriteModel(itemsId: $itemsId, name: $itemsName, price: $itemsPrice, favoriteId: $favoriteId)';
  }

  final String? favoriteId;
  final String? favoriteUsersid;
  final String? favoriteItemsid;
  final String? itemsId;
  final String? itemsName;
  final String? itemsNameAr;
  final String? itemsDesc;
  final String? itemsDescAr;
  final String? itemsImage;
  final int itemsCount;
  final bool itemsActive;
  final double itemsPrice;
  final double itemsDiscount;
  final String itemsDate;
  final String? itemsCat;
  final String? usersId;

  const MyFavoriteModel({
    this.favoriteId,
    this.favoriteUsersid,
    this.favoriteItemsid,
    this.itemsId,
    this.itemsName,
    this.itemsNameAr,
    this.itemsDesc,
    this.itemsDescAr,
    this.itemsImage,
    required this.itemsCount,
    required this.itemsActive,
    required this.itemsPrice,
    required this.itemsDiscount,
    required this.itemsDate,
    this.itemsCat,
    this.usersId,
  });

  factory MyFavoriteModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};

    return MyFavoriteModel(
      favoriteId: json['id']?.toString(),
      favoriteUsersid: json['favorite_usersid']?.toString(),
      favoriteItemsid: json['favorite_itemsid']?.toString(),

      // البيانات من داخل item
      itemsId: item['id']?.toString(),
      itemsName: item['items_name']?.toString() ?? 'Unknown',
      itemsNameAr: item['items_name_ar']?.toString() ?? 'غير معروف',
      itemsDesc: item['items_desc']?.toString() ?? 'لا يوجد وصف',
      itemsDescAr: item['items_desc_ar']?.toString() ?? 'لا يوجد وصف',
      itemsImage: item['items_image']?.toString(),
      itemsCount: int.tryParse(item['items_count']?.toString() ?? '') ?? 0,
      itemsActive: item['items_active']?.toString() == "1",
      itemsPrice: double.tryParse(item['items_price']?.toString() ?? '') ?? 0.0,
      itemsDiscount:
          double.tryParse(item['items_discount']?.toString() ?? '') ?? 0.0,
      itemsDate:
          item['items_date']?.toString() ?? DateTime.now().toIso8601String(),
      itemsCat: item['items_cat']?.toString(),
      usersId: item['user_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (favoriteId != null && favoriteId!.isNotEmpty) 'id': favoriteId,
      if (favoriteUsersid != null && favoriteUsersid!.isNotEmpty)
        'favorite_usersid': favoriteUsersid,
      if (favoriteItemsid != null && favoriteItemsid!.isNotEmpty)
        'favorite_itemsid': favoriteItemsid,
      if (itemsId != null && itemsId!.isNotEmpty) 'id': itemsId,
      'items_name': itemsName,
      'items_name_ar': itemsNameAr,
      'items_desc': itemsDesc,
      'items_desc_ar': itemsDescAr,
      if (itemsImage != null && itemsImage!.isNotEmpty)
        'items_image': itemsImage,
      'items_count': itemsCount,
      'items_active': itemsActive ? 1 : 0,
      'items_price': itemsPrice,
      'items_discount': itemsDiscount,
      'items_date': itemsDate,
      if (itemsCat != null && itemsCat!.isNotEmpty) 'items_cat': itemsCat,
      if (usersId != null && usersId!.isNotEmpty) 'user_id': usersId,
    };
  }

  static List<MyFavoriteModel> fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null) return [];
    return jsonList.map((json) => MyFavoriteModel.fromJson(json)).toList();
  }

  MyFavoriteModel copyWith({
    String? favoriteId,
    String? favoriteUsersid,
    String? favoriteItemsid,
    String? itemsId,
    String? itemsName,
    String? itemsNameAr,
    String? itemsDesc,
    String? itemsDescAr,
    String? itemsImage,
    int? itemsCount,
    bool? itemsActive,
    double? itemsPrice,
    double? itemsDiscount,
    String? itemsDate,
    String? itemsCat,
    String? usersId,
  }) {
    return MyFavoriteModel(
      favoriteId: favoriteId ?? this.favoriteId,
      favoriteUsersid: favoriteUsersid ?? this.favoriteUsersid,
      favoriteItemsid: favoriteItemsid ?? this.favoriteItemsid,
      itemsId: itemsId ?? this.itemsId,
      itemsName: itemsName ?? this.itemsName,
      itemsNameAr: itemsNameAr ?? this.itemsNameAr,
      itemsDesc: itemsDesc ?? this.itemsDesc,
      itemsDescAr: itemsDescAr ?? this.itemsDescAr,
      itemsImage: itemsImage ?? this.itemsImage,
      itemsCount: itemsCount ?? this.itemsCount,
      itemsActive: itemsActive ?? this.itemsActive,
      itemsPrice: itemsPrice ?? this.itemsPrice,
      itemsDiscount: itemsDiscount ?? this.itemsDiscount,
      itemsDate: itemsDate ?? this.itemsDate,
      itemsCat: itemsCat ?? this.itemsCat,
      usersId: usersId ?? this.usersId,
    );
  }
}
