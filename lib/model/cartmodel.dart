class ItemModel {
  final int itemsId;
  final String itemsName;
  final String itemsNameAr;
  final String itemsImage;
  final String itemsDesc;
  final String itemsDescAr;
  final double itemsPrice;
  final int itemsCat;
  final bool itemsActive;
  final double itemsDiscount;
  final int itemsCount;
  final String itemsDate;
  final bool favorite;
  final String? category;

  ItemModel({
    required this.itemsId,
    required this.itemsName,
    required this.itemsNameAr,
    required this.itemsImage,
    required this.itemsDesc,
    required this.itemsDescAr,
    required this.itemsPrice,
    required this.itemsCat,
    required this.itemsActive,
    required this.itemsDiscount,
    required this.itemsCount,
    required this.itemsDate,
    required this.favorite,
    this.category,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) => ItemModel(
        itemsId: int.tryParse(json['id'].toString()) ?? 0,
        itemsName: json['items_name'] ?? '',
        itemsNameAr: json['items_name_ar'] ?? '',
        itemsImage: json['items_image'] ?? '',
        itemsDesc: json['items_desc'] ?? '',
        itemsDescAr: json['items_desc_ar'] ?? '',
        itemsPrice: double.tryParse(json['items_price'].toString()) ?? 0.0,
        itemsCat: int.tryParse(json['items_cat'].toString()) ?? 0,
        itemsActive: json['items_active'].toString() == '1',
        itemsDiscount: double.tryParse(json['items_discount'].toString()) ?? 0.0,
        itemsCount: int.tryParse(json['items_count'].toString()) ?? 0,
        itemsDate: json['items_date'] ?? '',
        favorite: json['favorite'].toString() == '1',
        category: json['items_cat']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': itemsId,
        'items_name': itemsName,
        'items_name_ar': itemsNameAr,
        'items_image': itemsImage,
        'items_desc': itemsDesc,
        'items_desc_ar': itemsDescAr,
        'items_price': itemsPrice,
        'items_cat': itemsCat,
        'items_active': itemsActive ? 1 : 0,
        'items_discount': itemsDiscount,
        'items_count': itemsCount,
        'items_date': itemsDate,
        'favorite': favorite ? 1 : 0,
        'items_category': category,
      };



  String get imageName {
    return itemsImage.split('/').last;
  }
 
   String get fullImageUrl {
    return "http://127.0.0.1:8000/uploads/items/$imageName";
  }



double get priceAfterDiscount =>
    itemsPrice - (itemsPrice * itemsDiscount / 100);

// String get fullImageUrl =>
//     "assets/svg/img/${itemsImage.isNotEmpty ? itemsImage : 'placeholder.png'}";
// }
}

class CartModel {
  final String? cartId;
  final String? userId;
  final String? itemId;
  final int quantity;
  final ItemModel? item;

  CartModel({
    this.cartId,
    this.userId,
    this.itemId,
    required this.quantity,
    this.item,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        cartId: json['id']?.toString(),
        userId: json['cart_usersid']?.toString(),
        itemId: json['cart_itemsid']?.toString(),
        quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
        item: json['item'] != null ? ItemModel.fromJson(json['item']) : null,
      );

  Map<String, dynamic> toJson() => {
        'id': cartId,
        'cart_usersid': userId,
        'cart_itemsid': itemId,
        'quantity': quantity,
        if (item != null) 'item': item!.toJson(),
      };

  // 🧠 Getters for easier access
  String get itemsName => item?.itemsName ?? '';
  String get itemsImage => item?.fullImageUrl ?? '';
  double get itemsPrice => item?.itemsPrice ?? 0.0;
  double get itemDiscount => item?.itemsDiscount ?? 0.0;
  double get priceAfterDiscount => item?.priceAfterDiscount ?? itemsPrice;
  int get itemsCount => quantity;
  double get total => quantity * itemsPrice;
  
  
}
