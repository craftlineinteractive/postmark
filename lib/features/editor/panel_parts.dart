import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../l10n/l10n.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../stamp/stamp_design.dart';
import 'editor_palette.dart';

/// What every tool panel takes.
abstract class ToolPanel extends StatelessWidget {
  const ToolPanel(this.design, this.onChanged, this.onLocked, {super.key, required this.premium});

  final StampDesign design;
  final ValueChanged<StampDesign> onChanged;

  /// Asked before [onChanged] for a premium item the user does not have. Says
  /// whether they have it now.
  final Future<bool> Function() onLocked;
  final bool premium;

  Future<void> apply(StampDesign next, {bool locked = false}) async {
    if (!locked || premium || await onLocked()) onChanged(next);
  }
}

/// A panel's small heading, a note or action beside it, and its controls.
class PanelLayout extends StatelessWidget {
  const PanelLayout({super.key, required this.title, this.note, this.action, required this.children});

  final String title;
  final String? note;
  final Widget? action;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 10, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(spacing: 8, children: [
          Expanded(child: Text(context.l10n.upper(title), style: PmText.labelTiny.copyWith(color: e.textMuted))),
          action ?? Text(note!, style: PmText.bodyTiny.copyWith(color: e.textMuted)),
        ]),
      ),
      ...children,
    ]);
  }
}

class PanelLink extends StatelessWidget {
  const PanelLink(this.text, {super.key, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => PmPressable(
        onTap: onTap,
        child: Text(text, style: PmText.bodyTiny.copyWith(color: EditorPalette.of(context).accent)),
      );
}

/// A row that scrolls sideways when it does not fit.
class PanelRow extends StatelessWidget {
  const PanelRow({super.key, this.gap = 8, required this.children});

  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(spacing: gap, children: children),
      );
}

/// A choice in a panel. [locked] adds the premium crown.
class PanelOption extends StatelessWidget {
  const PanelOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.locked = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    this.style,
  });

  final String label;
  final bool selected, locked;
  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    return PmPressable(
      onTap: onTap,
      selected: selected,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: selected ? e.selected : e.panel,
          border: Border.all(color: selected ? e.accent : e.border),
          borderRadius: BorderRadius.circular(PmRadius.md),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          if (locked) Icon(Symbols.workspace_premium, size: 12, color: e.accent),
          Text(label, style: (style ?? PmText.bodyTiny).copyWith(color: selected ? e.accent : e.text)),
        ]),
      ),
    );
  }
}
