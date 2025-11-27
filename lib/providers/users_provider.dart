// import 'package:e_commerce/models/user.dart';
// import 'package:e_commerce/services/groceriesResponces.dart';
// import 'package:e_commerce/services/user_services.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/foundation.dart';
// import 'package:firebase_database/firebase_database.dart';

// class UsersProvider with ChangeNotifier {
//   UsersServices usersServices = UsersServices();
//   Gresponse<List<UserModel>> userResponse = Gresponse.fresh();
//   bool isRegesterd = false;
//   List<UserModel> _users = [];

//   void getUsers() async {
//     try {
//       userResponse = Gresponse.loading('loading');
//       print('loading we are getting the users');
//       var response = await usersServices.getUsers();
//       _users = response;
//       print('nowwwwww th f kldgn  fflld f n');
//       userResponse = Gresponse.completed(response);
//     } catch (ex) {
//       userResponse = Gresponse.error('Something went wrong');
//     } finally {
//       notifyListeners();
//     }
//   }

//   void addUser(
//       {required String id,
//       required String? phoneNumber,
//       required String? email,
//       required String? imageUrl,
//       required String fullName}) async {
//     try {
//       userResponse = Gresponse.loading('loading');
//       var response = await usersServices.addUser(
//           id: id,
//           phoneNumber: phoneNumber,
//           email: email,
//           imageUrl: imageUrl,
//           fullName: fullName);
//       userResponse = Gresponse.completed(response);
//     } catch (ex) {
//       userResponse = Gresponse.error('Something went wrong');
//     } finally {
//       notifyListeners();
//     }
//   }

//   Future<UserModel> findById(String id) async {
//     var users = await usersServices.getUsers();
//     print('we got the users');
//     var userModel = users.firstWhere((user) => user.id == id);
//     print('done getting the users');
//     print(userModel);
//     return userModel;
//   }

//   Future<bool> userExists(String id) async {
//     var users = await usersServices.getUsers();
//     print('we got the users');
//     var userData = users.contains(id);
//     if (userData) {
//       isRegesterd = true;
//       print(isRegesterd);
//     }
//     print('done getting t he users');
//     print(isRegesterd);
//     return userData;
//   }
// }

import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/services/user_services.dart';
import 'package:flutter/foundation.dart';

class UsersProvider with ChangeNotifier {
  UsersServices usersServices = UsersServices();
  Gresponse<List<UserModel>> userResponse = Gresponse.fresh();
  bool isRegesterd = false;
  List<UserModel> _users = [];

  void getUsers() async {
    try {
      userResponse = Gresponse.loading('loading');
      print('loading we are getting the users');
      var response = await usersServices.getUsers();
      _users = response;
      print('nowwwwww th f kldgn  fflld f n');
      userResponse = Gresponse.completed(response);
    } catch (ex) {
      userResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }

  void addUser(
      {required String id,
      required String? phoneNumber,
      required String? email,
      required String? imageUrl,
      required String fullName}) async {
    try {
      userResponse = Gresponse.loading('loading');
      var response = await usersServices.addUser(
          id: id,
          phoneNumber: phoneNumber,
          email: email,
          imageUrl: imageUrl,
          fullName: fullName);
      userResponse = Gresponse.completed(response);
    } catch (ex) {
      userResponse = Gresponse.error('Something went wrong');
    } finally {
      notifyListeners();
    }
  }

  Future<UserModel> findById(String id) async {
    var users = await usersServices.getUsers();
    print('we got the users');
    var userModel = users.firstWhere((user) => user.id == id);
    print('done getting t he users');
    return userModel;
  }

  Future<bool> userExists(String id) async {
    _users = await usersServices.getUsers();
    print('////////////////$_users///////////////////////////');
    print('/////////////////////////////////////////$id');
    var userData = _users.map((e) => e.id).contains(id);
    print('//////////$userData');
    isRegesterd = userData;
    print('done getting t he users');
    return userData;
  }
}
