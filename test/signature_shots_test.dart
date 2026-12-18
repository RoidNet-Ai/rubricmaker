import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rubricmaker/app.dart';
import 'package:rubricmaker/data/store.dart';

Future<void> _loadFonts() async {
  final en = FontLoader('Noto Sans')
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Bold.ttf'));
  await en.load();
  final ar = FontLoader('Almarai')
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Bold.ttf'));
  await ar.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

const _seed = [
  {
    "id": "1",
    "criterion": "Thesis and argument",
    "task": "Persuasive essay",
    "weight": 30,
    "level": 4,
    "band1": "No clear position stated",
    "band4": "Position stated and sustained with evidence",
    "date": "2026-12-19",
    "published": true,
    "notes": ""
  },
  {
    "id": "2",
    "criterion": "Use of evidence",
    "task": "Persuasive essay",
    "weight": 30,
    "level": 3,
    "band1": "No sources used",
    "band4": "Sources chosen and quoted accurately",
    "date": "2026-12-19",
    "published": true,
    "notes": ""
  },
  {
    "id": "3",
    "criterion": "Organisation",
    "task": "Persuasive essay",
    "weight": 20,
    "level": 3,
    "band1": "No paragraphing",
    "band4": "Paragraphs build the argument step by step",
    "date": "2026-12-19",
    "published": false,
    "notes": ""
  },
  {
    "id": "4",
    "criterion": "Language and grammar",
    "task": "Persuasive essay",
    "weight": 20,
    "level": 4,
    "band1": "Frequent errors block meaning",
    "band4": "Accurate, varied sentences",
    "date": "2026-12-19",
    "published": false,
    "notes": ""
  }
];

void main() {
  testWidgets('home screen with the signature surface', (tester) async {
    debugDisableShadows = false;
    await _loadFonts();
    SharedPreferences.setMockInitialValues({'records': jsonEncode(_seed)});
    final controller = await AppController.load();
    tester.view.physicalSize = const Size(1170, 4800);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(RoidApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/signature.png'));
    debugDisableShadows = true;
  });
}
