import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/screens/orders_list/orders_list.dart';
import 'package:e_commerce/screens/user_profile/user_profile.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/body_text.dart';
import 'package:e_commerce/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    var auth = context.watch<AuthPhoneProvider>();
    return Drawer(
      child: Container(
        color: kScaffoldColor,
        child: SafeArea(
          child: Column(
            children: [
              CircleAvatar(
                radius: getScreenWidth(40),
                backgroundImage: NetworkImage(auth.userModel!.imageUrl),
              ),
              SizedBox(height: getScreenHeight(30)),
              TitleText(
                text: '${auth.userModel?.fullName}',
                selectedColor: kDarkTextColor,
              ),
              Divider(
                thickness: getScreenHeight(1.5),
                endIndent: getScreenWidth(10),
                indent: getScreenWidth(10),
              ),
              ListTile(
                onTap: () {
                  Navigator.of(context).pushNamed(UserProfile.namedRoute);
                },
                leading: Icon(Icons.person),
                title: BodyText(
                  text: 'Profile',
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.of(context).pushNamed(OrdersList.namedRoute);
                },
                leading: Icon(Icons.featured_play_list),
                title: BodyText(
                  text: 'Orders',
                ),
              ),
              Spacer(),
              Divider(
                thickness: getScreenHeight(1.5),
                endIndent: getScreenWidth(10),
                indent: getScreenWidth(10),
              ),
              ListTile(
                onTap: () {
                  auth.signOut(context);
                },
                leading: Icon(Icons.logout),
                title: BodyText(
                  text: 'Sign out',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
