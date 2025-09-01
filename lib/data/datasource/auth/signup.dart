import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';



class SignupData {
  Crud crud;
  SignupData(this.crud);
  postData(String name ,String email ,String phone ,String password  ) async {
    var response = await crud.postData(AppLink.signUp, {
      "name" : name, 
      "email" : email , 
      "phone" : phone  , 
      "password" : password  , 
      
      
    });
    return response.fold((l) => l, (r) => r);
  }
}