import 'package:flutter/material.dart';

class ItemsCatagories with ChangeNotifier {
  String catagoryId;
  String catagoryName;
  String imgUrl;

  ItemsCatagories(
      {required this.catagoryId,
      required this.catagoryName,
      required this.imgUrl});

  factory ItemsCatagories.fromJson(Map<String, dynamic> jsonData) {
    return ItemsCatagories(
        catagoryId: jsonData['catagoryId'],
        catagoryName: jsonData['catagoryName'],
        imgUrl: jsonData['imgUrl']);
  }
}
