import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_shadows.dart';
import '../theme/pm_text.dart';
import '../theme/pm_theme.dart';
import 'pm_pressable.dart';

/// `pill` is the Settings control, `box` the squarer one on Explore.
enum PmSegmentedStyle { pill, box }

class PmSegmented<T> extends StatelessWidget {
  const PmSegmented({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.icons = const {},
    this.style = PmSegmentedStyle.pill,
    this.itemPadding,
    this.padding = 2,
    this.expand = false,
  });

  final List<(T, String)> options;
  final T value;
  final ValueChanged<T> onChanged;
  final Map<T, IconData> icons;
  final PmSegmentedStyle style;
  final EdgeInsetsGeometry? itemPadding;
  final double padding;

  /// Fills the width with equal parts.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final pill = style == PmSegmentedStyle.pill;
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: pill ? c.surfaceContainer : c.surfaceLow,
        borderRadius: BorderRadius.circular(pill ? PmRadius.full : PmRadius.md),
        border: Border.all(color: c.outlineVariant),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        for (final (option, label) in options)
          _part(PmPressable(
            onTap: () => onChanged(option),
            scale: 1,
            selected: option == value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: itemPadding ?? EdgeInsets.symmetric(horizontal: pill ? 10 : 12, vertical: 4),
              decoration: BoxDecoration(
                color: option == value ? c.surface : c.surface.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(pill ? PmRadius.full : PmRadius.sm),
                boxShadow: option == value ? PmShadows.sm : const [],
              ),
              child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
                if (icons[option] case final icon?) ...[
                  Icon(icon, size: 16, color: c.onSurface),
                  const SizedBox(width: 4),
                ],
                Text(
                  label,
                  style: PmText.labelSm.copyWith(
                    // The box's text sits on a 24 px line in the mockup.
                    height: pill ? null : 2,
                    color: pill || option == value ? c.onSurface : c.onSurfaceVariant,
                  ),
                ),
              ]),
            ),
          )),
      ]),
    );
  }

  Widget _part(Widget child) => expand ? Expanded(child: child) : child;
}

/// A rounded filter chip: solid when selected, outlined otherwise.
class PmChip extends StatelessWidget {
  const PmChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      selected: selected,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: selected ? c.primary : c.surface,
          borderRadius: BorderRadius.circular(PmRadius.full),
          border: Border.all(color: selected ? c.primary : c.outlineVariant),
        ),
        child: Text(
          label,
          style: PmText.labelSm.copyWith(height: 2, color: selected ? c.onPrimary : c.onSurface),
        ),
      ),
    );
  }
}

class PmSwitch extends StatelessWidget {
  const PmSwitch({super.key, required this.value, required this.onChanged, required this.label});

  final bool value;
  final ValueChanged<bool>? onChanged;

  /// What the switch controls, for screen readers.
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    const time = Duration(milliseconds: 180);
    return Semantics(
      toggled: value,
      child: PmPressable(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        scale: 1,
        label: label,
        child: AnimatedContainer(
          duration: time,
          width: 44,
          height: 24,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: value ? c.primary : c.surfaceHighest,
            borderRadius: BorderRadius.circular(PmRadius.full),
          ),
          child: AnimatedAlign(
            duration: time,
            alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle, boxShadow: PmShadows.sm),
            ),
          ),
        ),
      ),
    );
  }
}

class PmTextField extends StatelessWidget {
  const PmTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.label,
    this.icon,
    this.iconSize = 16,
    this.iconLeft = 12,
    this.trailing,
    this.maxLength,
    this.maxLines = 1,
    this.height = 44,
    this.fill,
    this.style,
    this.padding,
    this.autofocus = false,
    this.keyboardType,
    this.inputFormatters = const [],
    this.textInputAction,
    this.textAlign = TextAlign.start,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;

  /// [label] is read by screen readers; the visible label sits above the field.
  final String? hint, label;
  final IconData? icon;
  final double iconSize, iconLeft, height;
  final Widget? trailing;
  final int? maxLength;
  final int maxLines;
  final Color? fill;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final bool autofocus;
  final TextInputType? keyboardType;
  final List<TextInputFormatter> inputFormatters;
  final TextInputAction? textInputAction;
  final TextAlign textAlign;
  final ValueChanged<String>? onChanged, onSubmitted;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final text = (style ?? PmText.bodyMd).copyWith(color: c.onSurface);
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          // The default adds 4 px beside the text.
          gapPadding: 0,
          borderRadius: BorderRadius.circular(PmRadius.md),
          borderSide: BorderSide(color: color),
        );
    final field = TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textAlign: textAlign,
      style: text,
      inputFormatters: [
        if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
        ...inputFormatters,
      ],
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: fill ?? c.surface,
        hintText: hint,
        hintStyle: text.copyWith(color: c.onSurfaceVariant),
        hintMaxLines: 1,
        contentPadding: padding ??
            EdgeInsetsDirectional.fromSTEB(icon == null ? 14 : 36, 10, trailing == null ? 12 : 40, 10),
        enabledBorder: border(c.outlineVariant),
        focusedBorder: border(c.primary),
      ),
    );
    return Semantics(
      label: label,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: Stack(alignment: AlignmentDirectional.centerStart, children: [
          field,
          if (icon != null)
            PositionedDirectional(
              start: iconLeft,
              child: IgnorePointer(child: Icon(icon, size: iconSize, color: c.onSurfaceVariant)),
            ),
          if (trailing != null) PositionedDirectional(end: 8, child: trailing!),
        ]),
      ),
    );
  }
}

