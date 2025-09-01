class CouponModel {
  final int couponId;
  final String couponName;
  final int couponCount;
  final int couponDiscount;
  final DateTime couponExpireDate;

  CouponModel({
    required this.couponId,
    required this.couponName,
    required this.couponCount,
    required this.couponDiscount,
    required this.couponExpireDate,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      couponId: json['coupon_id'],
      couponName: json['coupon_name'],
      couponCount: json['coupon_count'],
      couponDiscount: json['coupon_discount'],
      couponExpireDate: DateTime.parse(json['coupon_expriedate']),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'coupon_id': couponId,
      'coupon_name': couponName,
      'coupon_count': couponCount,
      'coupon_discount': couponDiscount,
      'coupon_expriedate': couponExpireDate.toIso8601String(),
    };
  }
}
