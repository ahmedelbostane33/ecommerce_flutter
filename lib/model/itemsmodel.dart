class ItemsModel {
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
  final String? categoriesId;
  final String? categoriesName;
  final String? categoriesNamaAr;
  final String? categoriesImage;
  final String? categoriesDatetime;
  final int cartsCount;
  

  ItemsModel({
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
    this.categoriesId,
    this.categoriesName,
    this.categoriesNamaAr,
    this.categoriesImage,
    this.categoriesDatetime,
    this.cartsCount = 0,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) {
    return ItemsModel(
      itemsId: int.tryParse(json['id'].toString()) ?? 0,
      itemsName: json['items_name']?.toString() ?? '',
      itemsNameAr: json['items_name_ar']?.toString() ?? '',
      itemsImage: json['items_image']?.toString() ?? '',
      itemsDesc: json['items_desc']?.toString() ?? '',
      itemsDescAr: json['items_desc_ar']?.toString() ?? '',
      itemsPrice: double.tryParse(json['items_price'].toString()) ?? 0.0,
      itemsCat: int.tryParse(json['items_cat'].toString()) ?? 0,
      itemsActive: json['items_active'].toString() == '1',
      itemsDiscount: double.tryParse(json['items_discount'].toString()) ?? 0.0,
      itemsCount: int.tryParse(json['items_count'].toString()) ?? 0,
      itemsDate: json['items_date']?.toString() ?? '',
      favorite: json['favorite'].toString() == '1',
      categoriesId: json['parent_id']?.toString(),
      categoriesName: json['categories_name']?.toString() ?? 'غير معروف',
      categoriesNamaAr: json['categories_name_ar']?.toString() ?? 'غير معروف',
      categoriesImage: json['categories_image']?.toString(),
      categoriesDatetime: json['categories_datetime']?.toString() ?? '',
      cartsCount: int.tryParse(json['carts_count'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
      'parent_id': categoriesId,
      'categories_name': categoriesName,
      'categories_name_ar': categoriesNamaAr,
      'categories_image': categoriesImage,
      'categories_datetime': categoriesDatetime,
      'carts_count': cartsCount,
    };
  
  
  
  
  
  
  
  
  
  }
   String get imageName {
    return itemsImage.split('/').last;
  }
 
   String get imageUrl {
    return "http://127.0.0.1:8000/uploads/items/$imageName";
  }
  double get priceAfterDiscount =>
      itemsPrice - (itemsPrice * itemsDiscount / 100);
  double get itemOriginalPrice =>
      itemsPrice + (itemsPrice * itemsDiscount / 100);
  get name => itemsName.isNotEmpty ? itemsName : itemsNameAr;
  get price => itemsPrice.toStringAsFixed(2);

  // get imageUrl =>
  //     itemsImage.isNotEmpty ? "assets/svg/img/$itemsImage" : "default.png";

  static List<ItemsModel> fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null) return [];
    return jsonList.map((json) => ItemsModel.fromJson(json)).toList();





    
  }
}
