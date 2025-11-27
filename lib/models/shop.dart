import 'package:flutter/foundation.dart';

import 'Itemscatgories.dart';

class Shop with ChangeNotifier {
  String catagoryId;
  String id;
  String name;
  double distance;
  String logoURL;
  String details;
  List<ItemsCatagories> itemsCatagories;

  Shop({
    required this.itemsCatagories,
    required this.catagoryId,
    required this.id,
    required this.name,
    required this.details,
    required this.distance,
    required this.logoURL,
  });

  factory Shop.fromJson(Map<String, dynamic> jsonData, String id) {
    var itemcat = jsonData['itemsCatagories'] as List;
    List<ItemsCatagories> catagories =
        itemcat.map((e) => ItemsCatagories.fromJson(e)).toList();
    return Shop(
      itemsCatagories: catagories,
      catagoryId: jsonData['catagoryId'],
      id: id,
      name: jsonData['name'],
      details: jsonData['details'],
      distance: jsonData['distance'],
      logoURL: jsonData['logoURL'],
    );
  }
}
