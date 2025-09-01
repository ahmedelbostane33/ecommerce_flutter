import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class VerifyCodeSignUpDataDelivery {
  Crud crud;
  VerifyCodeSignUpDataDelivery(this.crud);
  postdata(String email, String verifycode) async {
    var response = await crud.postData(AppLink.deliveryverifycode,
        {"delivery_email": email, "delivery_verifycode": verifycode});
    return response.fold((l) => l, (r) => r);
  }

  resendData(String email) async {
    var response =
        await crud.postData(AppLink.resend, {"delivery_email": email});
    return response.fold((l) => l, (r) => r);
  }
}
