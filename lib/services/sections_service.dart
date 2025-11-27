import 'package:e_commerce/services/groceriesApi.dart';
import 'package:e_commerce/models/section.dart';

class SectionsServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<Section>> getSections() async {
    List<Section> sections = [];
    var jsonString = await groseryApi.get('sections.json');

    for (var i in jsonString.keys) {
      sections.add(Section.fromJson(jsonString[i], i));
    }

    print(sections);
    return sections;
  }

  Future<dynamic> addSection() async {
    var newSection =
        ({'imageURL': 'imageURL', 'name': 'Roasteries', 'number': 4});

    await groseryApi.post(url: 'sections.json', body: newSection);
    print('adding section');
  }
}
