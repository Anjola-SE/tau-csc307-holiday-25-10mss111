import 'package:material_ui/material_ui.dart';

import 'screens/converter_tab.dart';

void main() {
  runApp(const StudyToolsApp());
}

class StudyToolsApp extends StatelessWidget {
  const StudyToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Tools',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2B4C9B)),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Study Tools')),
        body: const ConverterTab(),
      ),
    );
  }
}
