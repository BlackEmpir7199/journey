import 'package:flutter/material.dart';
import 'package:journey/widgets/custom_filled_button.dart';

class CustomEmptySectionWithBtn extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;
  final IconData? icon;
  final double spacing;
  final MainAxisAlignment alignment;

  const CustomEmptySectionWithBtn({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
    this.icon,
    this.spacing = 16.0,
    this.alignment = MainAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: alignment,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (icon != null) Icon(icon, size: 48, color: Colors.grey),
        SizedBox(height: spacing),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: spacing / 2),
        Text(
          subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: spacing),
        customFilledButton(
          buttonText: buttonText,
          onPressedCallBack: onPressed,
        ),
      ],
    );
  }
}
