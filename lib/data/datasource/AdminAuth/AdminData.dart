import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';
class AdminSignupData {
  Crud crud;
  AdminSignupData(this.crud);
  postData(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    var response = await crud.postData(AppLink.adminregister, {
      "admin_name": name,
      "admin_email": email,
      "admin_phone": phone,
      "admin_password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}

class AdminAuthLoginData {
  Crud crud;
  AdminAuthLoginData(this.crud);
  postdata(String email ,String password) async {
    var response = await crud.postData(AppLink.adminLogin, {
      "admin_email" : email , 
      "admin_password" : password   
    });
    return response.fold((l) => l, (r) => r);
  }
}










class VerifyCodeSignUpDataAdmin {
  Crud crud;
  VerifyCodeSignUpDataAdmin(this.crud);
  postdata(String email, String verifycode) async {
    var response = await crud.postData(AppLink.adminverifycode,
        {"admin_email": email, "admin_verifycode": verifycode});
    return response.fold((l) => l, (r) => r);
  }

  resendData(String email) async {
    var response =
        await crud.postData(AppLink.resend, {"admin_email": email});
    return response.fold((l) => l, (r) => r);
  }
}












