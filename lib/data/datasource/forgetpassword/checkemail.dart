import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';
class CheckEmailData{


Crud crud;
CheckEmailData(this.crud);

  postdata(String email) async {
    var response = await crud.postData(AppLink.forgotpassword, {
      "email" : email,
    });
    return response.fold((l) => l, (r) => r);




  }



}