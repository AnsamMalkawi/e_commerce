import 'dart:async';
import 'package:e_commerce/constants.dart';
import 'package:flutter/material.dart';

class OtpTimer extends StatefulWidget {
  final Function toggle;
  const OtpTimer({Key? key, required this.toggle}) : super(key: key);

  @override
  _OtpTimerState createState() => _OtpTimerState();
}

class _OtpTimerState extends State<OtpTimer> {
  var interval = Duration(seconds: 1);
  int currentTime = 0;
  int endTime = 30;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    Timer.periodic(interval, (timer) {
      setState(() {
        currentTime = timer.tick;
      });
      if (timer.tick >= endTime) {
        timer.cancel();
        widget.toggle();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(
        Icons.timer,
        color: kPrimaryColor,
      ),
      SizedBox(
        width: 10,
      ),
      Text(
        currentTime.toString(),
        style: TextStyle(color: kPrimaryColor),
      ),
    ]));
  }
}
