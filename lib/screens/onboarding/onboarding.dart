import 'package:e_commerce/models/onboardingcontent.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/sign_up.dart';
import 'package:e_commerce/screens/onboarding/widgets/dot.dart';
import 'package:e_commerce/screens/onboarding/widgets/onboardingbody.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/constants.dart';

class OnBoardingScreen extends StatefulWidget {
  static const namedRoute = '/onBoarding';
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int _currentIndex = 0;
  PageController _pageController = PageController();

  void nextPage() {
    _pageController.nextPage(
        duration: kAnimationDuration, curve: Curves.linear);
  }

  List<OnboardingContent> screenContents = [
    OnboardingContent(
        imgurl: 'assets/images/grocery1.svg',
        txt: 'Welcome to groceries',
        subtxt: 'here you will find everything you look for'),
    OnboardingContent(
        imgurl: 'assets/images/groceriesnew1.svg',
        txt: 'Shop groceries without stress',
        subtxt: 'Quickly search and add items to your cart'),
    OnboardingContent(
        imgurl: 'assets/images/groceriesnew2.svg',
        txt: 'Express delivery within hours',
        subtxt: 'super fast delivery for your groceries'),
    OnboardingContent(
        imgurl: 'assets/images/groceriesnew3.svg',
        txt: 'Signup it is FREE!',
        subtxt: 'click on get started to register now'),
  ];
  @override
  Widget build(BuildContext context) {
    SizeConfig(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(kDefaultPadding),
          child: Stack(children: [
            PageView.builder(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    _currentIndex = value;
                  });
                },
                itemCount: screenContents.length,
                itemBuilder: (context, index) {
                  return Container(
                      width: double.infinity,
                      child: OnBoardingBody(content: screenContents[index]));
                }),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: kSmallPadding),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(screenContents.length, (index) {
                      return Dot(isSelected: index == _currentIndex);
                    }),
                  ),
                  SizedBox(height: kDefaultPadding),
                  _currentIndex == screenContents.length - 1
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            WideButton(
                              onPress: () {
                                Navigator.of(context)
                                    .pushNamed(SignUpScreen.namedRoute);
                              },
                              widget: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Get Started',
                                    style: TextStyle(
                                      color: kLightTextColor,
                                      fontSize: getResponsiveFontSize(16),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  SizedBox(width: kSmallPadding),
                                  Icon(Icons.arrow_forward_rounded,
                                      color: kLightTextColor, size: 20),
                                ],
                              ),
                            ),
                            SizedBox(height: kSmallPadding),
                            WideButton(
                              onPress: () {
                                Navigator.of(context)
                                    .pushReplacementNamed('/root');
                              },
                              isOutlined: true,
                              height: getScreenHeight(50),
                              widget: Text(
                                'Continue as Guest',
                                style: TextStyle(
                                  fontSize: getResponsiveFontSize(14),
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: kTextLightColor,
                                padding: EdgeInsets.symmetric(
                                    horizontal: kDefaultPadding,
                                    vertical: kSmallPadding),
                              ),
                              child: Text(
                                'Skip',
                                style: TextStyle(
                                  fontSize: getResponsiveFontSize(14),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              onPressed: () {
                                _pageController
                                    .jumpToPage(screenContents.length - 1);
                              },
                            ),
                            Container(
                              height: getScreenHeight(48),
                              decoration: BoxDecoration(
                                gradient: kPrimaryGradient,
                                borderRadius:
                                    BorderRadius.circular(kBorderRadius),
                                boxShadow: [kButtonShadow],
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  elevation: 0,
                                  shadowColor: Colors.transparent,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: kLargePadding,
                                    vertical: kSmallPadding,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(kBorderRadius),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Next',
                                      style: TextStyle(
                                        color: kLightTextColor,
                                        fontSize: getResponsiveFontSize(14),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: kSmallPadding),
                                    Icon(Icons.arrow_forward_rounded,
                                        color: kLightTextColor, size: 16),
                                  ],
                                ),
                                onPressed: () {
                                  nextPage();
                                },
                              ),
                            ),
                          ],
                        ),
                  SizedBox(height: kSmallPadding),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
