
import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class AddressData {
  Crud crud;
  AddressData(this.crud);
  getData(String usersid) async {
    var response =
        await crud.postData(AppLink.addressView, {"user_id": usersid});
    return response.fold((l) => l, (r) => r);
  }

addData(String usersid, String name, String city, String street, String? lat,
    String? long) async {
  var response = await crud.postData(AppLink.addressAdd, {
    "user_id": usersid,
    "address_name": name,
    "address_city": city,
    "address_street": street,
    if (lat != null && lat.isNotEmpty) "address_lat": lat,
    if (long != null && long.isNotEmpty) "address_long": long,
  });
  return response.fold((l) => l, (r) => r);
}



  deleteData(String addressid) async {
    var response =
        await crud.postData(AppLink.addressDelete, {
          "address_id": addressid
          
          
          });
    return response.fold((l) => l, (r) => r);
  }
}