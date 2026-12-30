import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_shadows.dart';
import '../theme/pm_text.dart';
import '../theme/pm_theme.dart';
import 'pm_pressable.dart';

/// A small menu that opens under its button, lined up with the button's right
/// edge.
class PmMenuAnchor extends StatelessWidget {
  const PmMenuAnchor({super.key, required this.width, required this.items, required this.button});

  final double width;
  final List<Widget> Function(VoidCallback close) items;
  final Widget Function(VoidCallback toggle) button;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final menu = MenuController();
    return MenuAnchor(
      controller: menu,
      clipBehavior: Clip.none,
      alignmentOffset: Offset(-width, 4),
      style: const MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        elevation: WidgetStatePropertyAll(0),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
      ),
      menuChildren: [
        Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.md),
            boxShadow: PmShadows.lg,
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: items(menu.close)),
        ),
      ],
      child: button(() => menu.isOpen ? menu.close() : menu.open()),
    );
  }
}

/// A line with an icon in a [PmMenuAnchor].
class PmMenuItem extends StatelessWidget {
  const PmMenuItem({super.key, required this.icon, required this.label, required this.onTap, this.danger = false});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: 1,
      expandTarget: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(spacing: 10, children: [
          Icon(icon, size: 16, color: danger ? c.error : c.onSurfaceVariant),
          Expanded(
            child: Text(
              label,
              style: PmText.bodyMd.copyWith(
                fontSize: 14,
                height: 20 / 14,
                color: danger ? c.error : c.onSurface,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class PmMenuDivider extends StatelessWidget {
  const PmMenuDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(
        height: 1,
        margin: const EdgeInsets.symmetric(vertical: 4),
        color: context.pm.outlineVariant,
      );
}

/// Shows the current order and opens the menu of orders.
class PmSortButton<T> extends StatelessWidget {
  const PmSortButton({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    required this.hint,
    this.small = false,
  });

  /// Value, name in the menu, name on the button.
  final List<(T, String, String)> options;
  final T value;
  final ValueChanged<T> onChanged;
  final String hint;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final text = PmText.labelSm.copyWith(color: c.onSurface);
    return PmMenuAnchor(
      width: small ? 144 : 176,
      items: (close) => [
        for (final (option, name, _) in options)
          PmPressable(
            onTap: () {
              close();
              onChanged(option);
            },
            scale: 1,
            selected: option == value,
            expandTarget: false,
            child: Container(
              color: option == value ? c.accentBlush.withValues(alpha: .5) : null,
              padding: EdgeInsets.symmetric(horizontal: small ? 12 : 14, vertical: small ? 6 : 8),
              constraints: BoxConstraints(minHeight: small ? 27 : 32),
              child: Row(children: [
                Expanded(child: Text(name, style: option == value ? text.copyWith(color: c.primary) : text)),
                if (option == value) Icon(Symbols.check, size: small ? 14 : 16, color: c.primary),
              ]),
            ),
          ),
      ],
      button: (toggle) => PmPressable(
        onTap: toggle,
        scale: .95,
        child: Semantics(
          hint: hint,
          child: Container(
            height: small ? 32 : 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
              Icon(Symbols.sort, size: small ? 16 : 18, color: c.onSurfaceVariant),
              Text(options.firstWhere((o) => o.$1 == value).$3, style: text),
            ]),
          ),
        ),
      ),
    );
  }
}

/// The ways to look at albums and stamps.
enum PmView { book, grid, list }

class PmViewSwitch extends StatelessWidget {
  const PmViewSwitch({
    super.key,
    required this.views,
    required this.value,
    required this.onChanged,
    this.small = false,
  });

  final List<PmView> views;
  final PmView value;
  final ValueChanged<PmView> onChanged;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      height: small ? 32 : 40,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        for (final (view, (icon, label)) in [
          for (final view in views)
            (
              view,
              switch (view) {
                PmView.book => (Symbols.menu_book, l.bookView),
                PmView.grid => (Symbols.grid_view, l.gridView),
                PmView.list => (Symbols.view_list, l.listView),
              }
            ),
        ])
          PmPressable(
            onTap: () => onChanged(view),
            scale: 1,
            label: label,
            selected: view == value,
            expandTarget: false,
            child: Container(
              width: small ? 28 : 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: view == value ? c.surface : null,
                borderRadius: BorderRadius.circular(PmRadius.sm),
                boxShadow: view == value ? PmShadows.sm : const [],
              ),
              child: Icon(icon, size: small ? 16 : 18, color: view == value ? c.onSurface : c.onSurfaceVariant),
            ),
          ),
      ]),
    );
  }
}
