import 'package:e_commerce/constants.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/widgets/OTP_pin_feild.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/widgets/otp_time.dart';
import 'package:e_commerce/services/auth_phone_sercives.dart';
import 'package:flutter/material.dart';

class OTPScreen extends StatefulWidget {
  static const namedRoute = '/OTP_Page';
  const OTPScreen({Key? key}) : super(key: key);

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  bool startState = false;
  PhoneAuthServices phoneAuthServices = PhoneAuthServices();
  //User _user = _auth.currentUser!;
  bool activeButton = false;

  void toggleButton() {
    activeButton = !activeButton;
  }

  void toggleText() {
    setState(() {
      startState = !startState;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(children: [
            Text(
              'Enter Varification Code',
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 36),
            ),
            Container(
              padding: EdgeInsets.all(20),
              child:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                SizedBox(width: 10),
                startState
                    ? TextButton(
                        onPressed: () {
                          toggleText();
                        },
                        child: Text(
                          'Did not recieve a code? click here',
                          style: TextStyle(color: kPrimaryColor),
                        ))
                    : OtpTimer(toggle: toggleText),
              ]),
            ),
            OtpPin(
              toggleButton: toggleButton,
            ),
            SizedBox(
              height: 50,
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: CircleBorder(),
                      fixedSize: Size(67, 67)),
                  onPressed: () {},
                  child: Icon(Icons.arrow_forward_ios)),
            )
          ]),
        ));
  }
}
