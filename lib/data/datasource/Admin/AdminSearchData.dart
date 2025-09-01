import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class AdminSearchData {
  final Crud crud;
  AdminSearchData(this.crud);

  postData(String search) async {
    var response = await crud.postData(AppLink.searchAdminitem, {"search": search});
    return response.fold((l) => l, (r) => r);
  }
}
