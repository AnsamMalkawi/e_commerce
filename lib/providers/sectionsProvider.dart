import 'package:e_commerce/data/dummy_data.dart';
import 'package:e_commerce/models/section.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/sections_service.dart';
import 'package:flutter/foundation.dart';

class SectionsProvider with ChangeNotifier {
  SectionsServices sectionsServices = SectionsServices();

  Gresponse<List<Section>> sectionResponse = Gresponse.fresh();

  void getSections() async {
    try {
      sectionResponse = Gresponse.loading('loading');
      print('loading');
      var response = await sectionsServices.getSections();
      print(response);
      sectionResponse = Gresponse.completed(response);
    } catch (ex) {
      print('Error loading sections from API, using dummy data: $ex');
      // Use dummy data when offline or API fails
      sectionResponse = Gresponse.completed(DummyData.getDummySections());
    } finally {
      notifyListeners();
    }
  }

  void addSection() async {
    try {
      sectionResponse = Gresponse.loading('loading');
      var response = await sectionsServices.addSection();
      sectionResponse = Gresponse.completed(response);
      print('finished');
    } catch (ex) {
      sectionResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }
}
