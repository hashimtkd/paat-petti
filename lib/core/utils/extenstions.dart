import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension TextStylesExtention on TextStyle {
  TextStyle get bold => copyWith(fontWeight: fontWeight ?? FontWeight.bold);
  TextStyle get medium => copyWith(fontWeight: fontWeight ?? FontWeight.w500);
  TextStyle size(double value) => copyWith(fontSize: fontSize ?? value);
}

extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }

  String get removeWhiteSpaces {
    if (isEmpty) return this;
    return replaceAll(" ", "");
  }
}

extension dateFormate on DateTime {
  String get formateDate {
    return DateFormat("dd/MMM/yyyy").format(this);
  }
}
