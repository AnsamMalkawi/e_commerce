import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  static const namedRoute = '/signUpPage';

  const SignUpScreen({Key? key}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  var phoneNumberCLT = TextEditingController();
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthPhoneProvider>();
    return Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 40,
                ),
                SizedBox(
                    width: double.infinity,
                    child: Text('Enter your mobile number',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 26,
                        ))),
                SizedBox(
                  height: 30,
                ),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    'Mobile Number',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        color: kGreyTextColor,
                        fontSize: 20,
                        fontFamily: 'Lato',
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Row(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                    Image.asset(
                      'assets/images/flag.png',
                      width: getScreenWidth(40),
                      height: getScreenHeight(30),
                    ),
                    Text(
                      '+962',
                      style: TextStyle(color: kGreyTextColor),
                    )
                  ]),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                      child: TextField(
                    controller: phoneNumberCLT,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        hintText: 'phone number',
                        hintStyle: TextStyle(color: kGreyTextColor)),
                  ))
                ]),
                Divider(
                  color: kGreyTextColor,
                ),
                SizedBox(
                  height: 70,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryColor,
                            shape: CircleBorder(),
                            fixedSize: Size(67, 67)),
                        onPressed: () async {
                          var phoneNumber = '+962${phoneNumberCLT.text}';
                          await auth.verifyPhoneNumber(context, phoneNumber);
                        },
                        child: Icon(Icons.arrow_forward_ios)),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
