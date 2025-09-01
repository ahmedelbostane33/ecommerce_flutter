import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class DeliveyDataSource {
  Crud crud;
  DeliveyDataSource(this.crud);

  getDelivery() async {
    final response = await crud.postData(AppLink.adminAlldelivery, {});
    return response.fold((l) => l, (r) => r);
  }
}