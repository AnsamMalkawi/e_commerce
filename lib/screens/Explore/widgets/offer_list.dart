import 'package:e_commerce/constants.dart';
import 'package:e_commerce/providers/offer_provider.dart';
import 'package:e_commerce/screens/Explore/widgets/offercard.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OffersList extends StatefulWidget {
  const OffersList({
    Key? key,
  }) : super(key: key);

  @override
  _OffersListState createState() => _OffersListState();
}

class _OffersListState extends State<OffersList> {
  @override
  @override
  void initState() {
    super.initState();
    context.read<OffersProvider>().getoffers();
  }

  Widget build(BuildContext context) {
    var offers = context.watch<OffersProvider>();
    return Container(
      height: getScreenHeight(170),
      child: offers.offerResponse.status == Status.LOADING
          ? Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
              ),
            )
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 10),
              itemBuilder: (ctx, index) => OffersCard(
                offer: offers.offerResponse.data![index],
              ),
              separatorBuilder: (ctx, index) => SizedBox(width: 15),
              itemCount: offers.offerResponse.data!.length,
            ),
    );
  }
}
