import 'package:e_commerce/models/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants.dart';

class RemoveItem extends StatelessWidget {
  final String itemId;
  const RemoveItem({Key? key, required this.itemId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var cart = context.read<Cart>();
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          cart.reduceQuantity(itemId);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.remove_rounded,
            color: kDarkTextColor,
            size: 18,
          ),
        ),
      ),
    );
  }
}
