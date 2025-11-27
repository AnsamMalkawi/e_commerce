import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

class OtpPin extends StatefulWidget {
  final Function toggleButton;
  const OtpPin({Key? key, required this.toggleButton}) : super(key: key);

  @override
  _OtpPinState createState() => _OtpPinState();
}

class _OtpPinState extends State<OtpPin> {
  @override
  Widget build(BuildContext context) {
    var authProv = context.read<AuthPhoneProvider>();
    return PinCodeTextField(
      appContext: context,
      onCompleted: (value) {
        authProv.smsOTP = value;
        authProv.signIn(context);
      },
      onChanged: (value) {},
      length: 6,
      autoFocus: true,
      // obscureText: true,
      // blinkWhenObscuring: true,
      // blinkDuration: (Duration(milliseconds: 300)),
      keyboardType: TextInputType.number,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(5),
        activeFillColor: Colors.grey,
        activeColor: Color(0xFFd1ded4),
        selectedColor: Color(0xFFd1ded4),
        disabledColor: Color(0xFFd1ded4),
        inactiveColor: Color(0xFFd1ded4),
        inactiveFillColor: Color(0xFFd1ded4),
        selectedFillColor: Color(0xFFd1ded4),
      ),
      backgroundColor: Colors.transparent,
      cursorColor: kPrimaryColor,
      enableActiveFill: true,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    );
  }
}
