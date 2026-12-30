import 'package:flutter/widgets.dart';

/// Keeps artwork as it was drawn, also in languages that read right to left.
class LeftToRight extends StatelessWidget {
  const LeftToRight({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.ltr, child: child);
}
