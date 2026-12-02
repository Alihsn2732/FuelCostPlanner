import 'package:material_ui/material_ui.dart';
import 'home.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Fuel Cost Planner',
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}