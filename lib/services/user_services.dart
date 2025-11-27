import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/services/groceriesApi.dart';

class UsersServices {
  GroseryApi groseryApi = GroseryApi();

  Future<List<UserModel>> getUsers() async {
    List<UserModel> users = [];
    var jsonString = await groseryApi.get('users.json');
    print(jsonString);

    for (var i in jsonString.keys) {
      users.add(UserModel.fromJson(jsonString[i], i));
    }

    print(users);
    print('we got the users');
    return users;
  }

  Future<dynamic> addUser(
      {required String id,
      required String? phoneNumber,
      required String? email,
      required String? imageUrl,
      required String fullName}) async {
    var newUser = ({
      id: {
        'email': email,
        'fullName': fullName,
        'imageUrl': imageUrl,
        'phoneNumber': phoneNumber
      }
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
