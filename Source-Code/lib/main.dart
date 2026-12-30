import 'package:material_ui/material_ui.dart';

import 'screens/app_shell.dart';

void main() {
  runApp(const DogParksNearApp());
}

class DogParksNearApp extends StatelessWidget {
  const DogParksNearApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DogParksNear',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const AppShell(),
    );
  }
}
