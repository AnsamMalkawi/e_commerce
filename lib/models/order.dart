import 'package:e_commerce/models/cart_item.dart';

class Order {
  String id;
  List<CartItem> items = [];
  num total;
  String time;
  String deliveryLocation;

  Order(
      {required this.id,
      required this.items,
      required this.time,
      required this.total,
      required this.deliveryLocation});

  factory Order.fromJson(Map<String, dynamic> jsonData, String id) {
    var itemsdata = jsonData['items'] as List;
    List<CartItem> cartItems =
        itemsdata.map((e) => CartItem.fromJson(e)).toList();

    return Order(
        id: id,
        items: cartItems,
        time: jsonData['time'],
        total: jsonData['total'],
        deliveryLocation: jsonData['deliveryLocation']);
  }
}
