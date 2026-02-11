import 'package:flutter/material.dart';

class customTextButton extends StatelessWidget {
  const customTextButton({super.key, required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2,
      child: TextButton(
        onPressed: () {},
        style: ButtonStyle(backgroundColor: WidgetStateProperty.all(color)),
        child: Text(text, style: TextStyle(fontSize: 25, color: Colors.black)),
      ),
    );
  }
}
