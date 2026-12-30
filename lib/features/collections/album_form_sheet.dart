import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';

/// Creates an album, or renames [album]. Gives the saved name, or null when
/// cancelled.
Future<String?> showAlbumFormSheet(BuildContext context, {Collection? album}) => showPmSheet<String>(
      context,
      title: album == null ? context.l10n.newCollectionTitle : context.l10n.renameCollection,
      builder: (_) => _AlbumForm(album),
    );

class _AlbumForm extends ConsumerStatefulWidget {
  const _AlbumForm(this.album);

  final Collection? album;

  @override
  ConsumerState<_AlbumForm> createState() => _AlbumFormState();
}

class _AlbumFormState extends ConsumerState<_AlbumForm> {
  late final _name = TextEditingController(text: widget.album?.name);
  final _focus = FocusNode();
  int _tint = 0;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    final name = _name.text.trim();
    if (name.isEmpty) {
      _focus.requestFocus();
      return;
    }
    setState(() => _busy = true);
    final albums = ref.read(collectionRepositoryProvider);
    try {
      if (widget.album case final album?) {
        await albums.update(album.copyWith(name: name));
      } else {
        await albums.create(name: name, tint: _tint);
      }
      if (mounted) Navigator.pop(context, name);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showPmToast(context, widget.album == null ? context.l10n.collectionNotCreated : context.l10n.albumNotSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final label = PmText.labelSm.copyWith(color: c.onSurface);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 6, children: [
        ExcludeSemantics(child: Text(l.albumName, style: label)),
        PmTextField(
          controller: _name,
          focusNode: _focus,
          autofocus: true,
          label: l.albumName,
          hint: l.albumNameHint,
          maxLength: 32,
          fill: c.surfaceLow,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
        ),
      ]),
      if (widget.album == null)
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 6, children: [
          Text(l.coverPalette, style: label),
          Row(spacing: 8, children: [
            for (final (tint, color, name) in [
              (0, c.accentBlush.withValues(alpha: .6), l.tintBlush),
              (2, c.accentSage.withValues(alpha: .2), l.tintSage),
              (3, c.accentButter.withValues(alpha: .25), l.tintButter),
              (1, c.surfaceContainer, l.tintPaper),
            ])
              Expanded(
                child: PmPressable(
                  onTap: () => setState(() => _tint = tint),
                  scale: 1,
                  selected: tint == _tint,
                  label: name,
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: color,
                      border: tint == _tint
                          ? Border.all(color: c.primary, width: 2)
                          : Border.all(color: c.outlineVariant),
                      borderRadius: BorderRadius.circular(PmRadius.md),
                    ),
                  ),
                ),
              ),
          ]),
        ]),
      PmPrimaryButton(
        label: widget.album == null ? l.createCollectionButton : l.saveName,
        height: 44,
        radius: PmRadius.full,
        pressedScale: .99,
        busy: _busy,
        onPressed: _submit,
      ),
    ]);
  }
}
