import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/subSectionProvider.dart';
import 'package:e_commerce/widgets/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/itemsBody.dart';

class ShopItems extends StatefulWidget {
  static const namedRoute = '/ShopItems';
  const ShopItems({Key? key}) : super(key: key);

  @override
  _ShopItemsState createState() => _ShopItemsState();
}

class _ShopItemsState extends State<ShopItems> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => SubSectionsProvider(),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.arrow_back, color: kDarkTextColor, size: 20),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Products',
            style: TextStyle(
              color: kDarkTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/cart_screen');
                },
                icon: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CartBadge(cartColor: kPrimaryColor),
                ),
              ),
            ),
          ],
        ),
        body: ItemsList(),
      ),
    );
  }
}