/// A labelled slider with its value, as in the photo adjustment sheet.
class PmSliderRow extends StatelessWidget {
  const PmSliderRow({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.onChangeEnd,
  });

  final String label;
  final int value;
  final int min, max;
  final ValueChanged<int> onChanged;
  final ValueChanged<int>? onChangeEnd;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Flexible(child: Text(label, style: PmText.labelSm.copyWith(color: c.onSurface))),
        Text(context.l10n.percentValue(value), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
      ]),
      PmSlider(
        value: value,
        min: min,
        max: max,
        label: label,
        activeColor: c.primary,
        trackColor: c.surfaceHighest,
        onChanged: onChanged,
        onChangeEnd: onChangeEnd,
      ),
    ]);
  }
}

/// A plain slider. A [value] outside the range rests the thumb at the nearest end.
class PmSlider extends StatelessWidget {
  const PmSlider({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.label,
    required this.activeColor,
    required this.trackColor,
    required this.onChanged,
    this.onChangeEnd,
    this.thumbRadius = 8,
    this.trackHeight = 6,
    this.thumbColor,
    this.thumbBorder,
  });

  final int value, min, max;
  final String label;
  final Color activeColor, trackColor;
  final double thumbRadius, trackHeight;
  final Color? thumbColor, thumbBorder;
  final ValueChanged<int> onChanged;
  final ValueChanged<int>? onChangeEnd;

  @override
  Widget build(BuildContext context) => SliderTheme(
        data: SliderThemeData(
          trackHeight: trackHeight,
          activeTrackColor: activeColor,
          inactiveTrackColor: trackColor,
          thumbColor: thumbColor ?? activeColor,
          overlayShape: SliderComponentShape.noOverlay,
          thumbShape: thumbBorder == null
              ? RoundSliderThumbShape(enabledThumbRadius: thumbRadius, elevation: 0, pressedElevation: 0)
              : _RingedThumb(thumbRadius, thumbBorder!),
          trackShape: _FullWidthTrack(thumbRadius),
          showValueIndicator: ShowValueIndicator.never,
        ),
        child: SizedBox(
          height: 32,
          child: Slider(
            value: value.clamp(min, max).toDouble(),
            min: min.toDouble(),
            max: max.toDouble(),
            semanticFormatterCallback: (v) => context.l10n.sliderValue(label, '${v.round()}'),
            onChanged: (v) => onChanged(v.round()),
            onChangeEnd: onChangeEnd == null ? null : (v) => onChangeEnd!(v.round()),
          ),
        ),
      );
}

/// Draws the track to the full width, as CSS does; Flutter stops it at the
/// thumb's centre.
class _FullWidthTrack extends RoundedRectSliderTrackShape {
  const _FullWidthTrack(this.thumbRadius);

  final double thumbRadius;

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 0,
  }) {
    final track = getPreferredRect(parentBox: parentBox, offset: offset, sliderTheme: sliderTheme);
    final full = Rect.fromLTRB(track.left - thumbRadius, track.top, track.right + thumbRadius, track.bottom);
    final radius = Radius.circular(full.height / 2);
    final active = textDirection == TextDirection.ltr
        ? Rect.fromLTRB(full.left, full.top, thumbCenter.dx, full.bottom)
        : Rect.fromLTRB(thumbCenter.dx, full.top, full.right, full.bottom);
    context.canvas
      ..drawRRect(RRect.fromRectAndRadius(full, radius), Paint()..color = sliderTheme.inactiveTrackColor!)
      ..drawRRect(
        RRect.fromRectAndRadius(active, radius),
        Paint()..color = sliderTheme.activeTrackColor!,
      );
  }
}

/// A thumb with a 2 px ring, as in the editor.
class _RingedThumb extends SliderComponentShape {
  const _RingedThumb(this.radius, this.border);

  final double radius;
  final Color border;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.fromRadius(radius);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    context.canvas
      ..drawCircle(center, radius, Paint()..color = border)
      ..drawCircle(center, radius - 2, Paint()..color = sliderTheme.thumbColor!);
  }
}
