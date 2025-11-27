class OfferData {
  String id;
  String backgroundColorHex;
  String foreGroundColorHex;
  String logoUrl;
  String offerText;
  String shopName;

  OfferData({
    required this.id,
    required this.shopName,
    required this.backgroundColorHex,
    required this.foreGroundColorHex,
    required this.logoUrl,
    required this.offerText,
  });

  factory OfferData.fromJson(Map<String, dynamic> jsonData, String id) {
    return OfferData(
        id: id,
        shopName: jsonData['shopName'],
        backgroundColorHex: jsonData['backgroundColorHex'],
        foreGroundColorHex: jsonData['foreGroundColorHex'],
        logoUrl: jsonData['logoUrl'],
        offerText: jsonData['offerText']);
  }
}
