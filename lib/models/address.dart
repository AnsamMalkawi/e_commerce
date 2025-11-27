class Address {
  String id;
  double long;
  double lat;
  String fullAddress;

  Address(
      {required this.id,
      required this.fullAddress,
      required this.lat,
      required this.long});

  factory Address.fromJson(Map<String, dynamic> jsonData, String id) {
    return Address(
        id: id,
        fullAddress: jsonData['fullAddress'],
        lat: jsonData['lat'],
        long: jsonData['long']);
  }
}
