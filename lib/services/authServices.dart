import 'dart:convert';

import 'package:e_commerce/config/env_config.dart';
import 'package:e_commerce/models/Http_Exception.dart';
import 'package:http/http.dart' as http;

class AuthServices {
  Future<void> _authinticate(
      {required String email,
      required String password,
      required String urlSnippet}) async {
    try {
      final apiKey = EnvConfig.firebaseApiKey;
      if (apiKey.isEmpty || apiKey == 'YOUR_FIREBASE_API_KEY') {
        throw HttpException(
            'Firebase API key not configured. Please update lib/config/env_config.dart');
      }

      var response = await http.post(
          Uri.parse(
              'https://identitytoolkit.googleapis.com/v1/accounts:$urlSnippet?key=$apiKey'),
          body: jsonEncode({
            "email": email,
            "password": password,
            "returnSecureToken": true
          }));
      print(response.body);

      // if (response.statusCode == 200) {

      //   }
      final responseData = json.decode(response.body);
      if (responseData['error'] != null) {
        print('error');
        throw HttpException(responseData['error']['message']);
      }
    } catch (error) {
      throw error;
    }
  }

  Future<void> signUp({required String email, required String password}) async {
    _authinticate(email: email, password: password, urlSnippet: 'signUp');
  }

  Future<dynamic> signIn(
      {required String email, required String password}) async {
    _authinticate(
        email: email, password: password, urlSnippet: 'signInWithPassword');
  }
}
