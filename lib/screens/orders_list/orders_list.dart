import 'package:e_commerce/providers/orders_provider.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersList extends StatefulWidget {
  static const namedRoute = '/all_orders';
  const OrdersList({Key? key}) : super(key: key);

  @override
  _OrdersListState createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {
  @override
  void initState() {
    context.read<OrdersProvider>().getOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var orders = context.watch<OrdersProvider>();
    return Scaffold(
        appBar: AppBar(
          title: Text('All Orders'),
        ),
        body: orders.ordersResponse.status == Status.LOADING
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: ListView.separated(
                    itemBuilder: (ctx, index) => Card(
                          child: ListTile(
                              leading: Icon(Icons.local_shipping),
                              title: Row(
                                children: [
                                  Column(
                                    children: [
                                      Text(orders
                                          .ordersResponse.data![index].id),
                                      SizedBox(
                                        height: getScreenHeight(10),
                                      ),
                                      Text(orders.ordersResponse.data![index]
                                          .deliveryLocation),
                                    ],
                                  ),
                                  Spacer(),
                                  Text(orders.ordersResponse.data![index].total
                                      .toString())
                                ],
                              )),
                        ),
                    separatorBuilder: (ctx, index) => SizedBox(
                          height: getScreenHeight(20),
                        ),
                    itemCount: orders.ordersResponse.data!.length),
              ));
  }
}
