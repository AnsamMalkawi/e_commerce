import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/onboardingcontent.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingBody extends StatelessWidget {
  final OnboardingContent content;

  const OnBoardingBody({Key? key, required this.content}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Container(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
                flex: 6,
                child: SvgPicture.asset(
                  content.imgurl,
                  width: getScreenWidth(300),
                  height: getScreenHeight(300),
                )),
            Expanded(
              flex: 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    content.txt,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: getScreenWidth(28),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: getScreenHeight(20)),
                  Text(
                    content.subtxt,
                    style: TextStyle(
                        fontSize: getScreenWidth(20),
                        fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
