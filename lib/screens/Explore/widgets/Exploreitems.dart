import 'package:e_commerce/providers/offer_provider.dart';
import 'package:e_commerce/screens/Explore/widgets/offer_list.dart';
import 'package:e_commerce/screens/Explore/widgets/ExploreHeader.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/titles_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExploreBody extends StatelessWidget {
  const ExploreBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => OffersProvider(),
      child: Scaffold(
        body: Container(
          child: Column(
            children: [
              ExploreHeader(),
              SizedBox(
                height: getScreenHeight(30),
              ),
              TitledWidget(
                  title: "Offers",
                  isOnWhiteBackGround: true,
                  widget: OffersList()),
            ],
          ),
        ),
      ),
    );
  }
}
