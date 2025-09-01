import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class FavoriteData {
  final Crud crud;
  FavoriteData(this.crud);

  Future<dynamic> addFavorite(String userId, String itemId) async {
    final response = await crud.postData(AppLink.favoriteAdd, {
      "user_id": userId,
      "id": itemId,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> removeFavorite(String userId, String itemId) async {
    final response = await crud.postData(AppLink.favoriteRemove, {
      "user_id": userId,
      "id": itemId,
    });
    return response.fold((l) => l, (r) => r);
  }

  // اختياري - جلب قائمة المفضلة
  Future<dynamic> getFavorites(String userId) async {
    final response = await crud.postData(AppLink.favoriteView, {
      "user_id": userId,
    });
    return response.fold((l) => l, (r) => r);
  }
}
