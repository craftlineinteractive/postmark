import 'package:flutter/material.dart';

import '../theme/pm_colors.dart';
import '../theme/pm_text.dart';
import '../theme/pm_theme.dart';
import 'pm_pressable.dart';
import 'pm_spinner.dart';

/// How a primary button looks while it cannot be pressed.
enum PmButtonDisabled { grey, faded }

class PmPrimaryButton extends StatelessWidget {
  const PmPrimaryButton({
    super.key,
    required this.label,
    this.icon,
    this.iconAfter = false,
    this.iconSize = 18,
    this.onPressed,
    this.busy = false,
    this.spinner = false,
    this.radius = PmRadius.md,
    this.height = 56,
    this.gap = 8,
    this.pressedScale = .98,
    this.color,
    this.textStyle,
    this.shadow = const [],
    this.disabled = PmButtonDisabled.faded,
  });

  final String label;
  final IconData? icon;
  final bool iconAfter;
  final double iconSize, radius, height, gap, pressedScale;
  final VoidCallback? onPressed;

  /// Keeps the normal look but ignores taps, while work is under way.
  final bool busy;

  /// Turns a spinner in place of the icon while [busy].
  final bool spinner;
  final Color? color;
  final TextStyle? textStyle;
  final List<BoxShadow> shadow;
  final PmButtonDisabled disabled;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final off = onPressed == null && !busy;
    final grey = off && disabled == PmButtonDisabled.grey;
    final ink = grey ? c.onSurfaceVariant : c.onPrimary;
    return Opacity(
      opacity: off && !grey ? .5 : 1,
      child: PmPressable(
        onTap: busy ? null : onPressed,
        scale: pressedScale,
        child: Container(
          constraints: BoxConstraints(minHeight: height),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: grey ? c.surfaceHigh : color ?? c.primary,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: shadow,
          ),
          child: _ButtonContent(
            label: label,
            icon: icon,
            iconAfter: iconAfter,
            spinning: busy && spinner,
            iconSize: iconSize,
            gap: gap,
            style: (textStyle ?? PmText.labelLg).copyWith(color: ink),
            iconColor: ink,
          ),
        ),
      ),
    );
  }
}

/// The mockups' outlined button: Cancel, Clear All, Share.
class PmOutlineButton extends StatelessWidget {
  const PmOutlineButton({
    super.key,
    required this.label,
    this.icon,
    this.iconSize = 18,
    this.onPressed,
    this.radius = PmRadius.md,
    this.height = 48,
    this.gap = 8,
    this.color,
    this.borderColor,
    this.textColor,
    this.iconColor,
    this.textStyle,
  });

  final String label;
  final IconData? icon;
  final double iconSize, radius, height, gap;
  final VoidCallback? onPressed;
  final Color? color, borderColor, textColor, iconColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final ink = textColor ?? c.onSurface;
    return PmPressable(
      onTap: onPressed,
      scale: .98,
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: color ?? c.surface,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: borderColor ?? c.outlineVariant),
        ),
        child: _ButtonContent(
          label: label,
          icon: icon,
          iconSize: iconSize,
          gap: gap,
          style: (textStyle ?? PmText.labelLg).copyWith(color: ink),
          iconColor: iconColor ?? ink,
        ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    this.iconAfter = false,
    this.spinning = false,
    required this.iconSize,
    required this.gap,
    required this.style,
    required this.iconColor,
  });

  final String label;
  final IconData? icon;
  final bool iconAfter, spinning;
  final double iconSize, gap;
  final TextStyle style;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final text = Flexible(
      child: Text(label, style: style, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    if (icon == null) return Row(mainAxisSize: MainAxisSize.min, children: [text]);
    final image = spinning
        ? PmSpinner(size: iconSize, color: iconColor)
        : Icon(icon, size: iconSize, color: iconColor);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: iconAfter ? [text, SizedBox(width: gap), image] : [image, SizedBox(width: gap), text],
    );
  }
}

/// A round button holding only an icon. [label] is read by screen readers.
class PmIconButton extends StatelessWidget {
  const PmIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.size = 36,
    this.iconSize = 20,
    this.color,
    this.background,
    this.border,
    this.filled = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final double size, iconSize;
  final Color? color, background, border;
  final bool filled;

  @override
  Widget build(BuildContext context) => Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: PmPressable(
          onTap: onTap,
          scale: .95,
          label: label,
          child: Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: background,
              border: border == null ? null : Border.all(color: border!),
            ),
            child: Icon(icon, size: iconSize, fill: filled ? 1 : 0, color: color ?? context.pm.onSurface),
          ),
        ),
      );
}

/// Two equal buttons side by side, as in every dialog and small sheet.
class PmButtonPair extends StatelessWidget {
  const PmButtonPair({
    super.key,
    required this.cancel,
    required this.confirm,
    required this.onCancel,
    required this.onConfirm,
    this.height = 40,
    this.confirmColor,
  });

  final String cancel, confirm;
  final VoidCallback onCancel;
  final VoidCallback? onConfirm;
  final double height;
  final Color? confirmColor;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(children: [
          Expanded(
            child: PmOutlineButton(
              label: cancel,
              onPressed: onCancel,
              height: height,
              radius: PmRadius.full,
              textStyle: PmText.labelSm,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: PmPrimaryButton(
              label: confirm,
              onPressed: onConfirm,
              height: height,
              radius: PmRadius.full,
              textStyle: PmText.labelSm,
              color: confirmColor,
            ),
          ),
        ]),
      );
}

/// The blush "Premium" pill in the Home and Explore headers.
class PmPill extends StatelessWidget {
  const PmPill({super.key, required this.label, required this.icon, required this.onTap, this.borderOpacity = .5});

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final double borderOpacity;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: c.accentBlush,
          borderRadius: BorderRadius.circular(PmRadius.full),
          border: Border.all(color: c.accentPeach.withValues(alpha: borderOpacity)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 14, color: c.primary),
          const SizedBox(width: 4),
          Text(label, style: PmText.labelSm.copyWith(color: c.onSurface)),
        ]),
      ),
    );
  }
}


/// Small text that acts as a button. The mockups give it a 24 px line.
class PmTextLink extends StatelessWidget {
  const PmTextLink(this.text, {super.key, required this.onTap, this.color, this.underlined = false});

  final String text;
  final VoidCallback? onTap;
  final Color? color;
  final bool underlined;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final label = Text(text, style: PmText.labelSm.copyWith(height: 2, color: color ?? c.primary));
    return PmPressable(
      onTap: onTap,
      child: underlined
          ? Stack(children: [
              label,
              // Lower than Flutter's own underline, which cannot be moved.
              PositionedDirectional(start: 0, end: 0, bottom: 3, height: 1, child: ColoredBox(color: c.outlineVariant)),
            ])
          : label,
    );
  }
}
