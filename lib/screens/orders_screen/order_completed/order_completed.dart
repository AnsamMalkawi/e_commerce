import 'package:e_commerce/constants.dart';
import 'package:e_commerce/screens/Explore/explorepage.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:e_commerce/widgets/title_text.dart';
import 'package:flutter/material.dart';

class OrderCompleted extends StatelessWidget {
  static const namedRoute = '/order_complete';
  const OrderCompleted({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Container(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.done_outline,
                size: getScreenWidth(250),
                color: kPrimaryColor,
              ),
              SizedBox(
                height: getScreenHeight(90),
              ),
              TitleText(
                  text: 'our order has been placed succesfully',
                  selectedColor: Colors.black),
              SizedBox(
                height: getScreenHeight(80),
              ),
              WideButton(
                  onPress: () {
                    Navigator.of(context).pushNamed(ExplorePage.namedRoute);
                  },
                  widget: Text(
                    'Back to Explore',
                    style: TextStyle(
                        fontSize: getScreenWidth(20), color: kScaffoldColor),
                  ))
            ],
          ),
        ));
  }
}
