import 'dart:async';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/providers/users_provider.dart';
import 'package:e_commerce/screens/Explore/explorepage.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/OTP_screen.dart';
import 'package:e_commerce/screens/create_profile/profile.dart';
import 'package:e_commerce/screens/onboarding/onboarding.dart';
import 'package:e_commerce/services/user_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum LogInStatus {
  Uninitialized,
  Authenticated,
  Authenticating,
  Unauthenticated
}

class AuthPhoneProvider with ChangeNotifier {
  UsersProvider usersProvider = UsersProvider();
  UsersServices usersServices = UsersServices();
  FirebaseAuth _auth = FirebaseAuth.instance;
  late User? _user;
  UserModel? _userModel;
  LogInStatus _status = LogInStatus.Uninitialized;
  String smsOTP = '';
  String verificationId = '';
  late String errorMsg = '';
  bool isLoggedin = false;
  late bool isLoading = false;
  late String phoneNumber;
  late String id;

  UserModel? get userModel => _userModel;
  LogInStatus get status => _status;
  User? get user => _user;

  AuthPhoneProvider.initialize() {
    readPrefs();
  }

  Future<void> readPrefs() async {
    await Future.delayed(Duration(seconds: 4)).then((v) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      //prefs.setBool('LOGGED_IN', false);

      bool isGuest = prefs.getBool('IS_GUEST') ?? false;
      isLoggedin = prefs.getBool('LOGGED_IN') ?? false;

      print(
          '///////////////////////////////////$isLoggedin/////////////////////////////////');

      // Check if user is guest
      if (isGuest) {
        _status = LogInStatus.Authenticated;
        _userModel = null;
        isLoggedin = false;
        notifyListeners();
        return;
      }

      if (isLoggedin) {
        // we want to get that user.
        _user = _auth.currentUser!;
        id = _user!.uid;
        print(_user!.uid);
        _userModel = await usersProvider.findById(_user!.uid);
        print('got the single user');
        _status =
            LogInStatus.Authenticated; //change  the status to authenticated.

        notifyListeners();
        return;
      }

      _status = LogInStatus.Unauthenticated;
      notifyListeners();
    });
  }

  Future<void> verifyPhoneNumber(BuildContext context, String number) async {
    phoneNumber = number;
    final PhoneCodeSent smsOTPSent = (verId, forceCodeResend) {
      //we are checking  if the sms otp was sent, this method takes two parameters.
      this.verificationId = verId;
      Navigator.of(context).pushNamed(OTPScreen.namedRoute);
    };
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: number.trim(), // PHONE NUMBER TO SEND OTP
        codeAutoRetrievalTimeout: (String verId) {
          //Starts the phone number verification process for the given phone number.
          //Either sends an SMS with a 6 digit code to the phone number specified, or sign's the user in and [verificationCompleted] is called.
          this.verificationId = verId;
        },
        codeSent:
            smsOTPSent, //when the code is sent,navigate to the otp screen.
        timeout: const Duration(seconds: 30),
        verificationCompleted: (AuthCredential phoneAuthCredential) {
          print(phoneAuthCredential.toString());
        },

        verificationFailed: (exception) {
          print('${exception.message} + something is wrong');
        },
      );
    } catch (e) {}
  }

  void createUser(
      {required String email,
      required String imageUrl,
      required String fullName}) {
    usersServices.addUser(
        id: this.id,
        phoneNumber: this.phoneNumber,
        email: email,
        imageUrl: imageUrl,
        fullName: fullName);
  }

  signIn(BuildContext context) async {
    try {
      final AuthCredential phoneAuthCredential = PhoneAuthProvider.credential(
          verificationId: verificationId, smsCode: smsOTP);
      final UserCredential user =
          await _auth.signInWithCredential(phoneAuthCredential);
      id = user.user!.uid;
      final User currentUser = _auth.currentUser!;
      assert(user.user!.uid == currentUser.uid);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setBool('LOGGED_IN', true);
      isLoggedin = true;
      usersProvider.userExists(user.user!.uid).then((value) =>
          usersProvider.isRegesterd == true
              ? Navigator.of(context).pushNamed(ExplorePage.namedRoute)
              : Navigator.of(context)
                  .pushNamed(CompleteUserProfile.namedRoute));

      notifyListeners();
    } catch (e) {
      print("${e.toString()}");
    }
  }

  Future<void> continueAsGuest() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('LOGGED_IN', false);
    prefs.setBool('IS_GUEST', true);
    _status = LogInStatus.Authenticated;
    _userModel = null;
    isLoggedin = false;
    notifyListeners();
  }

  Future signOut(BuildContext context) async {
    _auth.signOut();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('LOGGED_IN', false);
    prefs.setBool('IS_GUEST', false);
    _status = LogInStatus.Unauthenticated;
    Navigator.of(context).pushNamed(OnBoardingScreen.namedRoute);
    notifyListeners();
    return Future.delayed(Duration.zero);
  }
}
