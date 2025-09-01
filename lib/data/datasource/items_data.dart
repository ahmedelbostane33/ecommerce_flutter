import 'package:dartz/dartz.dart';
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/linkapi.dart';

class ItemsData {
  final Crud crud;
  ItemsData(this.crud);

  /// جلب أصناف قسم واحد
  Future<Either<StatusRequest, Map>> getData(
    String categoryId,
    String userId,
  ) async {
    return await crud.postData(AppLink.items(categoryId), {
      "id": categoryId,
      "user_id": userId,
    });
  }

  /// البحث بالاسم (متروك لتفعيله لاحقًا)
  Future<Either<StatusRequest, Map>> searchByName(
    String keyword,
    String userId,
  ) async {
    return await crud.postData(AppLink.searchitems, {
      "search": keyword,
      "user_id": userId,
    });
  }
}
