import 'package:geolocator/geolocator.dart';

Future<Position> getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  // تحقق هل الخدمة مفعّلة
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('خدمة الموقع غير مفعّلة');
  }

  // تحقق من الصلاحية
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('صلاحية الموقع مرفوضة');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error('تم رفض صلاحية الموقع بشكل دائم.');
  }

  // ✅ الحصول على الإحداثيات
  return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);
}
