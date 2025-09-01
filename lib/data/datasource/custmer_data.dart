import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class CustomerDataSource {
  Crud crud;
  CustomerDataSource(this.crud);

  getCustomers() async {
    final response = await crud.postData(AppLink.adminAllCustomers, {});
    return response.fold((l) => l, (r) => r);
  }
}