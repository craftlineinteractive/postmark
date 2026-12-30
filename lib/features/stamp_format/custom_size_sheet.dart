import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/custom_size.dart';
import '../../stamp/stamp_design.dart';
import '../create/stamp_labels.dart';

/// Returns the size to use, or null when cancelled. [aspect] is width ÷ height
/// while the ratio is locked.
Future<CustomSize?> showCustomSizeSheet(BuildContext context, {CustomSize? current, required double aspect}) =>
    showPmSheet<CustomSize>(
      context,
      title: context.l10n.customStampSize,
      eyebrow: context.l10n.premiumCustomDimensions,
      eyebrowIcon: Symbols.workspace_premium,
      handle: false,
      gap: 16,
      builder: (_) => _CustomSizeForm(current: current, aspect: aspect),
    );

class _CustomSizeForm extends StatefulWidget {
  const _CustomSizeForm({required this.current, required this.aspect});

  final CustomSize? current;
  final double aspect;

  @override
  State<_CustomSizeForm> createState() => _CustomSizeFormState();
}

class _CustomSizeFormState extends State<_CustomSizeForm> {
  /// What was typed, in millimetres, so that changing the unit back and forth
  /// loses nothing. Null while a field holds no number.
  late double? _width = widget.current?.widthMm ?? (widget.aspect > 1 ? 45 * widget.aspect : 45);
  late double? _height = widget.current?.heightMm ?? _width! / widget.aspect;
  late double _aspect = widget.aspect;
  SizeUnit _unit = SizeUnit.mm;
  bool _locked = true;
  late final _widthField = TextEditingController(text: _format(_width));
  late final _heightField = TextEditingController(text: _format(_height));

  @override
  void dispose() {
    _widthField.dispose();
    _heightField.dispose();
    super.dispose();
  }

  String _format(double? mm) => switch (mm) {
        null => '',
        _ when _unit == SizeUnit.mm => shortNumber(double.parse(mm.toStringAsFixed(1))),
        _ => fromMm(mm, _unit).toStringAsFixed(1),
      };

  double? _read(String text) {
    final value = double.tryParse(text.replaceAll(',', '.'));
    return value == null ? null : toMm(value, _unit);
  }

  void _setWidth(String text) => setState(() {
        _width = _read(text);
        if (!_locked || _width == null) return;
        _height = _width! / _aspect;
        _heightField.text = _format(_height);
      });

  void _setHeight(String text) => setState(() {
        _height = _read(text);
        if (!_locked || _height == null) return;
        _width = _height! * _aspect;
        _widthField.text = _format(_width);
      });

  void _setUnit(SizeUnit unit) => setState(() {
        _unit = unit;
        _widthField.text = _format(_width);
        _heightField.text = _format(_height);
      });

  /// Locking keeps the proportions there are now.
  void _toggleLock() => setState(() {
        _locked = !_locked;
        final (w, h) = (_width, _height);
        if (_locked && w != null && h != null && customSizeError(w, h) == null) _aspect = w / h;
      });

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final (w, h) = (_width, _height);
    final error = w == null || h == null ? null : customSizeError(w, h);
    final valid = w != null && h != null && error == null;
    String limit(double mm) => _unit == SizeUnit.mm ? shortNumber(mm) : fromMm(mm, _unit).toStringAsFixed(1);
    final small = PmText.labelSm.weight(FontWeight.w600);

    Widget field(String label, TextEditingController controller, ValueChanged<String> onChanged) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 4, children: [
            ExcludeSemantics(
              child: Text(context.l10n.upper(label), style: PmText.labelTiny.copyWith(color: c.onSurfaceVariant)),
            ),
            PmTextField(
              controller: controller,
              label: label,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              fill: c.surfaceLow,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
                LengthLimitingTextInputFormatter(6),
              ],
              onChanged: onChanged,
            ),
          ]),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          PmSegmented(
            options: [for (final unit in SizeUnit.values) (unit, unit.label)],
            value: _unit,
            onChanged: _setUnit,
            itemPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          ),
          PmPressable(
            onTap: _toggleLock,
            selected: _locked,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: c.accentBlush,
                border: Border.all(color: c.accentPeach),
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [
                Icon(_locked ? Symbols.lock : Symbols.lock_open, size: 15, color: c.primary),
                Text(l.lockRatio, style: PmText.labelSm.copyWith(color: c.onSurface)),
              ]),
            ),
          ),
        ],
      ),
      Row(spacing: 12, children: [
        field(l.width, _widthField, _setWidth),
        field(l.height, _heightField, _setHeight),
        Expanded(
          child: Container(
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: SizedBox(
              width: (44 * (valid ? w / h : _aspect)).clamp(12.0, 58.0),
              height: 44,
              child: DashedBorder(
                color: c.primary,
                radius: PmRadius.sm,
                child: ColoredBox(color: c.accentBlush.withValues(alpha: .6), child: const SizedBox.expand()),
              ),
            ),
          ),
        ),
      ]),
      Semantics(
        liveRegion: error != null,
        child: Text(
          switch (error) {
            CustomSizeError.width =>
              l.widthOutOfRange(limit(customWidthRange.min), limit(customWidthRange.max), _unit.label),
            CustomSizeError.height =>
              l.heightOutOfRange(limit(customHeightRange.min), limit(customHeightRange.max), _unit.label),
            null => l.recommendedRange(limit(customWidthRange.min), limit(customWidthRange.max), _unit.label),
          },
          style: PmText.bodyTiny.copyWith(
            fontSize: 12,
            color: error == null ? c.onSurfaceVariant : c.error,
          ),
        ),
      ),
      Row(spacing: 10, children: [
        Expanded(
          child: PmOutlineButton(
            label: l.cancel,
            radius: PmRadius.full,
            textStyle: small,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        Expanded(
          child: PmPrimaryButton(
            label: l.applySize,
            radius: PmRadius.full,
            height: 48,
            textStyle: small,
            onPressed: valid ? () => Navigator.pop(context, CustomSize(w, h)) : null,
          ),
        ),
      ]),
    ]);
  }
}
