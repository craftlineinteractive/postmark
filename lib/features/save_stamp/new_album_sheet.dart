import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';

/// Asks for a name and creates the album. Null when cancelled.
Future<Collection?> showNewAlbumSheet(BuildContext context) => showPmSheet<Collection>(
      context,
      title: context.l10n.newCollection,
      handle: false,
      gap: 14,
      builder: (_) => const _NewAlbumForm(),
    );

class _NewAlbumForm extends ConsumerStatefulWidget {
  const _NewAlbumForm();

  @override
  ConsumerState<_NewAlbumForm> createState() => _NewAlbumFormState();
}

class _NewAlbumFormState extends ConsumerState<_NewAlbumForm> {
  final _name = TextEditingController();
  final _focus = FocusNode();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (_busy) return;
    if (_name.text.trim().isEmpty) {
      _focus.requestFocus();
      return;
    }
    setState(() => _busy = true);
    try {
      final album = await ref.read(collectionRepositoryProvider).create(name: _name.text.trim());
      if (mounted) Navigator.pop(context, album);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showPmToast(context, context.l10n.collectionNotCreated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final small = PmText.labelSm.weight(FontWeight.w600);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ExcludeSemantics(
        child: Text(l.collectionName, style: PmText.labelSm.copyWith(color: context.pm.onSurface)),
      ),
      const SizedBox(height: 4),
      PmTextField(
        controller: _name,
        focusNode: _focus,
        autofocus: true,
        label: l.collectionName,
        hint: l.collectionNameHint,
        maxLength: 32,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _create(),
      ),
      const SizedBox(height: 18),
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
            label: l.createCollectionButton,
            radius: PmRadius.full,
            height: 48,
            textStyle: small,
            busy: _busy,
            onPressed: _create,
          ),
        ),
      ]),
    ]);
  }
}
