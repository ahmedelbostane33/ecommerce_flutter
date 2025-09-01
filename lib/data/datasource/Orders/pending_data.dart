import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class OrdersPendingData {
  Crud crud;
  OrdersPendingData(this.crud);
  getData(String userid) async {
    var response = await crud.postData(AppLink.orderspending, {"user_id": userid});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String orderid) async {
    var response = await crud.postData(AppLink.ordersdelete, {"id": orderid});
    return response.fold((l) => l, (r) => r);
  }


  ritingData(String orderid, String rate, String comment) async {
    var response = await crud.postData(AppLink.ordersrating, {
      "orders_id": orderid,
      "rate": rate,
      "comment": comment,
    });
    return response.fold((l) => l, (r) => r);
  }
}
