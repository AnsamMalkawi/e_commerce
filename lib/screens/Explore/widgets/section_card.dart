import 'package:e_commerce/constants.dart';
import 'package:e_commerce/models/section.dart';
import 'package:e_commerce/providers/genaral_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_commerce/screens/shops_screen/shop.dart';

class SectionCard extends StatelessWidget {
  final Section section;
  final Color colorid;
  const SectionCard({Key? key, required this.section, required this.colorid})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 60) / 2; // 60 = padding + gap

    return SizedBox(
      width: cardWidth,
      height: 110,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.read<GeneralProvider>().selectedSection = section;
            Navigator.of(context).pushNamed(ShopsScreen.namedRoute);
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorid,
                  colorid.withOpacity(0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: colorid.withOpacity(0.3),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Decorative circle
                Positioned(
                  top: -15,
                  right: -15,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.15),
                    ),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.all(6),
                        child: Image.asset(
                          'assets/images/${section.imageURL}',
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 6),
                      Flexible(
                        child: Text(
                          section.name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: kDarkTextColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            height: 1.2,
                          ),
                        ),
                      ),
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
