import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/user_address_services.dart';
import 'package:flutter/cupertino.dart';

class UserAdreessProvider with ChangeNotifier {
  Addressservices address = Addressservices();
  Gresponse<List<Address>> addressResponse = Gresponse.fresh();
  final String userId;
  double? lat;
  double? long;
  String fullAddress = '';

  UserAdreessProvider({required this.userId});

  void addAdress() async {
    try {
      addressResponse = Gresponse.loading('loading');
      print('11111111');
      var shopsData = await address.addAddress(userId, lat, long, fullAddress);
      print('2222222');
      addressResponse = Gresponse.completed(shopsData);
      print('33333333333');
      print(addressResponse);
    } catch (e) {
      addressResponse = Gresponse.error('Something Went Wrong');
      print('wrong');
    } finally {
      notifyListeners();
    }
  }

  void getAddress() async {
    try {
      print('loading');
      addressResponse = Gresponse.loading('loading');
      print('getting the address');
      var addressData = await address.getAddress(userId); //
      addressResponse = Gresponse.completed(addressData);
      print(addressData);
    } catch (e) {
      print('some thing went wrong');
      addressResponse = Gresponse.error('Something Went Wrong');
    } finally {
      notifyListeners();
    }
  }
}
