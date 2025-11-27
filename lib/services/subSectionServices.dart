import 'package:e_commerce/models/sub_section.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class SubSectionServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<SubSection>> getSubSections(String subSectionId) async {
    List<SubSection> subSections = [];
    var jsonString = await groseryApi.get(
        'subsections.json?orderBy="shopSubCatId"&equalTo="$subSectionId"&print=pretty');
    print(jsonString);
    for (var i in jsonString.keys) {
      subSections.add(SubSection.fromJson(jsonString[i], i));
    }
    return subSections;
  }

  Future<dynamic> addSubSection() async {
    var newSection = ({
      'shopId': 'shopId',
      'shopSubCatId': 'shopSubCatId',
      'items': [
        ({
          'isOutOfStock': false,
          'shopId': '',
          'subCategoryId': '',
          'image': '',
          'itemDetails': '',
          'name': '',
          'price': 0,
          'priceToAdd': 0,
        }),
        ({
          'isOutOfStock': false,
          'shopId': '',
          'subCategoryId': '',
          'image': '',
          'itemDetails': '',
          'name': '',
          'price': 0,
          'priceToAdd': 0,
        })
      ],
      'name': 'name'
    });

    await groseryApi.post(url: 'subsections.json', body: newSection);
    print('adding section');
  }
}
