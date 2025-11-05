import 'package:flutter/material.dart';

Widget customFilledButton(IconData iconLeading, String buttonText) {
  return FilledButton(
    onPressed: () {},
    style: ButtonStyle(
      backgroundColor: WidgetStateColor.resolveWith((states) => Colors.black),
    ),
    child: Row(children: [Icon(iconLeading), Text(buttonText)]),
  );
}
