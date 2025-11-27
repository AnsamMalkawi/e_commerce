import 'package:e_commerce/sizeconfig.dart';
import 'package:flutter/material.dart';

class WideButton extends StatelessWidget {
  final Function onPress;
  final Widget widget;
  final bool isOutlined;
  final double? height;

  const WideButton({
    Key? key,
    required this.onPress,
    required this.widget,
    this.isOutlined = false,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ElevatedButton(
          onPressed: () {
            onPress();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: isOutlined
                ? Colors.transparent
                : Theme.of(context).primaryColor,
            foregroundColor:
                isOutlined ? Theme.of(context).primaryColor : Colors.white,
            side: isOutlined
                ? BorderSide(color: Theme.of(context).primaryColor)
                : null,
            fixedSize: Size(getScreenWidth(364), height ?? getScreenHeight(67)),
            elevation: isOutlined ? 0 : 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),
          child: widget),
    );
  }
}
