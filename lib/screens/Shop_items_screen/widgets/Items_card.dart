import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/sub_section.dart';
import 'package:e_commerce/screens/Shop_items_screen/widgets/item_card_single.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemsCard extends StatelessWidget {
  const ItemsCard({
    Key? key,
    required this.subSections,
  }) : super(key: key);

  final SubSection subSections;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth =
        (screenWidth - 48) / 2; // 16 padding on each side + 16 gap
    final itemHeight = itemWidth * 1.4; // Aspect ratio
    final rows = (subSections.items.length / 2).ceil();
    final gridHeight = rows * (itemHeight + 12); // 12 for spacing

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  subSections.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kDarkTextColor,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${subSections.items.length} items',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: kPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Items Grid
        SizedBox(
          height: gridHeight,
          child: GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: subSections.items.length,
            itemBuilder: (ctx, index) {
              return ChangeNotifierProvider.value(
                value: subSections.items[index],
                child: SingleItemsCard(),
              );
            },
          ),
        ),
      ],
    );
  }
}
