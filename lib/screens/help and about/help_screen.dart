import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  static const namedRoute = '/help';
  const HelpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Help'),
        ),
        body: Center(
          child: Text(
              'this page is not available at this moment. it will be available soon'),
        ));
  }
}
