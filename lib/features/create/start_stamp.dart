import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../data/draft_store.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import 'stamp_draft.dart';

bool _asking = false;

/// Whether a new stamp, or a change to [editing], can begin. With an
/// unfinished stamp on the phone this asks first; "Continue" opens that one
/// and returns false.
Future<bool> mayStartStamp(BuildContext context, WidgetRef ref, {Stamp? editing}) async {
  // A quick second tap.
  if (_asking) return false;
  _asking = true;
  try {
    return await _mayStart(context, ref, editing);
  } finally {
    _asking = false;
  }
}

Future<bool> _mayStart(BuildContext context, WidgetRef ref, Stamp? editing) async {
  final controller = ref.read(stampDraftProvider.notifier);
  final stamps = ref.read(stampRepositoryProvider);
  SavedDraft? draft;
  try {
    draft = await ref.read(draftStoreProvider).load();
  } catch (_) {
    // An unreadable draft must not stop anyone from making stamps.
  }
  if (draft == null) return true;
  if (!context.mounted) return false;

  final l = context.l10n;
  final (body, other) = switch (editing) {
    null => (l.draftOrNew, l.startNew),
    Stamp(:final id) when id == draft.editingStampId => (l.draftOrStartOver, l.startOver),
    _ => (l.draftOrEdit, l.editThisOne),
  };
  final goOn = await showPmDialog<bool>(
    context,
    builder: (context) => PmDialogCard(title: l.continueDraft, children: [
      Text(body, style: PmText.bodyMd.copyWith(color: context.pm.onSurfaceVariant)),
      PmButtonPair(
        cancel: other,
        confirm: l.continueLabel,
        onCancel: () => Navigator.pop(context, false),
        onConfirm: () => Navigator.pop(context, true),
      ),
    ]),
  );
  if (goOn == null) return false;
  if (!goOn) {
    await controller.discard();
    return true;
  }
  final original = draft.editingStampId == null ? null : await stamps.watch(draft.editingStampId!).first;
  controller.resume(draft, original);
  if (!context.mounted) return false;
  final router = GoRouter.of(context);
  // Back from the last screen leads to the editor.
  if (draft.step == CreateStep.save) unawaited(router.push('/create/editor'));
  unawaited(router.push('/create/${draft.step.name}'));
  return false;
}
