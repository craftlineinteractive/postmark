import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/draft_store.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_date.dart';
import '../../stamp/template_catalog.dart';
import '../collections/album_cover.dart';
import '../create/draft_stamp.dart';
import '../create/stamp_draft.dart';
import 'new_album_sheet.dart';

/// Name, date, place and album; the last step of making or editing a stamp.
class SaveStampScreen extends ConsumerStatefulWidget {
  const SaveStampScreen({super.key});

  @override
  ConsumerState<SaveStampScreen> createState() => _SaveStampScreenState();
}

class _SaveStampScreenState extends ConsumerState<SaveStampScreen> {
  late final StampDraft _draft = ref.read(stampDraftProvider);

  /// The name and place until the user types others.
  late final String _firstName = _draft.original?.name ?? templateById(_draft.design.templateId).name;
  late final String _firstLocation = _draft.original?.location ?? '';
  late final _name = TextEditingController(text: _draft.form.name ?? _firstName);
  late final _location = TextEditingController(text: _draft.form.location ?? _firstLocation);
  final _nameFocus = FocusNode();
  final _albumScroll = ScrollController();
  late DateTime _date = _draft.date;

  /// Until the user chooses, a new stamp goes to the album it was started
  /// from, or the one used last.
  late ({String? id})? _album = _draft.form.album ??
      (_draft.original == null ? null : (id: _draft.original!.collectionId));
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    ref.read(stampDraftProvider.notifier).at(CreateStep.save);
    _name.addListener(_keepText);
    _location.addListener(_keepText);
  }

  /// Puts what the user filled in into the draft, so that it is here again
  /// after going back or closing the app.
  void _keep(SaveForm Function(SaveForm form) change) =>
      ref.read(stampDraftProvider.notifier).fill(change(ref.read(stampDraftProvider).form));

  void _keepText() => _keep((form) => SaveForm(
        name: _name.text == _firstName ? null : _name.text,
        location: _location.text == _firstLocation ? null : _location.text,
        date: form.date,
        album: form.album,
      ));

  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    _nameFocus.dispose();
    _albumScroll.dispose();
    super.dispose();
  }

  CollectionSummary? _selected(List<CollectionSummary> albums) => switch (_album) {
        (:final id) => albums.where((a) => a.collection.id == id).firstOrNull,
        null => albums.firstOrNull,
      };

  void _chooseAlbum(String? id) {
    setState(() => _album = (id: id));
    _keep((form) => SaveForm(name: form.name, location: form.location, date: form.date, album: (id: id)));
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final first = DateTime(1900), last = DateTime(now.year + 1, now.month, now.day);
    final initial = _date.isBefore(first) ? first : (_date.isAfter(last) ? last : _date);
    final date = await showDatePicker(context: context, initialDate: initial, firstDate: first, lastDate: last);
    if (date == null || !mounted) return;
    setState(() => _date = date);
    _keep((form) => SaveForm(name: form.name, location: form.location, date: date, album: form.album));
  }

  Future<void> _newAlbum() async {
    final album = await showNewAlbumSheet(context);
    if (album == null || !mounted) return;
    _chooseAlbum(album.id);
    if (_albumScroll.hasClients) _albumScroll.jumpTo(0);
    showPmToast(context, context.l10n.createdNamed(album.name));
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final l = context.l10n;
    final name = _name.text.trim().isEmpty ? l.untitledStamp : _name.text.trim();
    final location = _location.text.trim();
    final stamps = ref.read(stampRepositoryProvider);
    try {
      final album = _selected(await ref.read(recentAlbumsProvider.future))?.collection;
      final design = ref.read(stampDraftProvider).design;
      final original = _draft.original;
      final String id;
      if (original == null) {
        final stamp = await stamps.create(
          name: name,
          date: _date,
          location: location,
          collectionId: album?.id,
          design: design,
        );
        id = stamp.id;
      } else {
        id = original.id;
        await stamps.update(original.copyWith(
          name: name,
          date: _date,
          location: location,
          collectionId: () => album?.id,
          design: design,
        ));
      }
      if (!mounted) return;
      unawaited(ref.read(stampDraftProvider.notifier).finish());
      ref.read(targetAlbumProvider.notifier).set(null);
      showPmToast(context, album == null ? l.stampSavedLocally : l.savedTo(album.name));
      // Replaces the whole creation flow, so back leads to the album.
      final router = GoRouter.of(context)..go('/collections');
      if (album != null) unawaited(router.push('/collections/${album.id}'));
      unawaited(router.push('/stamps/$id'));
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showPmToast(context, l.stampNotSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final draft = ref.watch(stampDraftProvider);
    final albums = ref.watch(recentAlbumsProvider).value ?? const [];
    final selected = _selected(albums);
    final small = PmText.bodyMd.copyWith(fontSize: 14, height: 20 / 14);

    Widget field(String label, Widget child) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            ExcludeSemantics(child: Text(label, style: PmText.labelSm.copyWith(color: c.onSurface))),
            child,
          ],
        );

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(
          title: l.saveStamp,
          onBack: () => context.canPop() ? context.pop() : context.go('/create/editor'),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(0, 16, 0, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: TweenAnimationBuilder(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    builder: (_, t, child) => Opacity(
                      opacity: t,
                      child: Transform.translate(offset: Offset(0, 8 * (1 - t)), child: child),
                    ),
                    child: DraftStamp(
                      design: draft.design.dated(_date, l),
                      number: ref.watch(draftNumberProvider),
                      shadows: const [(14, 28, .14, -10), (4, 10, .06, -2)],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: field(
                  l.stampName,
                  ValueListenableBuilder(
                    valueListenable: _name,
                    builder: (_, value, _) => PmTextField(
                      controller: _name,
                      focusNode: _nameFocus,
                      label: l.stampName,
                      hint: l.stampNameHint,
                      maxLength: 60,
                      padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 40, 11),
                      textInputAction: TextInputAction.done,
                      trailing: value.text.isEmpty
                          ? null
                          : PmIconButton(
                              icon: Symbols.close,
                              label: l.clearStampName,
                              size: 28,
                              iconSize: 16,
                              color: c.onSurfaceVariant,
                              onTap: () {
                                _name.clear();
                                _nameFocus.requestFocus();
                              },
                            ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
                  Expanded(
                    child: field(
                      l.date,
                      _DateField(
                        text: DateFormat.yMd(Localizations.localeOf(context).toString()).format(_date),
                        style: small,
                        onTap: _pickDate,
                      ),
                    ),
                  ),
                  Expanded(
                    child: field(
                      l.location,
                      PmTextField(
                        controller: _location,
                        label: l.location,
                        hint: l.addLocation,
                        icon: Symbols.location_on,
                        style: small,
                        maxLength: 60,
                        padding: const EdgeInsetsDirectional.fromSTEB(36, 11, 12, 11),
                        textInputAction: TextInputAction.done,
                      ),
                    ),
                  ),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 8, children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(spacing: 8, children: [
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(l.saveToCollection, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                      ),
                    ),
                    PmPressable(
                      onTap: _newAlbum,
                      scale: .95,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.accentBlush,
                          border: Border.all(color: c.accentPeach.withValues(alpha: .6)),
                          borderRadius: BorderRadius.circular(PmRadius.full),
                        ),
                        child: Row(spacing: 4, children: [
                          Icon(Symbols.add, size: 14, color: c.primary),
                          Text(l.newLabel, style: PmText.labelSm.copyWith(color: c.onSurface)),
                        ]),
                      ),
                    ),
                  ]),
                ),
                SingleChildScrollView(
                  controller: _albumScroll,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  child: Row(spacing: 10, children: [
                    for (final album in albums)
                      _AlbumCard(
                        album,
                        key: ValueKey(album.collection.id),
                        selected: album.collection.id == selected?.collection.id,
                        onTap: () => _chooseAlbum(
                          album.collection.id == selected?.collection.id ? null : album.collection.id,
                        ),
                      ),
                  ]),
                ),
              ]),
            ]),
          ),
        ),
        Container(
          padding: EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16 + MediaQuery.viewPaddingOf(context).bottom * .5),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border(top: BorderSide(color: c.outlineVariant)),
          ),
          child: PmPrimaryButton(
            label: _saving ? l.saving : l.saveStamp,
            icon: Symbols.check,
            radius: PmRadius.xl,
            busy: _saving,
            onPressed: _save,
          ),
        ),
      ]),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.text, required this.style, required this.onTap});

  final String text;
  final TextStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return MergeSemantics(
      child: Semantics(
        label: context.l10n.date,
        child: PmPressable(
          onTap: onTap,
          scale: 1,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(spacing: 8, children: [
              Icon(Symbols.calendar_today, size: 16, color: c.onSurfaceVariant),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    text,
                    style: style.copyWith(
                      color: c.onSurface,
                      letterSpacing: 1,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              Icon(Icons.calendar_today, size: 13, color: c.onSurface),
            ]),
          ),
        ),
      ),
    );
  }
}

class _AlbumCard extends StatelessWidget {
  const _AlbumCard(this.album, {super.key, required this.selected, required this.onTap});

  final CollectionSummary album;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      selected: selected,
      child: Container(
        width: 96,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: selected ? c.accentBlush : c.surface,
          border: Border.all(color: selected ? c.primary : c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.md),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 6, children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(PmRadius.sm),
              child: Stack(fit: StackFit.expand, children: [
                ColoredBox(color: c.surfaceContainer),
                albumFront(album),
                if (selected)
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
                      child: Icon(Symbols.check, size: 11, color: c.onPrimary),
                    ),
                  ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              album.collection.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PmText.labelSm.copyWith(color: c.onSurface),
            ),
          ),
        ]),
      ),
    );
  }
}
