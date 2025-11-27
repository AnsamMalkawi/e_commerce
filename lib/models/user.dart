class UserModel {
  String id;
  String fullName;
  String imageUrl;
  String email;
  String phoneNumber;

  UserModel(
      {required this.email,
      required this.fullName,
      required this.id,
      required this.imageUrl,
      required this.phoneNumber});

  factory UserModel.fromJson(Map<String, dynamic> jsonData, String id) {
    return UserModel(
        email: jsonData['email'],
        fullName: jsonData['fullName'],
        id: id,
        imageUrl: jsonData['imageUrl'],
        phoneNumber: jsonData['phoneNumber']);
  }
}
