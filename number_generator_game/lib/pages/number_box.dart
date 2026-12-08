import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';


class NumberBox extends StatelessWidget {
  final int value;
  final VoidCallback onTap;

  const new({super.key, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {

    return ElevatedButton(

      onPressed: onTap,

      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
        fixedSize: const Size(120, 150),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: const BorderSide(color: Colors.indigo, width: 2),
        ),
      ),

      child: Text(
        "$value",
        style: const TextStyle(fontSize: 38),
      ),
    );
  }
}