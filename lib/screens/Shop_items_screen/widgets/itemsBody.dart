import 'package:e_commerce/constants.dart';
import 'package:e_commerce/screens/Shop_items_screen/widgets/sectionsTabs%20copy.dart';
import 'package:e_commerce/providers/genaral_Provider.dart';
import 'package:e_commerce/providers/subSectionProvider.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemsList extends StatefulWidget {
  const ItemsList({Key? key}) : super(key: key);

  @override
  _ItemsListState createState() => _ItemsListState();
}

class _ItemsListState extends State<ItemsList> {
  @override
  void initState() {
    super.initState();
    var selectedSubSecId = context.read<GeneralProvider>().itemsSecId;
    context.read<SubSectionsProvider>().getSubSections(selectedSubSecId);
  }

  @override
  Widget build(BuildContext context) {
    var watcher = context.watch<SubSectionsProvider>();
    return watcher.sectionResponse.status == Status.LOADING
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                    strokeWidth: 3,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Loading products...',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          )
        : TabsList();
  }
}
