import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

var formText=GoogleFonts.libreCaslonText(fontSize: 18,fontWeight: FontWeight.bold);
var AppHeadingText=GoogleFonts.libreCaslonText(fontSize: 40,fontWeight: FontWeight.bold);
var BookingHeadingText=GoogleFonts.libreCaslonText(fontSize: 30,fontWeight: FontWeight.bold);
//     {
// FontWeight.w100: 'Thin',
// FontWeight.w200: 'ExtraLight',
// FontWeight.w300: 'Light',
// FontWeight.w400: 'Regular',
// FontWeight.w500: 'Medium',
// FontWeight.w600: 'SemiBold',
// FontWeight.w700: 'Bold',
// FontWeight.w800: 'ExtraBold',
// FontWeight.w900: 'Black',
// }
var sBody=BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [
      Colors.white,
      Color(0xff8cabde),
      Color(0xff113f8a),
      Color(0xff031b41),
    ],
  ),
);
var containerWhite=BoxDecoration(
    color: Color(0xffC8C8D3),
    borderRadius:  BorderRadius.only(bottomRight: Radius.circular(70)));