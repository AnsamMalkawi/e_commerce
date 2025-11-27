import 'package:e_commerce/providers/user_address_provider.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserAddress extends StatefulWidget {
  static const namedRoute = '/user_address';
  const UserAddress({Key? key}) : super(key: key);

  @override
  _UserAddressState createState() => _UserAddressState();
}

class _UserAddressState extends State<UserAddress> {
  @override
  void initState() {
    super.initState();
    context.read<UserAdreessProvider>().getAddress();
  }

  @override
  Widget build(BuildContext context) {
    var address = context.watch<UserAdreessProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Addresses'),
      ),
      body: address.addressResponse.status == Status.LOADING
          ? Center(
              child: CircularProgressIndicator(),
            )
          : address.addressResponse.data!.isEmpty
              ? Center(
                  child: Text('you didn`t add any address yet.'),
                )
              : Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ListView.builder(
                    itemCount: address.addressResponse.data!.length,
                    itemBuilder: (ctx, index) => ListTile(
                      leading: Icon(Icons.location_city_rounded),
                      title: Text(
                        address.addressResponse.data![index].fullAddress,
                        style: TextStyle(fontSize: getScreenWidth(18)),
                      ),
                    ),
                  ),
                ),
    );
  }
}
