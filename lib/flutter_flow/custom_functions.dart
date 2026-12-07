import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

DateTime data(
  DateTime? start,
  int durationofaccess,
) {
  // write a custom function to return a date 40 days older than the input date value
  return start!.subtract(Duration(days: -durationofaccess));
}

int? nextNumber(int? number) {
  var nextNumber = number! + 1;
  return nextNumber;
}

String jsonpathtostring(String? json) {
  return json.toString();
}

int? price(double? inPrice) {
  // the function returns a number without decimal places
  if (inPrice == null) {
    return null;
  } else {
    return inPrice.toInt();
  }
}

String? randomEmail(
  String? xx,
  int? yy,
) {
  // function returns xy@gmail.com, where “x” and “y” are incoming string and integer
  return '$xx$yy@gmail.com';
}
