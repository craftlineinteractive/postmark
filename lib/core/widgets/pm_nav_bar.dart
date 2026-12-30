import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_shadows.dart';
import '../theme/pm_text.dart';
import 'pm_pressable.dart';

enum PmTab {
  home(Symbols.home),
  explore(Symbols.explore),
  collection(Symbols.photo_library),
  settings(Symbols.settings);

  const PmTab(this.icon);

  final IconData icon;
}

/// The bottom bar with the raised Create button. It includes the 10 dp by which
/// that button rises above the bar, so use it with `Scaffold.extendBody`.
class PmNavBar extends StatelessWidget {
  const PmNavBar({super.key, required this.current, required this.onTab, required this.onCreate});

  final PmTab? current;
  final ValueChanged<PmTab> onTab;
  final VoidCallback onCreate;

  static const _rise = 10.0;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    // Home and Explore are drawn with slightly smaller, unfilled icons.
    final light = current == PmTab.home || current == PmTab.explore;
    final inset = MediaQuery.viewPaddingOf(context).bottom;

    Widget tab(PmTab tab, String label) {
      final active = tab == current;
      final color = active ? c.primary : c.onSurfaceVariant;
      return Expanded(
        child: PmPressable(
          onTap: () => onTab(tab),
          scale: 1,
          selected: active,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: light ? 4 : 0),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(tab.icon, size: light ? 22 : 24, fill: active && !light ? 1 : 0, color: color),
              const SizedBox(height: 2),
              _NavLabel(label, color),
            ]),
          ),
        ),
      );
    }

    return Stack(children: [
      Positioned.fill(
        top: _rise,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(top: BorderSide(color: c.outlineVariant)),
          ),
        ),
      ),
      Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, inset > 20 ? inset : 20),
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          tab(PmTab.home, l.navHome),
          tab(PmTab.explore, l.navExplore),
          Expanded(
            child: PmPressable(
              onTap: onCreate,
              scale: .95,
              label: l.createNewStamp,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle, boxShadow: PmShadows.md),
                  child: Icon(Symbols.add, size: 24, color: c.onPrimary),
                ),
                const SizedBox(height: 2),
                ExcludeSemantics(child: _NavLabel(l.navCreate, light ? c.onSurface : c.onSurfaceVariant)),
              ]),
            ),
          ),
          tab(PmTab.collection, l.navCollection),
          tab(PmTab.settings, l.navSettings),
        ]),
      ),
    ]);
  }
}

class _NavLabel extends StatelessWidget {
  const _NavLabel(this.text, this.color);

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(text, maxLines: 1, style: PmText.labelSm.copyWith(color: color)),
      );
}
