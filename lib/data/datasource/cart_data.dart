import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class CartData {
  final Crud crud;
  CartData(this.crud);

  Future<dynamic> addCart(String userId, String itemId) async {
    final response = await crud.postData(AppLink.cartadd, {
      "user_id": userId,
      "id": itemId,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> deleteCart(String userId, String itemId) async {
    final response = await crud.postData(AppLink.cartdelete, {
      "user_id": userId,
      "id": itemId,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> getCountCart(String userId, String itemId) async {
    final response = await crud.postData(AppLink.cartgetcountitems, {
      "user_id": userId,
      "id": itemId,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> viewCart(String userId) async {
    final response = await crud.postData(AppLink.cartview, {
      "user_id": userId,
    });
    return response.fold((l) => l, (r) => r);
  }












   checkCoupon(String couponname) async {
    var response =
        await crud.postData(AppLink.checkcoupon, {"couponname": couponname});
    return response.fold((l) => l, (r) => r);
  }

}
