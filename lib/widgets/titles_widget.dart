import 'package:flutter/material.dart';

import '../constants.dart';

class TitledWidget extends StatelessWidget {
  const TitledWidget({
    Key? key,
    required this.title,
    required this.widget,
    required this.isOnWhiteBackGround,
  }) : super(key: key);
  final String title;
  final Widget widget;
  final bool isOnWhiteBackGround;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 24,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [kPrimaryColor, Color(0xFF34D399)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 20,
                color: isOnWhiteBackGround ? kTextColor : Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        widget,
      ],
    );
  }
}
