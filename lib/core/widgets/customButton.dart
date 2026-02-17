import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key, required this.text, required this.color, required this.onPressed});

  final String text;
  final Color color;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2,
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(backgroundColor: WidgetStateProperty.all(color)),
        child: Text(text, style: TextStyle(fontSize: 25, color: Colors.black)),
      ),
    );
  }
}
