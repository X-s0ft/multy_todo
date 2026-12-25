import 'dart:io';

import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/global/hive_box.dart';
import 'package:multy_todo/res/database/todohive.dart';
import 'package:window_manager/window_manager.dart';

import './res/widgets/main_widg.dart';

void main() async {
  if (Platform.isWindows) {
    final window = WindowManager.instance.getCurrent()!;
    window.title = 'TODO';
    window.setSize(const Size(800, 700).toNative(), false);
    window.minimumSize = const Size(500, 800).toNative();
    window.maximumSize = const Size(1000, 1000).toNative();
    window.center;
    window.show();
  }

  await Hive.initFlutter();
  Hive.registerAdapter(TodohiveAdapter());

  hiveBox = await Hive.openBox<Todohive>('todoBox');
  runApp(const MainWidget());
}
