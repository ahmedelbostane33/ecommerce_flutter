
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class NotificationData {
  Crud crud;
  NotificationData(this.crud);
  getData(String id) async {
    var response = await crud.postData(AppLink.notifications, {"user_id": id});
    return response.fold((l) => l, (r) => r);
  }
}