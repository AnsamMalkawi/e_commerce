import 'dart:convert';

import 'package:e_commerce/config/env_config.dart';
import 'package:http/http.dart' as http;

class GroseryApi {
  String _baseUrl = EnvConfig.firebaseDatabaseUrl;

  Future<dynamic> get(String url) async {
    var jsonResponse;
    try {
      var response = await http.get(Uri.parse(_baseUrl + url));
      jsonResponse = _processedResponce(response);
    } catch (ex) {}
    return jsonResponse;
  }

  Future<dynamic> post({required String url, required dynamic body}) async {
    var jsonResponse;
    try {
      var response =
          await http.post(Uri.parse(_baseUrl + url), body: json.encode(body));
      jsonResponse = _processedResponce(response);
    } catch (ex) {}
    return jsonResponse;
  }

  Future<dynamic> patch({required String url, required dynamic body}) async {
    var jsonResponse;
    try {
      var response =
          await http.patch(Uri.parse(_baseUrl + url), body: json.encode(body));
      jsonResponse = _processedResponce(response);
    } catch (ex) {}
    return jsonResponse;
  }

  dynamic _processedResponce(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var jsonString = json.decode(response.body) as Map<String, dynamic>;
        return jsonString;

      case 500:
        throw Exception('something went wrong');
    }
  }
}
