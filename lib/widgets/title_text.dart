import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  final String text;
  final Color selectedColor;

  const TitleText({Key? key, required this.text, required this.selectedColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: selectedColor,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}
