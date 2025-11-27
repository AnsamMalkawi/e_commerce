import 'package:e_commerce/screens/shops_screen/widgets/shops_body.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/providers/shopProvider.dart';
import 'package:provider/provider.dart';

class ShopsScreen extends StatelessWidget {
  static const namedRoute = '/ShopsScreen';
  const ShopsScreen({Key? key}) : super(key: key);

  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => ShopProvider(),
        child: Scaffold(
          body: ShopsBody(),
        ));
  }
}
