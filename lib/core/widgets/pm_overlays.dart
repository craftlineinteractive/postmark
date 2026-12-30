import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_shadows.dart';
import '../theme/pm_text.dart';
import '../theme/pm_theme.dart';
import 'pm_buttons.dart';
import 'pm_pressable.dart';
import 'pm_controls.dart';

const _scrimOpacity = .35;

/// A bottom sheet with a title and close button. With [handle] it has the
/// mockups' grab bar; without, the slightly rounder plain style.
Future<T?> showPmSheet<T>(
  BuildContext context, {
  required String title,
  String? eyebrow,
  IconData? eyebrowIcon,
  Widget? action,
  required WidgetBuilder builder,
  bool handle = true,
  double gap = 12,
}) {
  final c = context.pm;
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
    barrierColor: c.onSurface.withValues(alpha: _scrimOpacity),
    builder: (context) => _PmSheet(title: title, eyebrow: eyebrow, eyebrowIcon: eyebrowIcon, action: action, handle: handle, gap: gap, child: builder(context)),
  );
}

class _PmSheet extends StatelessWidget {
  const _PmSheet({required this.title, required this.eyebrow, required this.eyebrowIcon, required this.action, required this.handle, required this.gap, required this.child});

  final String title;

  /// A small line above the title.
  final String? eyebrow;

  /// With an icon the line is smaller, as on Custom stamp size.
  final IconData? eyebrowIcon;

  /// Sits before the close button.
  final Widget? action;
  final bool handle;
  final double gap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final media = MediaQuery.of(context);
    final below = media.viewPadding.bottom;
    final bottom = handle ? 28.0 : 24.0;
    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(handle ? PmRadius.xl : PmRadius.lg)),
          boxShadow: handle ? PmShadows.xl : const [],
        ),
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.fromSTEB(20, handle ? 12 : 20, 20, below > bottom ? below : bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (handle)
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: c.outlineVariant,
                    borderRadius: BorderRadius.circular(PmRadius.full),
                  ),
                ),
              ),
            Row(crossAxisAlignment: eyebrow == null ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 4, children: [
                  if (eyebrow != null)
                    eyebrowIcon == null
                        ? Text(context.l10n.upper(eyebrow!), style: PmText.labelMd.copyWith(color: c.primary))
                        : Row(spacing: 4, children: [
                            Icon(eyebrowIcon, size: 12, color: c.primary),
                            Flexible(
                              child: Text(context.l10n.upper(eyebrow!), style: PmText.labelTiny.copyWith(color: c.primary)),
                            ),
                          ]),
                  Semantics(
                    header: true,
                    child: Text(title, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                  ),
                ]),
              ),
              if (action != null) ...[action!, const SizedBox(width: 8)],
              PmIconButton(
                icon: Symbols.close,
                label: context.l10n.close,
                size: 32,
                color: c.onSurfaceVariant,
                onTap: () => Navigator.pop(context),
              ),
            ]),
            SizedBox(height: gap),
            child,
          ]),
        ),
      ),
    );
  }
}

/// The centred card used by every dialog in the mockups.
class PmDialogCard extends StatelessWidget {
  const PmDialogCard({super.key, required this.title, required this.children, this.gap = 12});

  final String title;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Container(
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(PmRadius.xl),
            border: Border.all(color: c.outlineVariant),
            boxShadow: PmShadows.xl,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Semantics(
                header: true,
                child: Text(title, style: PmText.headlineMd.copyWith(color: c.onSurface)),
              ),
              for (final child in children) ...[SizedBox(height: gap), child],
            ]),
          ),
        ),
      ),
    );
  }
}

Future<T?> showPmDialog<T>(BuildContext context, {required WidgetBuilder builder, bool dismissible = true}) =>
    showDialog<T>(
      context: context,
      barrierDismissible: dismissible,
      barrierColor: context.pm.onSurface.withValues(alpha: _scrimOpacity),
      builder: builder,
    );

/// Asks before something that cannot be undone. True only if confirmed.
Future<bool> showPmConfirm(
  BuildContext context, {
  required String title,
  required String body,
  required String confirm,
  String? cancel,
  bool danger = true,
}) async {
  final result = await showPmDialog<bool>(
    context,
    builder: (context) => PmDialogCard(title: title, children: [
      Text(body, style: PmText.bodyMd.copyWith(color: context.pm.onSurfaceVariant)),
      PmButtonPair(
        cancel: cancel ?? context.l10n.cancel,
        confirm: confirm,
        confirmColor: danger ? context.pm.error : null,
        onCancel: () => Navigator.pop(context, false),
        onConfirm: () => Navigator.pop(context, true),
      ),
    ]),
  );
  return result ?? false;
}

/// Asks for one line of text. Null if cancelled, otherwise trimmed.
Future<String?> showPmTextDialog(
  BuildContext context, {
  required String title,
  String initial = '',
  int maxLength = 60,
}) =>
    showPmDialog<String>(
      context,
      builder: (_) => _TextDialog(title: title, initial: initial, maxLength: maxLength),
    );

class _TextDialog extends StatefulWidget {
  const _TextDialog({required this.title, required this.initial, required this.maxLength});

  final String title, initial;
  final int maxLength;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _text.text.trim());

  @override
  Widget build(BuildContext context) => PmDialogCard(title: widget.title, children: [
        PmTextField(
          controller: _text,
          label: widget.title,
          maxLength: widget.maxLength,
          fill: context.pm.surfaceLow,
          autofocus: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _save(),
        ),
        PmButtonPair(
          cancel: context.l10n.cancel,
          confirm: context.l10n.save,
          onCancel: () => Navigator.pop(context),
          onConfirm: _save,
        ),
      ]);
}

OverlayEntry? _toast;

/// Shows a short message for 2.2 s, replacing any message still on screen.
void showPmToast(BuildContext context, String message, {double bottom = 96, Color? color}) {
  _toast?.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _Toast(
      message: message,
      bottom: bottom,
      color: color,
      onDone: () {
        if (_toast != entry) return;
        entry.remove();
        _toast = null;
      },
    ),
  );
  _toast = entry;
  Overlay.of(context, rootOverlay: true).insert(entry);
}

class _Toast extends StatefulWidget {
  const _Toast({required this.message, required this.bottom, required this.color, required this.onDone});

  final String message;
  final double bottom;
  final Color? color;
  final VoidCallback onDone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> {
  late final Timer _timer = Timer(const Duration(milliseconds: 2200), widget.onDone);

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PositionedDirectional(
      start: 20,
      end: 20,
      bottom: widget.bottom + MediaQuery.viewInsetsOf(context).bottom,
      child: IgnorePointer(
        child: Center(
          child: Semantics(
            liveRegion: true,
            child: Container(
              key: const Key('toast'),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: widget.color ?? c.onSurface,
                borderRadius: BorderRadius.circular(PmRadius.lg),
                boxShadow: PmShadows.lg,
              ),
              child: Text(
                widget.message,
                textAlign: TextAlign.center,
                style: PmText.labelSm.copyWith(color: c.surface, decoration: TextDecoration.none),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// An icon and a line of text in an action sheet.
class PmSheetRow extends StatelessWidget {
  const PmSheetRow({super.key, required this.icon, required this.label, required this.onTap, this.iconColor, this.color});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  /// Of the text, and of the icon unless [iconColor] is set.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(spacing: 12, children: [
          Icon(icon, size: 20, color: iconColor ?? color ?? c.onSurfaceVariant),
          Expanded(child: Text(label, style: PmText.bodyMd.copyWith(color: color ?? c.onSurface))),
        ]),
      ),
    );
  }
}
