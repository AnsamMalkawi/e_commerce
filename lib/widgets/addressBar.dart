import 'package:flutter/material.dart';

import '../constants.dart';

class AddressBar extends StatefulWidget {
  const AddressBar({Key? key, required this.isOnWhiteBackground})
      : super(key: key);

  final bool isOnWhiteBackground;

  @override
  _AddressBarState createState() => _AddressBarState();
}

class _AddressBarState extends State<AddressBar> {
  @override
  @override
  void initState() {
    super.initState();
    //context.read<UserAdreessProvider>().getAddress();
  }

  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: widget.isOnWhiteBackground
            ? Colors.white
            : Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on,
            color: kPrimaryColor,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Delivering to",
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Current Location",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: kTextColor,
            size: 20,
          ),
        ],
      ),
    );
  }
}
