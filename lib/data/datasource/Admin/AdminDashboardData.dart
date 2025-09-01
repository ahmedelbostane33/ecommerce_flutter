  import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class AdminDashboardData {
  final Crud crud;
  AdminDashboardData(this.crud);

  /// جلب بيانات لوحة التحكم الإدارية
  Future<dynamic> getDashboardData() async {
    final response = await crud.postData(AppLink.adminDashboard, {});
    return response.fold((l) => l, (r) => r);
  }
}







