class AuthData {
  String email;
  String userId;
  String token;
  String refreshToken;

  AuthData(
      {required this.email,
      required this.refreshToken,
      required this.token,
      required this.userId});

  factory AuthData.fromJson(Map<String, dynamic> jsonData) {
    return AuthData(
        email: jsonData['email'],
        refreshToken: jsonData['refreshToken'],
        token: jsonData['token'],
        userId: jsonData['userId']);
  }
}
