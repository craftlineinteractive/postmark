import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../data/photo_library.dart';
import '../../l10n/l10n.dart';
import '../../stamp/template_catalog.dart';
import '../create/pick_photo.dart';
import '../create/stamp_draft.dart';
import '../explore/template_query.dart';
import '../explore/template_words.dart';

final _small = PmText.bodyMd.copyWith(fontSize: 11, height: 1.25, letterSpacing: 0);

class PhotoSelectionScreen extends ConsumerStatefulWidget {
  const PhotoSelectionScreen({super.key});

  @override
  ConsumerState<PhotoSelectionScreen> createState() => _PhotoSelectionScreenState();
}

class _PhotoSelectionScreenState extends ConsumerState<PhotoSelectionScreen> {
  PhotoLibrary get _library => ref.read(photoLibraryProvider);

  LibraryAccess? _access;
  List<LibraryAlbum> _albums = const [];
  LibraryAlbum? _album;
  PhotoFilter _filter = PhotoFilter.all;

  /// Null until the first page arrives.
  List<LibraryPhoto>? _photos;
  int _nextPage = 0;
  bool _more = true, _loading = false;

  /// Goes up with every new album or filter, so late pages of the old one are
  /// thrown away.
  int _request = 0;
  LibraryPhoto? _chosen;

  /// True while the chosen photo is copied into the app.
  bool _importing = false;

  late final _lifecycle = AppLifecycleListener(onResume: _refresh);

