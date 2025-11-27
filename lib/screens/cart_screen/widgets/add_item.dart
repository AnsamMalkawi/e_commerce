import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/models/items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';

class AddItem extends StatelessWidget {
  final Item item;
  const AddItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var cart = context.read<Cart>();
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          cart.addItemToCart(item: item);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),
      ),
    );
  }
}
