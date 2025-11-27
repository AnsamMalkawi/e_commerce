import 'package:e_commerce/models/cart_item.dart';
import 'package:e_commerce/providers/location_ptovidr.dart';
import 'package:e_commerce/providers/orders_provider.dart';
import 'package:e_commerce/screens/orders_screen/order_completed/order_completed.dart';
import 'package:e_commerce/screens/orders_screen/order_failed/order_failed.dart';
import 'package:e_commerce/services/groceriesResponces.dart';
import 'package:provider/provider.dart';
import 'package:e_commerce/screens/orders_screen/widets/Googlemap.dart';
import 'package:e_commerce/screens/orders_screen/widets/expandable_list.dart';
import 'package:flutter/material.dart';
import '../../../constants.dart';

class OrderBody extends StatefulWidget {
  const OrderBody({Key? key}) : super(key: key);

  @override
  _OrderBodyState createState() => _OrderBodyState();
}

class _OrderBodyState extends State<OrderBody> {
  late TimeOfDay time;
  String selectedDeliveyTime = TimeOfDay.now().toString();
  int selectedPaymentIndex = 0;

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'icon': Icons.money_rounded,
      'title': 'Cash on Delivery',
      'subtitle': 'Pay when you receive'
    },
    {
      'icon': Icons.credit_card_rounded,
      'title': 'Credit Card',
      'subtitle': 'Visa, Mastercard'
    },
    {
      'icon': Icons.account_balance_wallet_rounded,
      'title': 'Wallet',
      'subtitle': 'Pay with balance'
    },
  ];

  @override
  void initState() {
    super.initState();
    time = TimeOfDay.now();
  }

  Future pickTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: time,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: kPrimaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime == null) return;

    setState(() {
      time = pickedTime;
    });
  }

  String getTime() {
    final selectedHour = time.hour.toString().padLeft(2, '0');
    final min = time.minute.toString().padLeft(2, '0');

    selectedDeliveyTime = '$selectedHour:$min';

    return selectedDeliveyTime;
  }

  @override
  Widget build(BuildContext context) {
    var cart = context.read<Cart>();

    return ChangeNotifierProvider(
      create: (ctx) => LocationProvider(),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Delivery Time Section
                  _buildSectionCard(
                    icon: Icons.access_time_rounded,
                    iconColor: Colors.orange,
                    title: 'Delivery Time',
                    child: InkWell(
                      onTap: () => pickTime(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.schedule_rounded,
                                color: Colors.orange,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    time == TimeOfDay.now()
                                        ? 'Select delivery time'
                                        : getTime(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: kDarkTextColor,
                                    ),
                                  ),
                                  Text(
                                    'Tap to change',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: Colors.grey[400],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),

                  // Delivery Location Section
                  _buildSectionCard(
                    icon: Icons.location_on_rounded,
                    iconColor: Colors.red,
                    title: 'Delivery Address',
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(GoogleMapsAddress.namedRoute);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.add_location_alt_rounded,
                                color: Colors.red,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Add delivery location',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: kDarkTextColor,
                                    ),
                                  ),
                                  Text(
                                    'Select on map',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: Colors.grey[400],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),

                  // Payment Method Section
                  _buildSectionCard(
                    icon: Icons.payment_rounded,
                    iconColor: Colors.blue,
                    title: 'Payment Method',
                    child: Column(
                      children: List.generate(
                        paymentMethods.length,
                        (index) => Padding(
                          padding: EdgeInsets.only(
                            bottom: index < paymentMethods.length - 1 ? 8 : 0,
                          ),
                          child: _buildPaymentOption(
                            icon: paymentMethods[index]['icon'],
                            title: paymentMethods[index]['title'],
                            subtitle: paymentMethods[index]['subtitle'],
                            isSelected: selectedPaymentIndex == index,
                            onTap: () {
                              setState(() {
                                selectedPaymentIndex = index;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),

                  // Order Items Section
                  ExpandableIemList(),
                ],
              ),
            ),
          ),

          // Bottom Section
          _buildBottomSection(context, cart),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: kDarkTextColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor.withOpacity(0.05) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? kPrimaryColor : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? kPrimaryColor.withOpacity(0.1)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? kPrimaryColor : Colors.grey[600],
                size: 20,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: kDarkTextColor,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? kPrimaryColor : Colors.grey[300]!,
                  width: 2,
                ),
                color: isSelected ? kPrimaryColor : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context, Cart cart) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    color: kDarkTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${cart.totalAmount.toStringAsFixed(2)} JOD',
                  style: TextStyle(
                    color: kPrimaryColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Consumer<OrdersProvider>(
              builder: (_, order, __) {
                return SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () async {
                      order
                          .addOrder(
                              total: cart.totalAmount,
                              deliveryTime: selectedDeliveyTime)
                          .then((value) =>
                              order.ordersResponse.status == Status.COMPLETED
                                  ? Navigator.of(context)
                                      .pushNamed(OrderCompleted.namedRoute)
                                  : Navigator.of(context)
                                      .pushNamed(OrderFailed.namedRoute));

                      cart.emptyCart();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Place Order',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