  @override
  void initState() {
    super.initState();
    _lifecycle;
    _open();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// Picks up photos taken, deleted or allowed meanwhile, without asking for
  /// access again. Leaves the grid alone when nothing changed.
  Future<void> _refresh() async {
    // Null: the first question is still open, and answering it resumes the app.
    if (_access == null) return;
    try {
      final access = await _library.currentAccess();
      final albums = access == LibraryAccess.denied ? const <LibraryAlbum>[] : await _library.albums();
      final album = albums.where((a) => a.id == _album?.id).firstOrNull ?? albums.firstOrNull;
      final request = _request;
      final first = album == null
          ? const <LibraryPhoto>[]
          : await _library.photos(albumId: album.id, filter: _filter, page: 0);
      if (!mounted || request != _request) return;
      final shown = _photos?.take(photoPageSize).map((p) => p.id);
      final same = access == _access && listEquals(shown?.toList(), [for (final p in first) p.id]);
      setState(() {
        _access = access;
        _albums = albums;
        _album = album;
        if (same) return;
        _request++;
        _photos = first;
        _nextPage = 1;
        _more = first.length == photoPageSize;
        _loading = false;
      });
    } catch (_) {
      // What is on screen is still the best there is.
    }
  }

  Future<void> _open() async {
    LibraryAccess access;
    var albums = const <LibraryAlbum>[];
    try {
      access = await _library.requestAccess();
      if (access != LibraryAccess.denied) albums = await _library.albums();
    } catch (_) {
      // Without the library the screen still offers the picker and the camera.
      access = LibraryAccess.denied;
    }
    if (!mounted) return;
    setState(() {
      _access = access;
      _albums = albums;
      _album = albums.firstOrNull;
    });
    await _reload();
  }

  Future<void> _reload() async {
    setState(() {
      _request++;
      _photos = _album == null ? const [] : null;
      _nextPage = 0;
      _more = _album != null;
      _loading = false;
    });
    await _loadPage();
  }

  Future<void> _loadPage() async {
    final album = _album;
    if (album == null || _loading || !_more) return;
    _loading = true;
    final request = _request;
    List<LibraryPhoto> page;
    try {
      page = await _library.photos(albumId: album.id, filter: _filter, page: _nextPage);
    } catch (_) {
      page = const [];
    }
    if (!mounted || request != _request) return;
    setState(() {
      _photos = [...?_photos, ...page];
      _nextPage++;
      _more = page.length == photoPageSize;
      _loading = false;
    });
  }

  Future<void> _pick() async {
    final photo = await pickPhoto(context, ref);
    if (photo != null && mounted) setState(() => _chosen = photo);
  }

  void _camera() => context.push('/create/camera');

  Future<void> _chooseAlbum() async {
    final choice = await showPmSheet<Object>(
      context,
      title: context.l10n.photoAlbums,
      handle: false,
      builder: (_) => _AlbumList(albums: _albums, current: _album, limited: _access == LibraryAccess.limited),
    );
    if (!mounted || choice == null) return;
    if (choice is LibraryAlbum) {
      _album = choice;
      await _reload();
    } else {
      await _library.manageLimited();
      if (mounted) await _refresh();
    }
  }

  void _cancel() {
    final navigator = Navigator.of(context);
    navigator.canPop() ? navigator.popUntil((route) => route.isFirst) : context.go('/home');
  }

  Future<void> _continue() async {
    if (_importing) return;
    final photo = _chosen!;
    setState(() => _importing = true);
    final stored = await importPhoto(context, ref, photo);
    if (!mounted) return;
    setState(() => _importing = false);
    if (stored == null) return;
    ref.read(stampDraftProvider.notifier).start(
          photo: stored,
          takenAt: photo.takenAt,
          templateId: ref.read(nextTemplateProvider),
        );
    unawaited(context.push('/create/format'));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final template = templateById(ref.watch(nextTemplateProvider) ?? templateCatalog.first.id);
    final photos = _photos;
    final all = _album == null || _album == _albums.first;

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(
          title: l.newStamp,
          small: true,
          inset: 20,
          actions: [
            PmPressable(
              onTap: _cancel,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 0, 6),
                child: Text(l.cancel, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
              ),
            ),
          ],
        ),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.axis == Axis.vertical && n.metrics.extentAfter < 600) _loadPage();
              return false;
            },
            child: CustomScrollView(slivers: [
              SliverPadding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
                    PmTimeline(
                      length: 360,
                      child: PmReveal(
                        start: 0,
                        length: 360,
                        dy: 8,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 2, children: [
                          Text(l.chooseYourPhoto, style: PmText.headlineLg.copyWith(color: c.onSurface)),
                          Text(l.chooseYourPhotoBody, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
                        ]),
                      ),
                    ),
                    _ChosenTemplate(template, onChange: () => context.go('/explore')),
                    IntrinsicHeight(
                      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 10, children: [
                        _Source(
                          icon: Symbols.photo_library,
                          title: l.chooseFromGallery,
                          body: l.selectFromPhotos,
                          highlight: true,
                          onTap: _pick,
                        ),
                        _Source(
                          icon: Symbols.photo_camera,
                          title: l.takeAPhoto,
                          body: l.captureNewMoment,
                          onTap: _camera,
                        ),
                      ]),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 10, children: [
                        Row(spacing: 8, children: [
                          Expanded(
                            child: Text(
                              all ? l.recentPhotos : libraryAlbumName(l, _album!.id),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: PmText.headlineMd.copyWith(color: c.onSurface),
                            ),
                          ),
                          _AlbumsButton(
                            label: all ? l.albums : libraryAlbumName(l, _album!.id),
                            onTap: _albums.isEmpty ? null : _chooseAlbum,
                          ),
                        ]),
                        Wrap(spacing: 6, runSpacing: 6, children: [
                          for (final (filter, label) in [
                            (PhotoFilter.all, l.filterAll),
                            (PhotoFilter.photos, l.photos),
                            (PhotoFilter.screenshots, l.screenshots),
                          ])
                            _FilterChip(
                              label: label,
                              selected: filter == _filter,
                              onTap: () {
                                if (filter == _filter) return;
                                _filter = filter;
                                _reload();
                              },
                            ),
                        ]),
                      ]),
                    ),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 10, 20, 24),
                sliver: photos == null || photos.isNotEmpty
                    ? SliverGrid.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: photos?.length ?? 0,
                        itemBuilder: (_, i) {
                          final photo = photos![i];
                          final selected = photo.id == _chosen?.id;
                          return _PhotoTile(
                            photo: photo,
                            label: l.photoTile(i + 1),
                            selected: selected,
                            onTap: () => setState(() => _chosen = selected ? null : photo),
                          );
                        },
                      )
                    : SliverToBoxAdapter(child: _NoPhotos(onGallery: _pick, onCamera: _camera)),
              ),
            ]),
          ),
        ),
        _Footer(
          chosen: _chosen,
          busy: _importing,
          onClear: () => setState(() => _chosen = null),
          onContinue: _continue,
        ),
      ]),
    );
  }
}

