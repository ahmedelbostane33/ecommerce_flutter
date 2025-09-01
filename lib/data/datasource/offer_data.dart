import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';


class OfferData {
  Crud crud;
  OfferData(this.crud);
  getData() async {
    var response = await crud.postData(AppLink.offerPage, {});
    return response.fold((l) => l, (r) => r);
  }
}
