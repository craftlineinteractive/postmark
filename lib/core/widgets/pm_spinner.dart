import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class PmSpinner extends StatefulWidget {
  const PmSpinner({super.key, this.size = 18, required this.color});

  final double size;
  final Color color;

  @override
  State<PmSpinner> createState() => _PmSpinnerState();
}

class _PmSpinnerState extends State<PmSpinner> with SingleTickerProviderStateMixin {
  late final _turns = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat();

  @override
  void dispose() {
    _turns.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
        turns: _turns,
        child: Icon(Symbols.progress_activity, size: widget.size, color: widget.color),
      );
}
