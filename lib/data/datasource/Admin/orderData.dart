import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class OrderData {
  Crud crud;
  OrderData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.adminAllOrders, {});
    return response.fold((l) => l, (r) => r);
  }

}
  class AcceptOrder {
  Crud crud;
  AcceptOrder(this.crud);




  AccpaptedOrder(String id,{String? userId,String? AdminId}) async {
    var response = await crud.
        postData(AppLink.adminAcceptOrder,
         {"orders_id": id,
          // "user_id": userId,
          'admin_id':AdminId});

         
      print("🚀 Sending order_id: $id"); 
      // print("🚀 Sending order_id: $userId"); 
      print("🚀 Sending order_id: $AdminId"); 
        return response.fold((l) => l, (r) => r);
  }
}