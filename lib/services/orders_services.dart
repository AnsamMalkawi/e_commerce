import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class OrdersServices {
  GroseryApi groseryApi = GroseryApi();
  Future<List<Order>> getOrders(String userId) async {
    List<Order> orders = [];
    var jsonString = await groseryApi.get('orders/$userId.json');

    print('1111111111111111111111111111');
    print(jsonString);

    for (var i in jsonString.keys) {
      orders.add(Order.fromJson(jsonString[i], i));
    }
    print('getting the orders');
    print(orders);
    return orders;
  }

  Future<dynamic> addOrders(String userId, List<CartItem> cartItems, num total,
      String location, String time) async {
    print(cartItems);
    print(total);
    print(location);
    print(time);
    var newOrder = ({
      "items": cartItems
          .map((cp) => {
                'orderId': cp.orderId,
                'item': ({
                  'id': cp.item.id,
                  'isOutOfStock': false,
                  'shopId': cp.item.shopId,
                  'subCategoryId': cp.item.subCategoryId,
                  'image': cp.item.image,
                  'itemDetails': cp.item.itemDetails,
                  'name': cp.item.name,
                  'price': cp.item.price,
                  'priceToAdd': cp.item.priceToAdd,
                }),
                'quantity': cp.quantity,
              })
          .toList(),
      "time": time,
      "total": total,
      "deliveryLocation": location
    });

    await groseryApi.post(url: 'orders/$userId.json', body: newOrder);
    print('adding Order');
  }
}
