import 'package:e_commerce/models/sub_section.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/subSectionServices.dart';
import 'package:flutter/foundation.dart';

class SubSectionsProvider with ChangeNotifier {
  SubSectionServices subsectionsServices = SubSectionServices();

  Gresponse<List<SubSection>> sectionResponse = Gresponse.fresh();

  void getSubSections(String subSectionId) async {
    try {
      sectionResponse = Gresponse.loading('loading');
      print('loading');
      var response = await subsectionsServices.getSubSections(subSectionId);
      print('receiving response');
      sectionResponse = Gresponse.completed(response);
    } catch (ex) {
      sectionResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }

  void addSection() async {
    try {
      sectionResponse = Gresponse.loading('loading');
      var response = await subsectionsServices.addSubSection();
      sectionResponse = Gresponse.completed(response);
      print('finished');
    } catch (ex) {
      sectionResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }
}
