import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/subSectionProvider.dart';
import 'package:e_commerce/screens/Shop_items_screen/widgets/Items_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class TabsList1 extends StatefulWidget {
  const TabsList1({Key? key}) : super(key: key);

  @override
  _TabsList1State createState() => _TabsList1State();
}

class _TabsList1State extends State<TabsList1>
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
          .where((element) => element.itemTrailingEdge > 0.95)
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
    return Scaffold(
      body: DefaultTabController(
        length: itemsSections.length,
        child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 200.0,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    title: Text("Collapsing Toolbar",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16.0,
                        )),
                    background: Image.network(
                      "https://images.pexels.com/photos/396547/pexels-photo-396547.jpeg?auto=compress&cs=tinysrgb&h=350",
                      fit: BoxFit.cover,
                    )),
              ),
              SliverPadding(
                padding: new EdgeInsets.all(16.0),
                sliver: new SliverList(
                  delegate: new SliverChildListDelegate([
                    TabBar(
                      isScrollable: true,
                      labelColor: Colors.black,
                      unselectedLabelColor: kGreyTextColor,
                      controller: _tabController,
                      onTap: (index) {
                        _itemScrollController.scrollTo(
                            index: index, duration: kAnimationDuration);
                      },
                      tabs: [
                        ...itemsSections.map((e) => Tab(
                              text: e.name,
                            ))
                      ],
                    ),
                  ]),
                ),
              ),
            ];
          },
          body: Expanded(
            child: ScrollablePositionedList.builder(
                itemScrollController: _itemScrollController,
                itemPositionsListener: _itemPositionsListener,
                itemCount: itemsSections.length,
                itemBuilder: (ctx, index) {
                  return ItemsCard(
                    subSections: itemsSections[index],
                  );
                }),
          ),
        ),
      ),
    );
  }
}
