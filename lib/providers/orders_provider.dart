import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/orders_services.dart';
import 'package:flutter/foundation.dart';

class OrdersProvider with ChangeNotifier {
  OrdersServices ordersServices = OrdersServices();
  String orderLocation = '';
  List<CartItem> items = [];
  final String userId;
  OrdersProvider(this.userId);

  Gresponse<List<Order>> ordersResponse = Gresponse.fresh();
  void getOrders() async {
    try {
      print('loading');
      ordersResponse = Gresponse.loading('loading');
      print('start getting t he orders');
      var ordersData = await ordersServices.getOrders(userId);
      print('finished getting the orders');
      ordersResponse = Gresponse.completed(ordersData);
      print('now prenting the  responce data');
      print(ordersData);
    } catch (e) {
      print('some thing went wrong');
      ordersResponse = Gresponse.error('Something Went Wrong');
    } finally {
      notifyListeners();
    }
  }

  Future<void> addOrder(
      {required num total, required String deliveryTime}) async {
    try {
      ordersResponse = Gresponse.loading('loading');
      var response = await ordersServices.addOrders(
          userId, items, total, orderLocation, deliveryTime);
      ordersResponse = Gresponse.completed(response);
      print('finished');
    } catch (ex) {
      ordersResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }
}
