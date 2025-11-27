import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/subSectionProvider.dart';
import 'package:e_commerce/screens/Shop_items_screen/widgets/Items_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class TabsList extends StatefulWidget {
  const TabsList({Key? key}) : super(key: key);

  @override
  _TabsListState createState() => _TabsListState();
}

class _TabsListState extends State<TabsList>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  ItemPositionsListener _itemPositionsListener = ItemPositionsListener.create();
  ItemScrollController _itemScrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();
    var itemsSections =
        context.read<SubSectionsProvider>().sectionResponse.data!;
    _tabController = TabController(vsync: this, length: itemsSections.length);
    _itemPositionsListener.itemPositions.addListener(() {
      moniterChanges();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void moniterChanges() {
    if (_itemPositionsListener.itemPositions.value.isNotEmpty) {
      var min = _itemPositionsListener.itemPositions.value
          .where((element) => element.itemTrailingEdge > 0.8)
          .reduce((min, pos) =>
              pos.itemTrailingEdge < min.itemTrailingEdge ? pos : min)
          .index;

      if (min != _tabController.index) {
        _tabController.index = min;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var itemsSections =
        context.read<SubSectionsProvider>().sectionResponse.data!;
    return Column(children: [
      Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TabBar(
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: kGreyTextColor,
          controller: _tabController,
          indicator: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorPadding: EdgeInsets.all(4),
          labelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          onTap: (index) {
            _itemScrollController.scrollTo(
                index: index, duration: kAnimationDuration);
          },
          tabs: [
            ...itemsSections.map((e) => Tab(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(e.name),
                  ),
                ))
          ],
        ),
      ),
      Expanded(
        child: ScrollablePositionedList.builder(
            physics: BouncingScrollPhysics(),
            itemScrollController: _itemScrollController,
            itemPositionsListener: _itemPositionsListener,
            itemCount: itemsSections.length,
            itemBuilder: (ctx, index) {
              return ItemsCard(
                subSections: itemsSections[index],
              );
            }),
      ),
    ]);
  }
}