String libraryAlbumName(AppLocalizations l, String id) => switch (id) {
      'camera' => l.albumCamera,
      'favourites' => l.albumFavourites,
      'downloads' => l.albumDownloads,
      'screenshots' => l.screenshots,
      _ => l.albumRecent,
    };

class _ChosenTemplate extends StatelessWidget {
  const _ChosenTemplate(this.template, {required this.onChange});

  final StampTemplate template;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      constraints: const BoxConstraints(minHeight: 64),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Row(spacing: 12, children: [
        Container(
          width: 40,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.accentPeach.withValues(alpha: .8)),
            boxShadow: [cssShadow(6, 16, .12, spread: -6), cssShadow(2, 6, .05, spread: -1)],
          ),
          child: AspectRatio(
            aspectRatio: 3 / 4,
            child: Image.asset(template.sampleAsset, fit: BoxFit.cover, excludeFromSemantics: true),
          ),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              l.upper(l.yourSelectedTemplate),
              style: PmText.labelSm.copyWith(
                fontSize: 10,
                height: 1.5,
                letterSpacing: .5,
                color: c.onSurfaceVariant,
              ),
            ),
            Text(template.name, style: PmText.titleMd.copyWith(color: c.onSurface)),
            Text(templateWord(context.l10n, template.category), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
          ]),
        ),
        PmPressable(
          onTap: onChange,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 0, 4),
            child: Text(l.change, style: PmText.labelSm.copyWith(color: c.primary)),
          ),
        ),
      ]),
    );
  }
}

class _Source extends StatelessWidget {
  const _Source({
    required this.icon,
    required this.title,
    required this.body,
    this.highlight = false,
    required this.onTap,
  });

  final IconData icon;
  final String title, body;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Expanded(
      child: PmPressable(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          alignment: AlignmentDirectional.topStart,
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.md),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: highlight ? c.accentBlush : c.surfaceContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: highlight ? c.primary : c.onSurface),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: PmText.labelSm.copyWith(color: c.onSurface)),
                Text(body, style: _small.copyWith(color: c.onSurfaceVariant)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _AlbumsButton extends StatelessWidget {
  const _AlbumsButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: c.surfaceContainer,
          border: Border.all(color: c.outlineVariant),
          borderRadius: BorderRadius.circular(PmRadius.full),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PmText.labelSm.copyWith(color: c.onSurface),
            ),
          ),
          Icon(Symbols.expand_more, size: 16, color: c.onSurfaceVariant),
        ]),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      selected: selected,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? c.onSurface : c.surfaceContainer,
          borderRadius: BorderRadius.circular(PmRadius.full),
        ),
        child: Text(label, style: PmText.labelSm.copyWith(color: selected ? c.surface : c.onSurface)),
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.photo, required this.label, required this.selected, required this.onTap});

  final LibraryPhoto photo;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: 1,
      selected: selected,
      label: label,
      child: Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(PmRadius.sm),
          child: ColoredBox(
            color: c.surfaceContainer,
            child: Image(
              image: ResizeImage(photo.thumbnail, width: 360, height: 360, policy: ResizeImagePolicy.fit),
              fit: BoxFit.cover,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => Icon(Symbols.broken_image, size: 22, color: c.onSurfaceVariant),
            ),
          ),
        ),
        if (selected) ...[
          PositionedDirectional(
            start: -3,
            top: -3,
            end: -3,
            bottom: -3,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: c.primary, width: 2),
                borderRadius: BorderRadius.circular(PmRadius.sm + 3),
              ),
            ),
          ),
          PositionedDirectional(
            top: 6,
            end: 6,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(color: c.primary, shape: BoxShape.circle),
              child: Icon(Symbols.check, size: 13, color: c.onPrimary),
            ),
          ),
        ],
      ]),
    );
  }
}

class _NoPhotos extends StatelessWidget {
  const _NoPhotos({required this.onGallery, required this.onCamera});

