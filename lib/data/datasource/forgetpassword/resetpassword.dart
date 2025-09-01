import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class ResetPasswordData{


Crud crud;
ResetPasswordData(this.crud);

  postdata(String email ,String password ,String code) async {
    var response = await crud.postData(AppLink.resetPassword,{

      email:email,
      password:password,
      
    });
    return response.fold((l) => l, (r) => r);



  }






}