import 'package:material_ui/material_ui.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const MyTextField({required this.controller, required this.hint, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.0,
      height: 50.0,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 18.0),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hint,
        ),
      ),
    );
  }
}