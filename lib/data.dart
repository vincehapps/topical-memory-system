import 'dart:convert';

import 'package:flutter/services.dart';

import 'models.dart';

late TmsData appData;

Future<void> loadTmsData() async {
  final raw = await rootBundle.loadString('assets/data/tms.json');
  appData = TmsData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}
