import 'package:flutter/material.dart';

import 'items.dart';

class CartItem with ChangeNotifier {
  String orderId;
  num quantity;
  Item item;

  CartItem({required this.quantity, required this.orderId, required this.item});

  factory CartItem.fromJson(Map<String, dynamic> jsonData) {
    return CartItem(
        quantity: jsonData['quantity'],
        orderId: jsonData['orderId'],
        item: Item.fromJson(jsonData['item']));
  }
}

class Cart with ChangeNotifier {
  Map<String, CartItem> cartItem = {};

  void addItemToCart({required Item item}) {
    if (cartItem.containsKey(item.id)) {
      cartItem.update(
          item.id,
          (existingItem) => CartItem(
              quantity: existingItem.quantity + 1,
              orderId: existingItem.orderId,
              item: existingItem.item));
      print(cartItem.keys);
      print(cartItem.values);
    } else {
      cartItem.putIfAbsent(
          item.id,
          () => CartItem(
              quantity: 1, orderId: DateTime.now().toString(), item: item));
      print('item was  added to cart succesfully');
    }
    notifyListeners();
  }

  void reduceQuantity(String itemId) {
    if (cartItem[itemId]!.quantity > 1) {
      cartItem.update(
          itemId,
          (existingItem) => CartItem(
              quantity: existingItem.quantity - 1,
              orderId: existingItem.orderId,
              item: existingItem.item));
    } else {
      cartItem.remove(itemId);
    }
    notifyListeners();
  }

  void removeItem(String id) {
    cartItem.remove(id);
    notifyListeners();
  }

  num get totalAmount {
    num total = 0;
    cartItem.forEach(
        (key, CartItem) => total += CartItem.item.price * CartItem.quantity);
    //notifyListeners();
    return total;
  }

  void emptyCart() {
    cartItem = {};
    notifyListeners();
  }
}
