
import 'package:ecommercee/linkapi.dart';
import 'package:ecommercee/core/class/crud.dart';
class VerifyCodeForgetPasswordData {
  Crud crud;
  VerifyCodeForgetPasswordData(this.crud);
  postdata(String email ,String verifycode) async {
    var response = await crud.postData(AppLink.verifycodeforgetpassword, {
      
      "email" : email.trim() , 
      "verifycode" : verifycode.trim() ,
  
      // "token" : "additionalArgument",  
    });
    return response.fold((l) => l, (r) => r);
  }
}