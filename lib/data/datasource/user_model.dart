class TestModel {
  String? usersId;
  String? usersName;
  String? usersEmail;
  String? usersPhone;
  String? usersVerfiycode;
  String? usersApprove;

  TestModel({
    required this.usersId,
    required this.usersName,
    required this.usersEmail,
    this.usersPhone,
    this.usersVerfiycode,
    this.usersApprove,
  });

  TestModel.fromJson(Map<String, dynamic> json) {
    usersId = json.containsKey('user_id') ? json['user_id'] : null;
    usersName = json.containsKey('name') ? json['name'] : null;
    usersEmail = json.containsKey('email') ? json['email'] : null;
    usersPhone = json.containsKey('phone') ? json['phone'] : null;
    usersVerfiycode = json.containsKey('verifycode') ? json['verifycode'] : null;
    usersApprove = json.containsKey('users_approve') ? json['users_approve'] : null;
  }

  Map<String, dynamic> toJson() {
    final data = {
      'user_id': usersId,
      'name': usersName,
      'email': usersEmail,
      'phone': usersPhone,
      'verifycode': usersVerfiycode,
      'users_approve': usersApprove,
    };
    
    data.removeWhere((key, value) => value == null); // تنظيف البيانات من المفاتيح الفارغة
    return data;
  }

  TestModel copyWith({
    String? usersId,
    String? usersName,
    String? usersEmail,
    String? usersPhone,
    String? usersVerfiycode,
    String? usersApprove,
  }) {
    return TestModel(
      usersId: usersId ?? this.usersId,
      usersName: usersName ?? this.usersName,
      usersEmail: usersEmail ?? this.usersEmail,
      usersPhone: usersPhone ?? this.usersPhone,
      usersVerfiycode: usersVerfiycode ?? this.usersVerfiycode,
      usersApprove: usersApprove ?? this.usersApprove,
    );
  }
}
