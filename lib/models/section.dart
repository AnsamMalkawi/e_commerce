class Section {
  num number;
  String id;
  String name;
  String imageURL;

  Section(
      {required this.id,
      required this.imageURL,
      required this.name,
      required this.number});

  factory Section.fromJson(Map<String, dynamic> jsonData, String id) {
    return Section(
        id: id,
        imageURL: jsonData['imageURL'],
        name: jsonData['name'],
        number: jsonData['number']);
  }
}
