import "package:flutter/material.dart";

class CustomText extends StatelessWidget {
  final String text;
  final double? size;
  final FontWeight? weight;
  final Color? color;

  const CustomText({
    super.key,
    required this.text,
    this.size,
    this.weight = FontWeight.normal,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textScaler: const TextScaler.linear(1.0),
      style: TextStyle(
        fontSize: size ?? 16,
        color: color,
        fontWeight: weight,
      ),
    );
  }
}
