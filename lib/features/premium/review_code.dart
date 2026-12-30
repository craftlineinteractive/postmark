import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/settings_store.dart';
import '../../l10n/l10n.dart';
import '../../premium/review_access.dart';

/// "Have a code?", or that a code has opened Premium and the way to end it.
class ReviewCodeLine extends ConsumerWidget {
  const ReviewCodeLine({super.key, required this.tell});

  final void Function(String message) tell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final small = PmText.bodyTiny.copyWith(height: 1.5, color: c.onSurfaceVariant);
    Widget link(String text, VoidCallback onTap, {Color? color}) => PmPressable(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(text, style: small.copyWith(color: color)),
          ),
        );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      children: ref.watch(reviewAccessProvider)
          ? [
              Text(l.reviewAccessOn, style: small),
              link(l.turnOff, color: c.primary, () {
                ref.read(settingsProvider).reviewAccess = false;
                tell(l.reviewAccessOff);
              }),
            ]
          : [
              link(l.haveCode, () async {
                final right = await showPmSheet<bool>(context, title: l.haveCode, builder: (_) => const _CodeForm());
                if (right ?? false) tell(l.reviewAccessOn);
              }),
            ],
    );
  }
}

class _CodeForm extends ConsumerStatefulWidget {
  const _CodeForm();

  @override
  ConsumerState<_CodeForm> createState() => _CodeFormState();
}

class _CodeFormState extends ConsumerState<_CodeForm> {
  final _code = TextEditingController();
  bool _wrong = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _apply() {
    if (applyReviewCode(ref, _code.text)) return Navigator.pop(context, true);
    setState(() => _wrong = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ExcludeSemantics(child: Text(l.reviewCode, style: PmText.labelSm.copyWith(color: c.onSurface))),
      const SizedBox(height: 4),
      PmTextField(
        controller: _code,
        autofocus: true,
        label: l.reviewCode,
        maxLength: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        // Keyboards do not learn what is typed here.
        keyboardType: TextInputType.visiblePassword,
        textInputAction: TextInputAction.done,
        onChanged: (_) {
          if (_wrong) setState(() => _wrong = false);
        },
        onSubmitted: (_) => _apply(),
      ),
      if (_wrong)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Semantics(
            liveRegion: true,
            child: Text(l.wrongCode, style: PmText.labelSm.copyWith(color: c.error)),
          ),
        ),
      const SizedBox(height: 18),
      PmPrimaryButton(label: l.apply, radius: PmRadius.full, height: 48, onPressed: _apply),
    ]);
  }
}
