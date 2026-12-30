import 'dart:math';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_design.dart';
import 'editor_palette.dart';
import 'panel_parts.dart';

enum _Adjust { brightness, contrast, saturation, warmth }

class PhotoPanel extends ToolPanel {
  const PhotoPanel(
    super.design,
    super.onChanged,
    super.onLocked, {
    super.key,
    required super.premium,
    required this.onPreview,
    required this.onSettled,
    required this.onReplace,
    required this.onRestore,
  });

  /// [onChanged] while a slider is still moving; [onSettled] when it stops.
  final ValueChanged<StampDesign> onPreview;
  final VoidCallback onSettled, onReplace, onRestore;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PanelLayout(
      title: l.photoAdjustments,
      action: PanelLink(l.restoreOriginal, onTap: onRestore),
      children: [
        PanelRow(gap: 6, children: [
          _Action(l.replace, Symbols.photo_library, onReplace),
          _Action(
            l.rotate,
            Symbols.rotate_right,
            () => onChanged(design.copyWith(quarterTurns: (design.quarterTurns + 1) % 4)),
          ),
          _Action(l.flipHorizontal, Symbols.flip, () => onChanged(design.flipped(horizontal: true))),
          _Action(l.flipVertical, Symbols.flip, () => onChanged(design.flipped(horizontal: false)), turned: true),
        ]),
        _Sliders(
          design.adjustments,
          (a) => onPreview(design.copyWith(adjustments: a)),
          onSettled,
        ),
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const _Action(this.label, this.icon, this.onTap, {this.turned = false});

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool turned;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    return PmPressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: e.panel,
          border: Border.all(color: e.border),
          borderRadius: BorderRadius.circular(PmRadius.md),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [
          Transform.rotate(angle: turned ? pi / 2 : 0, child: Icon(icon, size: 14, color: e.text)),
          Text(label, style: PmText.bodyTiny.copyWith(color: e.text)),
        ]),
      ),
    );
  }
}

/// One slider for the four settings; the chips choose which one it moves.
class _Sliders extends StatefulWidget {
  const _Sliders(this.value, this.onChanged, this.onChangeEnd);

  final PhotoAdjustments value;
  final ValueChanged<PhotoAdjustments> onChanged;
  final VoidCallback onChangeEnd;

  @override
  State<_Sliders> createState() => _SlidersState();
}

class _SlidersState extends State<_Sliders> {
  _Adjust _active = _Adjust.brightness;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    final a = widget.value;
    String name(_Adjust adjust) => switch (adjust) {
          _Adjust.brightness => l.brightness,
          _Adjust.contrast => l.contrast,
          _Adjust.saturation => l.saturation,
          _Adjust.warmth => l.warmth,
        };
    final value = switch (_active) {
      _Adjust.brightness => a.brightness,
      _Adjust.contrast => a.contrast,
      _Adjust.saturation => a.saturation,
      _Adjust.warmth => a.warmth,
    };
    final warmth = _active == _Adjust.warmth;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 2, children: [
      PanelRow(children: [
        for (final adjust in _Adjust.values)
          PmPressable(
            onTap: () => setState(() => _active = adjust),
            selected: adjust == _active,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: adjust == _active ? e.selected : e.panel,
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Text(
                name(adjust),
                style: PmText.bodyTiny.copyWith(color: adjust == _active ? e.accent : e.textMuted),
              ),
            ),
          ),
      ]),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(spacing: 12, children: [
          Expanded(
            child: PmSlider(
              value: value,
              min: warmth ? 0 : 50,
              max: warmth ? 80 : 150,
              label: name(_active),
              activeColor: e.border,
              trackColor: e.border,
              trackHeight: 4,
              thumbColor: const Color(0xFFE98270),
              thumbBorder: const Color(0xFFFFFFFF),
              onChanged: (v) => widget.onChanged(switch (_active) {
                _Adjust.brightness => a.copyWith(brightness: v),
                _Adjust.contrast => a.copyWith(contrast: v),
                _Adjust.saturation => a.copyWith(saturation: v),
                _Adjust.warmth => a.copyWith(warmth: v),
              }),
              onChangeEnd: (_) => widget.onChangeEnd(),
            ),
          ),
          SizedBox(
            width: MediaQuery.textScalerOf(context).scale(36),
            child: Text(
              l.percentValue(value),
              maxLines: 1,
              textAlign: TextAlign.end,
              style: PmText.bodyTiny.copyWith(color: e.text),
            ),
          ),
        ]),
      ),
    ]);
  }
}
