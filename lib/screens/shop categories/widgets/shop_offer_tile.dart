import 'package:flutter/material.dart';

class ShopOffers extends StatelessWidget {
  final int index;

  const ShopOffers({
    Key? key,
    this.index = 0,
  }) : super(key: key);

  static const List<Map<String, dynamic>> _offers = [
    {
      'title': '20% OFF',
      'subtitle': 'On first order',
      'icon': Icons.local_offer_rounded,
      'gradient': [Color(0xFFFF6B6B), Color(0xFFFF8E8E)],
    },
    {
      'title': 'Free Delivery',
      'subtitle': 'Orders over \$50',
      'icon': Icons.local_shipping_rounded,
      'gradient': [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    },
    {
      'title': 'Buy 2 Get 1',
      'subtitle': 'Selected items',
      'icon': Icons.card_giftcard_rounded,
      'gradient': [Color(0xFF667EEA), Color(0xFF764BA2)],
    },
    {
      'title': '15% Cashback',
      'subtitle': 'Use wallet',
      'icon': Icons.account_balance_wallet_rounded,
      'gradient': [Color(0xFF11998E), Color(0xFF38EF7D)],
    },
    {
      'title': 'Flash Sale',
      'subtitle': 'Ends in 2 hours',
      'icon': Icons.flash_on_rounded,
      'gradient': [Color(0xFFF093FB), Color(0xFFF5576C)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final offer = _offers[index % _offers.length];

    return Container(
      width: screenWidth * 0.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: offer['gradient'] as List<Color>,
        ),
        boxShadow: [
          BoxShadow(
            color: (offer['gradient'] as List<Color>)[0].withOpacity(0.4),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.15),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: -40,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    offer['icon'] as IconData,
                    size: 32,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        offer['title'] as String,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        offer['subtitle'] as String,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Claim',
                    style: TextStyle(
                      color: (offer['gradient'] as List<Color>)[0],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
