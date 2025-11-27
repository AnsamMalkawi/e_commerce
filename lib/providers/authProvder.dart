import 'package:e_commerce/services/authServices.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:flutter/foundation.dart';

class AuthProviders with ChangeNotifier {
  Gresponse statusResponse = Gresponse.fresh();
  AuthServices services = AuthServices();

  Future<void> signUp(String email, String password) async {
    try {
      statusResponse = Gresponse.loading('Data is Loading');
      print('Signing Up');
      var response = services.signUp(email: email, password: password);
      print('Completed');
      statusResponse = Gresponse.completed(response);
    } catch (e) {
      statusResponse = Gresponse.error("Something is wrong");
    } finally {
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      statusResponse = Gresponse.loading('Data is Loading');
      var response = services.signIn(email: email, password: password);
      print(response);
      statusResponse = Gresponse.completed(response);
    } catch (e) {
      statusResponse = Gresponse.error("Something is wrong");
    } finally {
      notifyListeners();
    }
  }
}
