import 'package:flutter/cupertino.dart';

class Item with ChangeNotifier {
  String id;
  String shopId;
  String subCategoryId;
  String name;
  String image;
  String itemDetails;
  num price;
  num priceToAdd;
  bool isOutOfStock;

  Item(
      {required this.id,
      this.isOutOfStock = false,
      required this.subCategoryId,
      required this.image,
      required this.itemDetails,
      required this.name,
      required this.price,
      required this.priceToAdd,
      required this.shopId});

  factory Item.fromJson(Map<String, dynamic> jsonData) {
    return Item(
      isOutOfStock: jsonData['isOutOfStock'],
      subCategoryId: jsonData['subCategoryId'],
      image: jsonData['image'],
      id: jsonData['id'],
      itemDetails: jsonData['itemDetails'],
      name: jsonData['name'],
      price: jsonData['price'],
      priceToAdd: jsonData['priceToAdd'],
      shopId: jsonData['shopId'],
    );
  }
}
