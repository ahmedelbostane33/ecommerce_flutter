class CategoriesModel {
  final String? catid;
  final String? categoriesId;
  final String? categoriesName;
  final String? categoriesNameAr;
  final String? categoriesImage;
  final String? categoriesDatetime;

  const CategoriesModel({
    this.catid,
    this.categoriesId,
    required this.categoriesName,
    required this.categoriesNameAr,
    this.categoriesImage,
    required this.categoriesDatetime,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      catid: json['id']?.toString(),
      categoriesId: json['parent_id']?.toString(),
      categoriesName: json['categories_name']?.toString() ?? 'غير معروف',
      categoriesNameAr: json['categories_name_ar']?.toString() ?? 'غير معروف',
      categoriesImage: json['categories_image']?.toString(),
      categoriesDatetime: json['categories_datetime']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (catid?.isNotEmpty ?? false) 'id': catid,
      if (categoriesId?.isNotEmpty ?? false) 'parent_id': categoriesId,
      'categories_name': categoriesName,
      'categories_name_ar': categoriesNameAr,
      if (categoriesImage?.isNotEmpty ?? false)
        'categories_image': categoriesImage,
      'categories_datetime': categoriesDatetime,
    };
  }

  static List<CategoriesModel> fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null) return [];
    return jsonList.map((json) => CategoriesModel.fromJson(json)).toList();
  }
}
