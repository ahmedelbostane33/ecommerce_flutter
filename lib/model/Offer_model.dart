class OfferModel {
  final int id;
  final String offerTitle;
  final String offerTitleAr;
  final String offerDesc;
  final String offerDescAr;
  final String offerImage;
  final int offerDiscount;
  final String startDate;
  final String endDate;
  final int active;

  OfferModel({
    required this.id,
    required this.offerTitle,
    required this.offerTitleAr,
    required this.offerDesc,
    required this.offerDescAr,
    required this.offerImage,
    required this.offerDiscount,
    required this.startDate,
    required this.endDate,
    required this.active,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'],
      offerTitle: json['offer_title'] ?? '',
      offerTitleAr: json['offer_title_ar'] ?? '',
      offerDesc: json['offer_desc'] ?? '',
      offerDescAr: json['offer_desc_ar'] ?? '',
      offerImage: json['offer_image'] ?? '',
      offerDiscount: int.tryParse(json['offer_discount'].toString()) ?? 0,
      startDate: json['start_date'] ?? '',
      endDate: json['end_date'] ?? '',
      active: json['active'] ?? 0,
    );
  } // <--- هنا القوس اللي ناقص

  String get imageUrl {
    if (offerImage.startsWith('http')) {
      return offerImage; // الصورة كاملة URL
    } else if (offerImage.startsWith('uploads/')) {
      return "http://127.0.0.1:8000/$offerImage"; // Path نسبي
    } else {
      return "http://127.0.0.1:8000/uploads/offers/$offerImage"; // مجرد اسم ملف
    }
  }

  // getters تانية عادي
  String get title => offerTitle;
  String get titleAr => offerTitleAr;
  String get desc => offerDesc;
  String get descAr => offerDescAr;
  int get discount => offerDiscount;






  
}
