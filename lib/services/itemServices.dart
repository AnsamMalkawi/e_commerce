import 'package:e_commerce/models/items.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class ItemsServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<Item>> getItems(String subCatId) async {
    List<Item> items = [];
    var jsonString = await groseryApi.get(
        'items.json?orderBy="subCategoryId"&equalTo="$subCatId"&print=pretty');
    print(jsonString);

    for (var i in jsonString) {
      items.add(Item.fromJson(i));
    }

    print(items);
    return items;
  }

  Future<dynamic> addItems() async {
    var newItem = ({
      'isOutOfStock': false,
      'shopId': '',
      'subCategoryId': '',
      'image': '',
      'itemDetails': '',
      'name': '',
      'price': 0,
      'priceToAdd': 0,
    });

    await groseryApi.post(url: 'items.json', body: newItem);
    print('adding Item');
  }
}
