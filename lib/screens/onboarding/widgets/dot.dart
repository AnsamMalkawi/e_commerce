import 'package:e_commerce/constants.dart';
import 'package:flutter/material.dart';

class Dot extends StatelessWidget {
  final bool isSelected;
  const Dot({Key? key, required this.isSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        duration: kAnimationDuration,
        margin: EdgeInsets.all(2),
        width: isSelected ? 20 : 10,
        height: 10,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isSelected ? kPrimaryColor : kSecondaryColor),
      ),
    );
  }
}
