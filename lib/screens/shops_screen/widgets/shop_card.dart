import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/shop.dart';
import 'package:e_commerce/screens/shop%20categories/shopsCatagories.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var shop = context.watch<Shop>();
    return GestureDetector(
      onTap: () {
        Navigator.of(context)
            .pushNamed(ShopCatagories.namedRoute, arguments: shop);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            height: 100,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: Image.asset(
                    'assets/images/${shop.logoURL}',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          shop.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Tap to view categories and offers',
                          style: TextStyle(
                            color: kGreyTextColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: kGreyTextColor,
                  size: 18,
                ),
                SizedBox(width: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
