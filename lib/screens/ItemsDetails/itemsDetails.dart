import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/models/items.dart';
import 'package:e_commerce/screens/cart_screen/cart_screen.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:e_commerce/widgets/WideButton.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemDetails extends StatefulWidget {
  static const namedRoute = '/items_details';
  @override
  _ItemDetailsState createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  @override
  Widget build(BuildContext context) {
    var item = ModalRoute.of(context)!.settings.arguments as Item;
    return Scaffold(
        appBar: AppBar(
          title: Text(item.name, style: Theme.of(context).textTheme.titleLarge),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: BackButton(color: Theme.of(context).iconTheme.color),
        ),
        body: Column(children: [
          Container(
            width: getScreenWidth(414),
            height: getScreenHeight(350),
            child: Stack(
              children: [
                Container(
                  width: getScreenWidth(414),
                  height: getScreenHeight(250),
                  decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.only(bottomRight: Radius.circular(30))),
                ),
                Positioned(
                    top: getScreenHeight(50),
                    right: getScreenWidth(30),
                    bottom: getScreenHeight(-30),
                    left: -20,
                    child: Container(
                      width: getScreenWidth(270),
                      height: getScreenHeight(150),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.network(
                          item.image,
                          width: getScreenWidth(250),
                          height: getScreenHeight(150),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ))
              ],
            ),
          ),
          Divider(
            color: kBlackColor,
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                      fontSize: getScreenWidth(22),
                      fontWeight: FontWeight.w700),
                ),
                Spacer(),
                Text('${item.price.toString()} JD',
                    style: TextStyle(
                        fontSize: getScreenWidth(22),
                        fontWeight: FontWeight.w700))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                item.itemDetails,
                textAlign: TextAlign.left,
              ),
            ),
          ),
          Spacer(),
          Consumer<Cart>(
            builder: (_, cart, __) => WideButton(
                onPress: () {
                  cart.addItemToCart(item: item);
                  final snackBar = SnackBar(
                      backgroundColor: kPrimaryColor,
                      content: const Text('Item Added to Cart'),
                      action: SnackBarAction(
                          textColor: kScaffoldColor,
                          label: 'view cart',
                          onPressed: () {
                            Navigator.of(context)
                                .pushNamed(CartScreen.namedRoute);
                          }));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                widget: Text(
                  'Add to Cart',
                  style: TextStyle(fontSize: getScreenWidth(22)),
                )),
          ),
          SizedBox(
            height: getScreenHeight(30),
          )
        ]));
  }
}
