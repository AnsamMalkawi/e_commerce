import 'package:e_commerce/providers/sectionsProvider.dart';
import 'package:e_commerce/screens/Explore/widgets/section_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';

class SectionsList extends StatefulWidget {
  const SectionsList({Key? key}) : super(key: key);

  @override
  _SectionsListState createState() => _SectionsListState();
}

class _SectionsListState extends State<SectionsList> {
  @override
  Widget build(BuildContext context) {
    var sections = context.watch<SectionsProvider>();
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SectionCard(
                section: sections.sectionResponse.data![0],
                colorid: Color(int.parse(kColorPallet[0])),
              ),
              SectionCard(
                section: sections.sectionResponse.data![1],
                colorid: Color(int.parse(kColorPallet[1])),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SectionCard(
                section: sections.sectionResponse.data![2],
                colorid: Color(int.parse(kColorPallet[2])),
              ),
              SectionCard(
                section: sections.sectionResponse.data![3],
                colorid: Color(int.parse(kColorPallet[5])),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SectionCard(
                section: sections.sectionResponse.data![4],
                colorid: Color(int.parse(kColorPallet[6])),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
