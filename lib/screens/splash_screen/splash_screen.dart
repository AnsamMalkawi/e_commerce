import 'package:e_commerce/constants.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Center(
        child: AnimatedContainer(
          duration: Duration(seconds: 4),
          child: Text(
            'groceries',
            style: TextStyle(
                fontFamily: 'DancingScript',
                fontWeight: FontWeight.w700,
                color: kScaffoldColor,
                fontSize: getScreenWidth(100)),
          ),
        ),
      ),
    );
  }
}
