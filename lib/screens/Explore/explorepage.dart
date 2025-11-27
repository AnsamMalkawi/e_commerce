import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/auth_provider_phone.dart';
import 'package:e_commerce/providers/offer_provider.dart';
import 'package:e_commerce/providers/sectionsProvider.dart';
import 'package:e_commerce/screens/Explore/widgets/ExploreHeader.dart';
import 'package:e_commerce/screens/Explore/widgets/offer_list.dart';
import 'package:e_commerce/screens/Explore/widgets/sections_list.dart';
import 'package:e_commerce/screens/drawer/my_drawer.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/titles_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExplorePage extends StatefulWidget {
  static const namedRoute = '/explore_screen';
  const ExplorePage({Key? key}) : super(key: key);

  @override
  _ExplorePageState createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthPhoneProvider>();
    context.read<SectionsProvider>().getSections();
  }

  @override
  Widget build(BuildContext context) {
    var section = context.watch<SectionsProvider>();
    SizeConfig(context);
    return ChangeNotifierProvider(
      create: (ctx) => OffersProvider(),
      child: Scaffold(
        drawer: MyDrawer(),
        backgroundColor: Colors.grey[50],
        body: section.sectionResponse.status == Status.LOADING
            ? Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
                ),
              )
            : Container(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExploreHeader(),
                      SizedBox(height: 35),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitledWidget(
                              title: "✨ Special Offers",
                              isOnWhiteBackGround: true,
                              widget: OffersList(),
                            ),
                            SizedBox(height: 40),
                            TitledWidget(
                              title: "🛍️ Shop by Category",
                              isOnWhiteBackGround: true,
                              widget: SectionsList(),
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
