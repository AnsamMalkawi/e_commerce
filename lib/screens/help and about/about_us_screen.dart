import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  static const namedRoute = '/about_us';
  const AboutUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Us'),
      ),
      body: Text(
          'This application was developed as part of the HTU flutter mobile app development training program'),
    );
  }
}
