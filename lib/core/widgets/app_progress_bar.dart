import 'package:flutter/material.dart';

/// value بين 0 و1.
class AppProgressBar extends StatelessWidget {
  const new({required this.value, super.key});

  final double value;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    return Semantics(
      value: '${(clamped * 100).round()}%',
      child: LinearProgressIndicator(value: clamped),
    );
  }
}
