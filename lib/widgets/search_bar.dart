import 'package:flutter/material.dart';

import '../sizeconfig.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: getScreenWidth(30)),
        width: getScreenWidth(350),
        height: getScreenHeight(60),
        child: TextField(
            decoration: InputDecoration(
          filled: true,
          fillColor: Theme.of(context).cardColor,
          hintText: "Search",
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).hintColor,
                fontSize: getScreenWidth(18),
              ),
          suffixIcon: IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Theme.of(context).primaryColor),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Theme.of(context).primaryColor),
          ),
        )));
  }
}
