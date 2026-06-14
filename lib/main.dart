import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_local/taskati_app.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('taskBox');
  await Hive.openBox('doneBox');
  await Hive.openBox('userBox');

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const TaskatiApp(),
    ),
  );
}

class TaskatiApp extends StatelessWidget {
  const TaskatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), // ✅ الصفحة الحقيقية
    );
  }
}
