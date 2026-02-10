import 'package:flutter/material.dart';

class Cell extends StatelessWidget {
  final String text;

  const Cell({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(8),
        alignment: Alignment.center,
        decoration: BoxDecoration(border: Border.all()),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
