import 'package:e_commerce/providers/genaral_Provider.dart';
import 'package:e_commerce/providers/shopProvider.dart';
import 'package:e_commerce/screens/shops_screen/widgets/shops_header.dart';
import 'package:e_commerce/screens/shops_screen/widgets/shop_card.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopsBody extends StatefulWidget {
  const ShopsBody({Key? key}) : super(key: key);

  @override
  _ShopsBodyState createState() => _ShopsBodyState();
}

class _ShopsBodyState extends State<ShopsBody> {
  @override
  @override
  void initState() {
    super.initState();
    var selectedSection = context.read<GeneralProvider>().selectedSection;
    context.read<ShopProvider>().getShops(selectedSection!.id);
  }

  Widget build(BuildContext context) {
    var watcher = context.watch<ShopProvider>();
    var prov = context.read<GeneralProvider>();
    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
            delegate: ShopsHeader(sectionName: prov.selectedSection!.name)),
        SliverFillRemaining(
            child: watcher.shopResponse.status == Status.LOADING
                ? Center(child: CircularProgressIndicator())
                : ListView.separated(
                    itemCount: watcher.shopResponse.data!.length,
                    itemBuilder: (ctx, index) {
                      return ChangeNotifierProvider.value(
                        value: watcher.shopResponse.data![index],
                        child: ShopCard(),
                      );
                    },
                    separatorBuilder: (ctx, index) => SizedBox(height: 0),
                  )),
      ],
    );
  }
}
