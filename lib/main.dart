import 'package:e_commerce/core/theme/theme.dart';
import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/providers/authProvder.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/providers/orders_provider.dart';
import 'package:e_commerce/providers/genaral_Provider.dart';
import 'package:e_commerce/providers/item_provider.dart';
import 'package:e_commerce/providers/sectionsProvider.dart';
import 'package:e_commerce/providers/user_address_provider.dart';
import 'package:e_commerce/providers/users_provider.dart';
import 'package:e_commerce/routes.dart';
import 'package:e_commerce/firebase_options.dart';
import 'package:e_commerce/screens/onboarding/onboarding.dart';
import 'package:e_commerce/screens/root/root_screen.dart';
import 'package:e_commerce/screens/splash_screen/splash_screen.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark),
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    ChangeNotifierProvider.value(
      value: AuthPhoneProvider.initialize(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthPhoneProvider>();
    // Get user ID or use 'guest' as default
    final userId = auth.userModel?.id ?? 'guest';

    return MultiProvider(
      //multiprovider takes a provider's argument, which is a list of providers.
      providers: [
        ChangeNotifierProvider(
          create: (ctx) => OrdersProvider(userId),
        ),
        ChangeNotifierProvider(create: (_) => UsersProvider()),
        ChangeNotifierProvider(create: (_) => Cart()),
        ChangeNotifierProvider(create: (_) => AuthProviders()),
        ChangeNotifierProvider(create: (_) => ItemsProvider()),
        ChangeNotifierProvider(create: (_) => SectionsProvider()),
        ChangeNotifierProvider(
            create: (_) => UserAdreessProvider(userId: userId)),
        Provider(
          create: (_) => GeneralProvider(),
        )
      ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: routes,
          theme: AppTheme.lightTheme(context),
          home: ScreenControllerr()),
    );
  }
}

class ScreenControllerr extends StatelessWidget {
  const ScreenControllerr({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig(context);
    final auth = context.watch<AuthPhoneProvider>();
    if (auth.status == LogInStatus.Uninitialized) {
      return SplashScreen();
    } else {
      if (auth.isLoggedin) {
        return RootScreen();
      } else {
        return OnBoardingScreen();
      }
    }
  }
}
