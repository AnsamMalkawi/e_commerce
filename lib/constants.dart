import 'package:flutter/material.dart';

const kPrimaryColor = Color(0xFF10B981);
const kShadowColor = Color(0xFFE0E0E0);
const kBlackColor = Color(0xFF2D3436);
const kGreyTextColor = Color(0xFF636E72);
const kTextColor = Color(0xFF2D3436);
const kSecondaryColor = Color(0xFFFF6B6B);
const kScaffoldColor = Color(0xFFF8F9FA);
const kDarkTextColor = Color(0xFF2D3436);
const kLightTextColor = Color(0xFFFFFFFF);
const kSpecialRequestColor = Color(0xFFF7F7F7);
const kSeconderyHintColor = Color(0xFF8F9BB3);
const kBorderColors = Color(0xFFE2E2E2);
const kAnimationDuration = Duration(milliseconds: 200);
const kBaseURL = 'https://localhost:5001/api';
const kImagesURL = 'https://localhost:5001';
const List<String> kColorPallet = [
  "0xFF10B981",
  "0xFF34D399",
  "0xFF6EE7B7",
  "0xFF059669",
  "0xFF047857",
  "0xFFFF6B6B",
  "0xFFFF8787",
  "0xFFFA5252",
  "0xFFE03131",
];

const double kSmallPadding = 10.0;
const double kDefaultPadding = 20.0;
const double kLargePadding = 30.0;
const double kBorderRadius = 12.0;
const double kExtraLargeBorderRadius = 30.0;
const Color kTextLightColor = Color(0xFFACACAC);

const LinearGradient kPrimaryGradient = LinearGradient(
  colors: [Color(0xFF10B981), Color(0xFF34D399)],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

const BoxShadow kButtonShadow = BoxShadow(
  color: Color(0x4010B981),
  offset: Offset(0, 5),
  blurRadius: 10,
);

const BoxShadow kTopShadow = BoxShadow(
  color: Colors.black12,
  offset: Offset(0, -5),
  blurRadius: 10,
);
