import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class Deliverydata {
  Crud crud;
  Deliverydata(this.crud);
  getData() async {
    var response = await crud.postData(AppLink.availableOrders, {});
    return response.fold((l) => l, (r) => r);
  }

}

class AcceptOrder {
  Crud crud;
  AcceptOrder(this.crud);




  getData(String id,{String? userId,String? deliveryId}) async {
    var response = await crud.
        postData(AppLink.acceptOrder,
         {"orders_id": id,
          // "user_id": userId,
          'delivery_id':deliveryId});

         
      print("🚀 Sending order_id: $id"); 
      // print("🚀 Sending order_id: $userId"); 
      print("🚀 Sending order_id: $deliveryId"); 
        return response.fold((l) => l, (r) => r);
  }
}


class DeliverAprove {
  Crud crud;
  DeliverAprove(this.crud);

  getData(String deliveryId) async {
    var response = await crud.postData(
      AppLink.allAproved, 
      {
        "delivery_id": deliveryId,
      }
    );
    return response.fold((l) => l, (r) => r);
  }
}

class DeliveryComplete {
  Crud crud;
  DeliveryComplete(this.crud);

  Future<dynamic> getData(String orderId, String deliveryId) async {
    var response = await crud.postData(
      AppLink.deliveryComplete, // ✅ غيرنا الرابط للـ deliveryComplete
      {
        "orders_id": orderId,   // ✅ لازم تبعت ID الطلب
        "delivery_id": deliveryId, // ✅ و ID المندوب
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}




class CollectCash {
  Crud crud;
  CollectCash(this.crud);

  Future<dynamic> getData(String orderId, String deliveryId) async {
    var response = await crud.postData(
      AppLink.CollectCash, // ✅ غيرنا الرابط للـ deliveryComplete
      {
        "orders_id": orderId,   // ✅ لازم تبعت ID الطلب
        "delivery_id": deliveryId, // ✅ و ID المندوب
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}




class GetCash {
  Crud crud;
  GetCash(this.crud);

  getData(String deliveryId) async {
    var response = await crud.postData(AppLink.getCash, {
      "delivery_id": deliveryId
    });
    return response.fold((l) => l, (r) => r);
  }
}




  class GetOrderDetails {
    Crud crud;
    GetOrderDetails(this.crud);
    getData(String id) async {
      var response = await crud.
          postData(AppLink.getOrderDetails, {"orders_id": id});
      return response.fold((l) => l, (r) => r);
    }
  }







