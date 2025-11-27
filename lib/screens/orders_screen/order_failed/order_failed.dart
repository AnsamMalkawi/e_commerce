import 'package:e_commerce/constants.dart';
import 'package:e_commerce/screens/Explore/explorepage.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:e_commerce/widgets/title_text.dart';
import 'package:flutter/material.dart';

class OrderFailed extends StatelessWidget {
  static const namedRoute = '/order_failed';
  const OrderFailed({Key? key}) : super(key: key);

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
                Icons.close,
                size: getScreenWidth(250),
                color: Colors.red,
              ),
              SizedBox(
                height: getScreenHeight(90),
              ),
              TitleText(
                  text: 'Ops!! Something Went Wrong',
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
