import 'package:e_commerce/screens/Explore/explorepage.dart';
import 'package:e_commerce/screens/ItemsDetails/itemsDetails.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/OTP_screen.dart';
import 'package:e_commerce/screens/Shop_items_screen/ShopItems.dart';
import 'package:e_commerce/screens/SignUP/Phone_SignUp/sign_up.dart';
import 'package:e_commerce/screens/address%20screen/address_screen.dart';
import 'package:e_commerce/screens/cart_screen/cart_screen.dart';
import 'package:e_commerce/screens/create_profile/profile.dart';
import 'package:e_commerce/screens/help%20and%20about/about_us_screen.dart';
import 'package:e_commerce/screens/help%20and%20about/help_screen.dart';
import 'package:e_commerce/screens/onboarding/onboarding.dart';
import 'package:e_commerce/screens/orders_list/orders_list.dart';
import 'package:e_commerce/screens/orders_screen/order_completed/order_completed.dart';
import 'package:e_commerce/screens/orders_screen/order_failed/order_failed.dart';
import 'package:e_commerce/screens/orders_screen/orders_screen.dart';
import 'package:e_commerce/screens/orders_screen/widets/Googlemap.dart';
import 'package:e_commerce/screens/root/root_screen.dart';
import 'package:e_commerce/screens/shops_screen/shop.dart';
import 'package:e_commerce/screens/shop%20categories/shopsCatagories.dart';
import 'package:e_commerce/screens/user_profile/user_profile.dart';
import 'package:flutter/widgets.dart';

Map<String, WidgetBuilder> routes = {
  '/root': (ctx) => RootScreen(),
  SignUpScreen.namedRoute: (ctx) => SignUpScreen(),
  OTPScreen.namedRoute: (ctx) => OTPScreen(),
  ShopsScreen.namedRoute: (ctx) => ShopsScreen(),
  ShopItems.namedRoute: (ctx) => ShopItems(),
  CompleteUserProfile.namedRoute: (ctx) => CompleteUserProfile(),
  ShopCatagories.namedRoute: (ctx) => ShopCatagories(),
  ItemDetails.namedRoute: (ctx) => ItemDetails(),
  CartScreen.namedRoute: (ctx) => CartScreen(),
  OrdersScreen.namedRoute: (ctx) => OrdersScreen(),
  GoogleMapsAddress.namedRoute: (ctx) => GoogleMapsAddress(),
  ExplorePage.namedRoute: (ctx) => ExplorePage(),
  OnBoardingScreen.namedRoute: (ctx) => OnBoardingScreen(),
  UserProfile.namedRoute: (ctx) => UserProfile(),
  OrdersList.namedRoute: (ctx) => OrdersList(),
  OrderCompleted.namedRoute: (ctx) => OrderCompleted(),
  UserAddress.namedRoute: (ctx) => UserAddress(),
  HelpScreen.namedRoute: (ctx) => HelpScreen(),
  AboutUsScreen.namedRoute: (ctx) => AboutUsScreen(),
  OrderFailed.namedRoute: (ctx) => OrderFailed()
};
