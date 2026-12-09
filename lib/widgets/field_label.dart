import 'package:flutter/material.dart';


class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 19,
        ),
      ),
    );
  }
}