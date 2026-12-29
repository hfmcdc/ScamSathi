import 'package:flutter/material.dart';

import 'core/app_shell.dart';
import 'core/theme.dart';

void main() => runApp(const ScamSathiApp());

class ScamSathiApp extends StatelessWidget {
  const ScamSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScamSathi',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const AppShell(),
    );
  }
}
