import 'package:get/get.dart';

String? validInput(String val, int min, int max, String type) {
  // التحقق من أن الحقل غير فارغ
  if (val.isEmpty) {
    return "can't be Empty".tr; // يجب إضافة النصوص إلى ملفات الترجمة
  }

  // التحقق من الطول
  if (val.length < min) {
    return "can't be less than $min".tr; 
  }

  if (val.length > max) {
    return "can't be larger than $max".tr;
  }

  // التحقق حسب النوع
  if (type == "username") {
    if (!GetUtils.isUsername(val)) {
      return "not valid username".tr; // نصوص مترجمة
    }
  } else if (type == "email") {
    if (!GetUtils.isEmail(val)) {
      return "not valid email".tr;
    }
  } else if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      return "not valid phone".tr;
    }
  }

  return null; // الإرجاع إذا كانت البيانات صحيحة
}
