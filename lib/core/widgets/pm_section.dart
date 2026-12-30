import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_text.dart';
import '../theme/pm_theme.dart';

/// A small heading over a card, as in Settings.
class PmSection extends StatelessWidget {
  const PmSection({super.key, required this.title, this.trailing, required this.child});

  final String title;
  final String? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final style = PmText.labelSm.copyWith(color: context.pm.onSurfaceVariant);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(children: [
          Expanded(child: Semantics(header: true, child: Text(context.l10n.upper(title), style: style))),
          if (trailing != null) Text(trailing!, style: style),
        ]),
      ),
      child,
    ]);
  }
}

class PmCard extends StatelessWidget {
  const PmCard({super.key, this.low = false, this.padding = EdgeInsets.zero, required this.child});

  /// A list of rows with lines between them.
  PmCard.list({super.key, required List<Widget> children})
      : low = false,
        padding = EdgeInsets.zero,
        child = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, child) in children.indexed) ...[if (i > 0) const PmLine(), child],
        ]);

  /// On the slightly darker paper.
  final bool low;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: low ? c.surfaceLow : c.surface,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.lg),
      ),
      child: child,
    );
  }
}

class PmLine extends StatelessWidget {
  const PmLine({super.key});

  @override
  Widget build(BuildContext context) => Container(height: 1, color: context.pm.outlineVariant);
}
