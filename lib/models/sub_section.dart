import 'package:e_commerce/models/items.dart';

class SubSection {
  String name;
  String shopId;
  String shopSubCatId;
  String id;
  List<Item> items = [];

  SubSection(
      {required this.shopId,
      required this.shopSubCatId,
      required this.id,
      required this.items,
      required this.name});

  factory SubSection.fromJson(Map<String, dynamic> jsonData, String id) {
    var itemscat = jsonData['items'] as List;
    List<Item> catagoriesItems = itemscat.map((e) => Item.fromJson(e)).toList();
    return SubSection(
        shopId: jsonData['shopId'],
        shopSubCatId: jsonData['shopSubCatId'],
        id: id,
        items: catagoriesItems,
        name: jsonData['name']);
  }
}
