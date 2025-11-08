import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // -------------------------------------------------
  // 🟣 Headline Styles — for section headers / titles
  // -------------------------------------------------
  TextStyle get headline25SemiBoldPoppins => TextStyle(
        fontSize: 25.fSize,
        fontWeight: FontWeight.w600,
        fontFamily: 'Poppins',
        color: appTheme.indigo_900 ?? appTheme.color6A223A,
      );

  // -------------------------------------------------
  // 🟢 Title Styles — for subheaders / form labels
  // -------------------------------------------------
  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title18SemiBold => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w600,
      );

  TextStyle get title17MediumPoppins => TextStyle(
        fontSize: 17.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
      );

  TextStyle get title16MediumPoppins => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
        color: appTheme.gray_900 ?? appTheme.color1F221F,
      );

  // -------------------------------------------------
  // 🔵 Body Styles — standard text and descriptions
  // -------------------------------------------------
  TextStyle get body15RegularMontserrat => TextStyle(
        fontSize: 15.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Montserrat',
        color: appTheme.indigo_900_01,
      );

  TextStyle get body15BoldPoppins => TextStyle(
        fontSize: 15.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Poppins',
        color: appTheme.indigo_900,
      );

  TextStyle get body14MediumPoppins => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
        color: appTheme.colorCC221F,
      );

  TextStyle get body14RegularPoppins => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
        color: appTheme.color7F1D43,
      );

  TextStyle get body13MediumPoppins => TextStyle(
        fontSize: 13.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
        color: appTheme.color1F221F,
      );

  TextStyle get body12LightPoppins => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w300,
        fontFamily: 'Poppins',
        color: appTheme.gray_900,
      );

  TextStyle get body12RegularPoppins => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
        color: appTheme.color99221F,
      );

  TextStyle get body12MediumPoppins => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
      );

  // -------------------------------------------------
  // 🟡 Miscellaneous Text Styles — no fixed size
  // -------------------------------------------------
  TextStyle get bodyTextPoppins => const TextStyle(
        fontFamily: 'Poppins',
      );

  TextStyle get bodyTextInter => const TextStyle(
        fontFamily: 'Inter',
      );

  TextStyle get textStyle10 => const TextStyle();
}
