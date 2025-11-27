import 'package:e_commerce/services/groceriesApi.dart';

class PhoneAuthServices {
  GroseryApi groseryApi = GroseryApi();

  // Future<List<UserModel>> getUsers() async {
  //   List<UserModel> Users = [];
  //   var jsonString = await groseryApi.get('Users.json');
  //   print(jsonString);

  //   for (var i in jsonString) {
  //     Users.add(UserModel.fromJson(i));
  //   }

  //   print(Users);
  //   return Users;
  // }

  Future<dynamic> addUser(
      {required String id,
      required String? phoneNumber,
      required String? email,
      required String? imageUrl,
      required String fullName}) async {
    var newUser = ({
      'email': email,
      'fullName': fullName,
      'id': id,
      'imageUrl': imageUrl,
      'phoneNumber': phoneNumber
    });

    await groseryApi.patch(url: 'users.json', body: newUser);
    print('adding user');
  }

  Future<dynamic> updateUser(
      {required String userId,
      required String editedFeild,
      required String newValue}) async {
    var updatedUser = ({editedFeild: newValue});

    await groseryApi.patch(url: 'users/$userId.json', body: updatedUser);
    print('adding user');
  }
}
