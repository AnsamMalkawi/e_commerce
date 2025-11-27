import 'package:e_commerce/models/shop.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/shopsServices.dart';
import 'package:flutter/foundation.dart';

class ShopProvider with ChangeNotifier {
  ShopsServices shopsServices = ShopsServices();

  Gresponse<List<Shop>> shopResponse = Gresponse.fresh();
  void getShops(String catagoryId) async {
    try {
      print('loading');
      shopResponse = Gresponse.loading('loading');
      var shopsData = await shopsServices.getShops(catagoryId); //
      shopResponse = Gresponse.completed(shopsData);
      print(shopsData);
    } catch (e) {
      print('some thing went wrong');
      shopResponse = Gresponse.error('Something Went Wrong');
    } finally {
      notifyListeners();
    }
  }

  void addShops() async {
    try {
      shopResponse = Gresponse.loading('loading');
      var shopsData = await shopsServices.addShop();
      shopResponse = Gresponse.completed(shopsData);
      print(shopResponse);
    } catch (e) {
      shopResponse = Gresponse.error('Something Went Wrong');
      print('wrong');
    } finally {
      notifyListeners();
    }
  }
}
