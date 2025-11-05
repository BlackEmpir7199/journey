import 'package:flutter/material.dart';

Widget customFilledButton({
  required String buttonText,
  TextStyle? buttonTextStyle,
  IconData? iconLeading,
  required void Function()? onPressedCallBack,
}) {
  return FilledButton(
    onPressed: onPressedCallBack,
    style: ButtonStyle(
      backgroundColor: WidgetStateColor.resolveWith((states) => Colors.black),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (iconLeading != null) Icon(iconLeading),
        Text(buttonText, style: buttonTextStyle),
      ],
    ),
  );
}
