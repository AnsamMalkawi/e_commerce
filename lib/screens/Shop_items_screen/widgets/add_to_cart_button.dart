import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/models/items.dart';
import 'package:e_commerce/screens/cart_screen/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var item = context.read<Item>();
    var cart = context.read<Cart>();
    return GestureDetector(
      onTap: () {
        if (!item.isOutOfStock) {
          cart.addItemToCart(item: item);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: kPrimaryColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: EdgeInsets.all(16),
              content: Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: Colors.white),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Added to cart',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              action: SnackBarAction(
                textColor: Colors.white,
                label: 'View Cart',
                onPressed: () {
                  Navigator.of(context).pushNamed(CartScreen.namedRoute);
                },
              ),
            ),
          );
        }
      },
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          gradient: item.isOutOfStock
              ? null
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    kPrimaryColor,
                    Color(0xFF34D399),
                  ],
                ),
          color: item.isOutOfStock ? Colors.grey[300] : null,
          borderRadius: BorderRadius.circular(12),
          boxShadow: item.isOutOfStock
              ? null
              : [
                  BoxShadow(
                    color: kPrimaryColor.withOpacity(0.4),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
        ),
        child: Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }
}
