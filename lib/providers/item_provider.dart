import 'package:e_commerce/data/dummy_data.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/itemServices.dart';
import 'package:flutter/material.dart';

class ItemsProvider with ChangeNotifier {
  ItemsServices itemsServices = ItemsServices();
  Gresponse itemsResponse = Gresponse.fresh();
  Future<void> getItems(String subCatid) async {
    try {
      itemsResponse = Gresponse.loading('isLoading');
      var itemData = await itemsServices.getItems(subCatid);
      itemsResponse = Gresponse.completed(itemData);
    } catch (e) {
      // Use dummy data as fallback when offline or API fails
      itemsResponse = Gresponse.completed(DummyData.getDummyItems());
    } finally {
      notifyListeners();
    }
  }

  void addItems() async {
    try {
      itemsResponse = Gresponse.loading('isLoading');
      var itemData = await itemsServices.addItems();
      itemsResponse = Gresponse.completed(itemData);
    } catch (e) {
      itemsResponse = Gresponse.error('something went wrong');
    } finally {
      notifyListeners();
    }
  }

  // Item findById(String id) {
  //   var itemData = items.firstWhere((item) => item.id == id);
  //   return itemData;
  // }
}
