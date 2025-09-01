

import 'package:ecommercee/core/class/crud.dart';
import 'package:ecommercee/linkapi.dart';

class MyFavoriteData {
  Crud crud;
  MyFavoriteData(this.crud);
  getData(String userId) async {
    var response = await crud.postData(AppLink.favoriteView, {"user_id" : userId});
    return response.fold((l) => l, (r) => r);
  }




  deleteData(String id) async {
    var response = await crud.postData(AppLink.deletefromfavroite, {"id": id});
    return response.fold((l) => l, (r) => r);
  }



}