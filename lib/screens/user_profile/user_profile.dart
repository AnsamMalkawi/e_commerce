import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/screens/address%20screen/address_screen.dart';
import 'package:e_commerce/screens/help%20and%20about/about_us_screen.dart';
import 'package:e_commerce/screens/help%20and%20about/help_screen.dart';
import 'package:e_commerce/screens/orders_list/orders_list.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:e_commerce/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserProfile extends StatelessWidget {
  static const namedRoute = '/user_profile';
  const UserProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var auth = context.read<AuthPhoneProvider>();
    bool isGuest = auth.userModel == null;

    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                height: getScreenHeight(120),
                child: Row(children: [
                  CircleAvatar(
                    radius: getScreenWidth(40),
                    backgroundColor: kPrimaryColor,
                    backgroundImage:
                        isGuest ? null : NetworkImage(auth.userModel!.imageUrl),
                    child: isGuest
                        ? Icon(Icons.person, size: 40, color: Colors.white)
                        : null,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(
                            text: isGuest
                                ? 'Guest User'
                                : auth.userModel!.fullName,
                            selectedColor: kPrimaryColor,
                          ),
                          Text(
                            isGuest
                                ? 'Continue as Guest'
                                : auth.userModel!.phoneNumber,
                            style: TextStyle(
                              fontSize: getScreenWidth(12),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ]),
              ),
            ),
            SizedBox(
              height: getScreenHeight(5),
            ),

            Divider(
              indent: getScreenWidth(3),
              endIndent: getScreenWidth(3),
              thickness: getScreenHeight(2),
              height: getScreenHeight(1),
            ),

            if (!isGuest)
              SizedBox(
                height: getScreenHeight(65),
                child: ListTile(
                    leading: Icon(Icons.email_outlined),
                    title: Text(
                      auth.userModel!.email,
                      style: TextStyle(
                        fontSize: getScreenWidth(18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        size: 15,
                      ),
                    )),
              ),
            Divider(
              indent: getScreenWidth(3),
              endIndent: getScreenWidth(3),
              thickness: getScreenHeight(1),
              height: getScreenHeight(0.5),
              color: kBlackColor,
            ),
            SizedBox(
              height: getScreenHeight(65),
              child: ListTile(
                  leading: Icon(Icons.list),
                  title: Text(
                    'Orders',
                    style: TextStyle(
                      fontSize: getScreenWidth(18),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(OrdersList.namedRoute);
                    },
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  )),
            ),
            Divider(
              indent: getScreenWidth(3),
              endIndent: getScreenWidth(3),
              thickness: getScreenHeight(1),
              height: getScreenHeight(0.5),
              color: kBlackColor,
            ),
            SizedBox(
              height: getScreenHeight(65),
              child: ListTile(
                  leading: Icon(Icons.location_on_outlined),
                  title: Text(
                    'Your Address',
                    style: TextStyle(
                      fontSize: getScreenWidth(18),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(UserAddress.namedRoute);
                    },
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  )),
            ),
            Divider(
              indent: getScreenWidth(3),
              endIndent: getScreenWidth(3),
              thickness: getScreenHeight(1),
              height: getScreenHeight(0.5),
              color: kBlackColor,
            ),
            SizedBox(
              height: getScreenHeight(65),
              child: ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text(
                    'Help',
                    style: TextStyle(
                      fontSize: getScreenWidth(18),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(HelpScreen.namedRoute);
                    },
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  )),
            ),
            Divider(
              indent: getScreenWidth(3),
              endIndent: getScreenWidth(3),
              thickness: getScreenHeight(1),
              height: getScreenHeight(0.5),
              color: kBlackColor,
            ),
            SizedBox(
              height: getScreenHeight(65),
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text(
                  'About us',
                  style: TextStyle(
                    fontSize: getScreenWidth(18),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconButton(
                  icon: Icon(
                    Icons.arrow_forward_ios,
                    size: 15,
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamed(AboutUsScreen.namedRoute);
                  },
                ),
              ),
            ),
            Spacer(),
            WideButton(
              onPress: () {
                auth.signOut(context);
              },
              widget: ListTile(
                trailing: Icon(
                  Icons.logout,
                  color: kScaffoldColor,
                ),
                title: Text(
                  'Sign Out',
                  style: TextStyle(
                      color: kScaffoldColor, fontSize: getScreenWidth(20)),
                ),
              ),
            ),
            SizedBox(
              height: getScreenHeight(20),
            ),

            // Padding(
            //   padding: const EdgeInsets.all(15.0),
            //   child: Container(
            //     height: getScreenHeight(200),
            //     width: getScreenWidth(414),
            //     child: Column(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           Align(
            //             alignment: Alignment.center,
            //             child: CircleAvatar(
            //               radius: getScreenWidth(50),
            //               backgroundImage:
            //                   NetworkImage(auth.userModel.imageUrl),
            //             ),
            //           ),
            //           SizedBox(
            //             height: getScreenHeight(20),
            //           ),
            //           TitleText(text: auth.userModel.fullName),
            //         ]),
            //   ),
            // ),
            // Divider(
            //   indent: getScreenWidth(5),
            //   endIndent: getScreenWidth(5),
            //   thickness: getScreenHeight(2),
            //   height: getScreenHeight(1),
            // ),
            // SizedBox(
            //   height: getScreenHeight(30),
            // ),
            // Container(
            //   width: getScreenWidth(350),
            //   decoration: BoxDecoration(
            //       border: Border.all(color: kBorderColors),
            //       borderRadius: BorderRadius.circular(15)),
            //   child: ListTile(
            //     leading: Icon(Icons.phone),
            //     title: Text(auth.userModel.phoneNumber),
            //   ),
            // ),
            // SizedBox(
            //   height: getScreenHeight(20),
            // ),
            // Container(
            //   width: getScreenWidth(350),
            //   decoration: BoxDecoration(
            //       border: Border.all(color: kBorderColors),
            //       borderRadius: BorderRadius.circular(15)),
            //   child: ListTile(
            //     leading: Icon(Icons.email),
            //     title: Text(auth.userModel.email),
            //   ),
            // ),
            if (isGuest) ...[
              SizedBox(height: getScreenHeight(30)),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Icon(Icons.account_circle_outlined,
                        size: 50, color: kPrimaryColor),
                    SizedBox(height: 10),
                    Text(
                      'Sign in to access all features',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Create an account to save your orders, addresses, and preferences',
                      style: TextStyle(
                        fontSize: 12,
                        color: kGreyTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                    WideButton(
                      onPress: () {
                        Navigator.of(context).pushNamed('/sign_up');
                      },
                      widget: Text(
                        'Sign Up / Sign In',
                        style: TextStyle(
                          color: kScaffoldColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        )),
      ),
    );
  }
}
