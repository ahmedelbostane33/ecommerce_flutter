
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class OrdersDetailsData {
  Crud crud;
  OrdersDetailsData(this.crud);
  getData(String id) async {
    var response = await crud.postData(AppLink.ordersdetails, {"orders_id": id});
    return response.fold((l) => l, (r) => r);
  }
}