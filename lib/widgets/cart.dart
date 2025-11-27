import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartBadge extends StatelessWidget {
  final Color cartColor;
  const CartBadge({Key? key, required this.cartColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(
          Icons.shopping_bag_outlined,
          color: cartColor,
          size: 28,
        ),
        Positioned(
          top: -4,
          right: -4,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Color(0xFFc77a5d),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Consumer<Cart>(
                builder: (_, cart, __) => Text(
                  cart.cartItem.length.toString(),
                  style: TextStyle(
                    color: kScaffoldColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
