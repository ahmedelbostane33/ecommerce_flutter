import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class DeliveryAuthLoginData {
  Crud crud;
  DeliveryAuthLoginData(this.crud);
  postdata(String email ,String password) async {
    var response = await crud.postData(AppLink.deliveryLogin, {
      "delivery_email" : email , 
      "delivery_password" : password   
    });
    return response.fold((l) => l, (r) => r);
  }
}