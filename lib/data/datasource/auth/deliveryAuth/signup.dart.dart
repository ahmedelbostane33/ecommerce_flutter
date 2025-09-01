import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class DeliverySignupData {
  Crud crud;
  DeliverySignupData(this.crud);
  postData(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    var response = await crud.postData(AppLink.deliveryregister, {
      "delivery_name": name,
      "delivery_email": email,
      "delivery_phone": phone,
      "delivery_password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
