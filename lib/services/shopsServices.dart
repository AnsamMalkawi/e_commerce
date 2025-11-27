import 'package:e_commerce/models/shop.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class ShopsServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<Shop>> getShops(String secID) async {
    //
    List<Shop> shops = [];

    var jsonString = await groseryApi
        .get('shops.json?orderBy="catagoryId"&equalTo="$secID"&print=pretty');

    for (var i in jsonString.keys) {
      shops.add(Shop.fromJson(jsonString[i], i));
    }

    return shops;
  }

  Future<dynamic> addShop() async {
    var newShop = ({
      'catagoryId': '-Mgz3JEKllo9iBuOtSqt',
      'name': 'Kareem Hybermarket',
      'details': '',
      'distance': 0.0,
      'logoURL': '',
      'itemsCatagories': [
        ({'catagoryId': "1", 'catagoryName': "1"}),
        ({'catagoryId': "2", 'catagoryName': "2"})
      ]
    });

    await groseryApi.post(url: 'shops.json', body: newShop);
    print('shop added');
  }
}
