import 'package:e_commerce/models/offer_data.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class OfferDataServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<OfferData>> getOffers() async {
    List<OfferData> offers = [];

    var jsonString = await groseryApi.get('offers.json');

    for (var i in jsonString.keys) {
      offers.add(OfferData.fromJson(jsonString[i], i));
    }

    return offers;
  }

  Future<dynamic> addOffer() async {
    var newShop = ({});

    await groseryApi.post(url: 'offers.json', body: newShop);
    print('offer added');
  }
}
