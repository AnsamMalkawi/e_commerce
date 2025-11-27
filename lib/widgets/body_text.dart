import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';

class BodyText extends StatelessWidget {
  final String text;
  const BodyText({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: getScreenWidth(18),
            fontWeight: FontWeight.w700,
          ),
    );
  }
}
