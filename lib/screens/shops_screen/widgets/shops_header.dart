import 'package:e_commerce/screens/cart_screen/cart_screen.dart';
import 'package:e_commerce/widgets/addressBar.dart';
import 'package:e_commerce/widgets/cart.dart';
import 'package:flutter/material.dart';

class ShopsHeader extends SliverPersistentHeaderDelegate {
  final String sectionName;

  ShopsHeader({required this.sectionName});
  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: topPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.arrow_back),
                padding: EdgeInsets.all(8),
                constraints: BoxConstraints(),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  sectionName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(CartScreen.namedRoute);
                },
                icon: CartBadge(
                  cartColor: Colors.black,
                ),
                padding: EdgeInsets.all(8),
                constraints: BoxConstraints(),
              ),
              SizedBox(width: 12),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: AddressBar(
              isOnWhiteBackground: true,
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 180;

  @override
  double get minExtent => 120;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
