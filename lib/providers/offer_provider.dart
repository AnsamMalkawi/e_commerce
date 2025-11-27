import 'package:e_commerce/data/dummy_data.dart';
import 'package:e_commerce/models/offer_data.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/offer_data_services.dart';
import 'package:flutter/foundation.dart';

class OffersProvider with ChangeNotifier {
  OfferDataServices offersServices = OfferDataServices();

  Gresponse<List<OfferData>> offerResponse = Gresponse.fresh();

  void getoffers() async {
    try {
      offerResponse = Gresponse.loading('loading');
      print('loading');
      var response = await offersServices.getOffers();
      offerResponse = Gresponse.completed(response);
    } catch (ex) {
      print('Error loading offers from API, using dummy data: $ex');
      // Use dummy data when offline or API fails
      offerResponse = Gresponse.completed(DummyData.getDummyOffers());
    } finally {
      notifyListeners();
    }
  }

  void addOffer() async {
    try {
      offerResponse = Gresponse.loading('loading');
      var response = await offersServices.addOffer();
      offerResponse = Gresponse.completed(response);
    } catch (ex) {
      offerResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }
}