  final VoidCallback onGallery, onCamera;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget button(String label, VoidCallback onTap, {bool solid = false}) => PmPressable(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: solid ? c.primary : c.surface,
              border: solid ? null : Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.full),
            ),
            child: Text(label, style: PmText.labelSm.copyWith(color: solid ? c.onPrimary : c.onSurface)),
          ),
        );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Column(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            shape: BoxShape.circle,
          ),
          child: Icon(Symbols.photo_library, size: 24, color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Text(l.noPhotosYet, style: PmText.headlineMd.copyWith(color: c.onSurface)),
        const SizedBox(height: 4),
        Text(
          l.noPhotosYetBody,
          textAlign: TextAlign.center,
          style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
          button(l.chooseFromGallery, onGallery, solid: true),
          button(l.takeAPhoto, onCamera),
        ]),
      ]),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.chosen, required this.busy, required this.onClear, required this.onContinue});

  final LibraryPhoto? chosen;
  final bool busy;
  final VoidCallback onClear, onContinue;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final photo = chosen;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16 + MediaQuery.viewPaddingOf(context).bottom * .5),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.outlineVariant)),
      ),
      child: Column(spacing: 10, children: [
        if (photo != null)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(spacing: 10, children: [
              Container(
                width: 40,
                height: 40,
                foregroundDecoration: BoxDecoration(
                  border: Border.all(color: c.outlineVariant),
                  borderRadius: BorderRadius.circular(PmRadius.sm),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(PmRadius.sm),
                  image: DecorationImage(image: photo.thumbnail, fit: BoxFit.cover),
                ),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.selectedPhoto, style: PmText.labelSm.copyWith(color: c.onSurface)),
                  Text(
                    l.photoSize('${photo.width}', '${photo.height}', photo.format),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _small.copyWith(color: c.onSurfaceVariant),
                  ),
                ]),
              ),
              PmIconButton(
                icon: Symbols.close,
                iconSize: 18,
                size: 32,
                color: c.onSurfaceVariant,
                label: l.removeSelectedPhoto,
                onTap: onClear,
              ),
            ]),
          ),
        PmPrimaryButton(
          label: l.continueLabel,
          icon: Symbols.arrow_forward,
          iconAfter: true,
          radius: PmRadius.full,
          disabled: PmButtonDisabled.grey,
          busy: busy,
          spinner: busy,
          onPressed: photo == null ? null : onContinue,
        ),
        Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 6, children: [
          Icon(Symbols.shield, size: 13, color: c.onSurfaceVariant),
          Flexible(
            child: Text(
              l.photoStaysOnDevice,
              style: PmText.labelSm.copyWith(fontSize: 11, height: 1, letterSpacing: 0, color: c.onSurfaceVariant),
            ),
          ),
        ]),
      ]),
    );
  }
}

/// Returns the chosen album, or `true` for "Choose more photos".
class _AlbumList extends StatelessWidget {
  const _AlbumList({required this.albums, required this.current, required this.limited});

  final List<LibraryAlbum> albums;
  final LibraryAlbum? current;
  final bool limited;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget row({
      required Object result,
      required String title,
      String? body,
      ImageProvider? cover,
      IconData icon = Symbols.folder,
      bool selected = false,
      bool divider = true,
    }) => PmPressable(
          onTap: () => Navigator.pop(context, result),
          scale: 1,
          selected: selected,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            decoration: divider
                ? BoxDecoration(border: Border(top: BorderSide(color: c.outlineVariant.withValues(alpha: .6))))
                : null,
            child: Row(spacing: 12, children: [
              Container(
                width: 40,
                height: 40,
                foregroundDecoration: BoxDecoration(
                  border: Border.all(color: c.outlineVariant),
                  borderRadius: BorderRadius.circular(PmRadius.sm),
                ),
                decoration: BoxDecoration(
                  color: c.surfaceContainer,
                  borderRadius: BorderRadius.circular(PmRadius.sm),
                  image: cover == null ? null : DecorationImage(image: cover, fit: BoxFit.cover),
                ),
                child: cover == null ? Icon(icon, size: 18, color: c.onSurfaceVariant) : null,
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: PmText.labelSm.copyWith(color: c.onSurface)),
                  if (body != null) Text(body, style: _small.copyWith(height: 1.5, color: c.onSurfaceVariant)),
                ]),
              ),
              if (selected) Icon(Symbols.check, size: 18, color: c.primary),
            ]),
          ),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final (i, album) in albums.indexed)
        row(
          result: album,
          title: libraryAlbumName(l, album.id),
          body: l.photoCount(album.count),
          cover: album.cover,
          selected: album.id == current?.id,
          divider: i > 0,
        ),
      if (limited) row(result: true, title: l.chooseMorePhotos, icon: Symbols.add_photo_alternate),
    ]);
  }
}
