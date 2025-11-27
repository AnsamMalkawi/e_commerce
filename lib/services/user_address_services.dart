import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class Addressservices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<Address>> getAddress(String userId) async {
    List<Address> userAddresses = [];

    var responce = await groseryApi.get('Addresses/$userId.json');

    for (var i in responce.keys) {
      userAddresses.add(Address.fromJson(responce[i], i));
    }
    return userAddresses;
  }

  Future<dynamic> addAddress(
      String userId, double? lat, double? long, String fullAddress) async {
    print('4444444444');
    var newAddress = ({'fullAddress': fullAddress, 'lat': lat, 'long': long});
    print('55555555');
    await groseryApi.post(url: 'Addresses/$userId.json', body: newAddress);
    print('address was added');
  }
}
