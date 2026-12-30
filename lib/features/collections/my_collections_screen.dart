import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_menu.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_view.dart';
import 'album_book.dart';
import 'album_cover.dart';
import 'album_form_sheet.dart';
import 'change_cover_sheet.dart';
import 'collection_tiles.dart';
import 'time_ago.dart';

enum _Action { rename, cover, favourite, delete }

/// Every album, with search, sorting and the stamps that have no album yet.
class MyCollectionsScreen extends ConsumerStatefulWidget {
  const MyCollectionsScreen({super.key});

  @override
  ConsumerState<MyCollectionsScreen> createState() => _MyCollectionsScreenState();
}

class _MyCollectionsScreenState extends ConsumerState<MyCollectionsScreen> {
  final _search = TextEditingController();
  CollectionSort _sort = CollectionSort.recent;
  PmView _view = PmView.grid;

  /// Shown until the first result of a new search or sorting arrives.
  List<CollectionSummary> _last = const [];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final name = await showAlbumFormSheet(context);
    if (name != null && mounted) showPmToast(context, context.l10n.createdNamed(name));
  }

  Future<void> _options(CollectionSummary album) async {
    final l = context.l10n;
    final c = album.collection;
    final action = await showPmSheet<_Action>(
      context,
      title: c.name,
      builder: (context) {
        void choose(_Action action) => Navigator.pop(context, action);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
          PmSheetRow(icon: Symbols.edit, label: l.rename, onTap: () => choose(_Action.rename)),
          PmSheetRow(icon: Symbols.photo_library, label: l.changeCover, onTap: () => choose(_Action.cover)),
          PmSheetRow(
            icon: Symbols.favorite,
            iconColor: context.pm.primary,
            label: c.favourite ? l.removeFavourite : l.favourite,
            onTap: () => choose(_Action.favourite),
          ),
          const PmMenuDivider(),
          PmSheetRow(
            icon: Symbols.delete,
            color: context.pm.error,
            label: l.deleteAlbum,
            onTap: () => choose(_Action.delete),
          ),
        ]);
      },
    );
    if (action == null || !mounted) return;
    await toastResult(context, () async {
      final albums = ref.read(collectionRepositoryProvider);
      switch (action) {
        case _Action.rename:
          final name = await showAlbumFormSheet(context, album: c);
          return name == null ? null : l.renamedTo(name);
        case _Action.cover:
          return await changeCover(context, ref, album) ? l.updatedCover(c.name) : null;
        case _Action.favourite:
          await albums.update(c.copyWith(favourite: !c.favourite));
          return c.favourite ? l.removedFromFavourites : l.addedToFavourites(c.name);
        case _Action.delete:
          final sure = await showPmConfirm(
            context,
            title: l.deleteAlbumTitle,
            body: l.deleteAlbumBody(album.stampCount),
            confirm: l.delete,
          );
          if (!sure) return null;
          await albums.delete(c.id);
          return l.albumDeleted(album.stampCount);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final query = _search.text.trim();
    final all = ref.watch(recentAlbumsProvider).value;
    final found = ref.watch(albumsProvider((sort: _sort, text: query))).value;
    final albums = _last = found ?? _last;
    final unsorted = ref.watch(unsortedProvider).value ?? const [];

    void open(CollectionSummary album) => context.push('/collections/${album.collection.id}');

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBrandHeader(
          trailing: PmPressable(
            onTap: _create,
            scale: .95,
            label: l.createNewCollection,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.accentBlush,
                border: Border.all(color: c.accentPeach.withValues(alpha: .6)),
                shape: BoxShape.circle,
              ),
              child: Icon(Symbols.add, size: 20, color: c.primary),
            ),
          ),
        ),
        Expanded(
          child: CustomScrollView(slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 14),
              sliver: SliverToBoxAdapter(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(l.myCollections, style: PmText.displayLgMobile.copyWith(color: c.onSurface)),
                      ),
                      if (all != null)
                        Text(
                          l.albumsAndStamps(
                            l.albumCount(all.length),
                            l.stampCount(all.fold(0, (sum, a) => sum + a.stampCount)),
                          ),
                          style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                        ),
                    ],
                  ),
                  Row(spacing: 8, children: [
                    Expanded(
                      child: PmTextField(
                        controller: _search,
                        label: l.searchCollections,
                        hint: l.searchCollections,
                        icon: Symbols.search,
                        iconSize: 18,
                        iconLeft: 10,
                        height: 40,
                        fill: c.surfaceLow,
                        style: PmText.bodyMd.copyWith(fontSize: 14, height: 20 / 14),
                        padding: EdgeInsetsDirectional.fromSTEB(33, 10, query.isEmpty ? 10 : 36, 10),
                        textInputAction: TextInputAction.search,
                        onChanged: (_) => setState(() {}),
                        trailing: _search.text.isEmpty
                            ? null
                            : PmIconButton(
                                icon: Symbols.close,
                                label: l.clearSearch,
                                size: 24,
                                iconSize: 16,
                                color: c.onSurfaceVariant,
                                onTap: () => setState(_search.clear),
                              ),
                      ),
                    ),
                    PmViewSwitch(
                      views: const [PmView.grid, PmView.list],
                      value: _view,
                      onChanged: (view) => setState(() => _view = view),
                    ),
                    PmSortButton<CollectionSort>(
                      hint: l.sortCollections,
                      options: [
                        (CollectionSort.recent, l.sortRecentLong, l.sortRecent),
                        (CollectionSort.newest, l.sortNewest, l.sortNewest),
                        (CollectionSort.alphabetical, l.sortAlphabetical, l.sortAlphabeticalShort),
                      ],
                      value: _sort,
                      onChanged: (sort) => setState(() => _sort = sort),
                    ),
                  ]),
                ]),
              ),
            ),
            if (found != null && albums.isEmpty)
              SliverPadding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 0),
                sliver: SliverToBoxAdapter(child: _NoAlbums(query: query, onCreate: _create)),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: TileSliver(
                  count: albums.length,
                  list: _view == PmView.list,
                  pictureAspect: 5 / 4,
                  tile: (_, i) => _AlbumCard(
                    albums[i],
                    onOpen: () => open(albums[i]),
                    onOptions: () => _options(albums[i]),
                  ),
                  row: (_, i) => TileRow(
                    thumbnail: _Thumbnail(albums[i]),
                    text: _text(context, albums[i]),
                    optionsLabel: l.collectionOptions(albums[i].collection.name),
                    onOpen: () => open(albums[i]),
                    onOptions: () => _options(albums[i]),
                  ),
                ),
              ),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 16, 20, MediaQuery.paddingOf(context).bottom + 24),
              sliver: SliverToBoxAdapter(
                child: unsorted.isEmpty
                    ? null
                    : _Unsorted(unsorted, onOrganize: () => context.push('/collections/unsorted')),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

TileText _text(BuildContext context, CollectionSummary album, {bool heart = true}) => TileText(
      title: album.collection.name,
      favourite: heart && album.collection.favourite,
      subtitle: context.l10n.albumsAndStamps(
        context.l10n.stampCount(album.stampCount),
        timeAgo(context.l10n, album.collection.updatedAt),
      ),
    );

class _AlbumCard extends StatelessWidget {
  const _AlbumCard(this.album, {required this.onOpen, required this.onOptions});

  final CollectionSummary album;
  final VoidCallback onOpen, onOptions;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final collection = album.collection;
    BoxDecoration round(double edge) => BoxDecoration(
          color: c.surface.withValues(alpha: .9),
          border: Border.all(color: c.outlineVariant.withValues(alpha: edge)),
          shape: BoxShape.circle,
        );
    return Stack(children: [
      PmPressable(
        onTap: onOpen,
        scale: .98,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 6, children: [
          Expanded(
            child: AlbumBook(
              tint: collection.tint,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 9, 9, 9),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  height: 28,
                  child: collection.favourite
                      ? Center(
                          widthFactor: 1,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: round(.7),
                            child: Icon(
                              Symbols.favorite,
                              size: 14,
                              fill: 1,
                              color: c.primary,
                              semanticLabel: l.favourited,
                            ),
                          ),
                        )
                      : null,
                ),
                Expanded(
                  child: Center(
                    child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
                      MiniPrint(
                        width: 80,
                        height: 96,
                        offset: const Offset(-16, 4),
                        degrees: -6,
                        child: albumBack(album),
                      ),
                      MiniPrint(
                        width: 80,
                        height: 96,
                        offset: const Offset(12, -4),
                        degrees: 3,
                        child: albumFront(album),
                      ),
                    ]),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: c.surface.withValues(alpha: .85),
                    border: Border.all(color: c.outlineVariant.withValues(alpha: .7)),
                    borderRadius: BorderRadius.circular(PmRadius.sm),
                  ),
                  child: Text(
                    album.tag(context.l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                  ),
                ),
              ]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: _text(context, album, heart: false),
          ),
        ]),
      ),
      PositionedDirectional(
        top: 9,
        end: 9 + AlbumBook.pages,
        child: PmPressable(
          onTap: onOptions,
          scale: .95,
          label: l.collectionOptions(collection.name),
          child: Container(
            width: 28,
            height: 28,
            decoration: round(.8),
            child: Icon(Symbols.more_vert, size: 16, color: c.onSurface),
          ),
        ),
      ),
    ]);
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail(this.album);

  final CollectionSummary album;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      width: 56,
      height: 64,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: albumTint(c, album.collection.tint),
        borderRadius: BorderRadius.circular(PmRadius.sm),
      ),
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.sm),
      ),
      child: Stack(alignment: Alignment.center, children: [
        MiniPrint(width: 36, height: 44, offset: const Offset(-6, 0), degrees: -6, child: albumBack(album)),
        MiniPrint(width: 36, height: 44, offset: const Offset(6, 0), degrees: 3, child: albumFront(album)),
      ]),
    );
  }
}

class _NoAlbums extends StatelessWidget {
  const _NoAlbums({required this.query, required this.onCreate});

  final String query;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Column(spacing: 12, children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: c.accentBlush,
            border: Border.all(color: c.accentPeach.withValues(alpha: .5)),
            shape: BoxShape.circle,
          ),
          child: Icon(Symbols.photo_album, size: 24, color: c.primary),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 240),
          child: Column(spacing: 4, children: [
            Text(
              l.noAlbumsTitle,
              textAlign: TextAlign.center,
              style: PmText.headlineMd.copyWith(color: c.onSurface),
            ),
            Text(
              query.isEmpty ? l.noAlbumsBody : l.noAlbumsMatch(query),
              textAlign: TextAlign.center,
              style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: PmPressable(
            onTap: onCreate,
            scale: .95,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(PmRadius.full)),
              child: Text(l.createCollectionButton, style: PmText.labelSm.copyWith(color: c.onPrimary)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Unsorted extends StatelessWidget {
  const _Unsorted(this.stamps, {required this.onOrganize});

  final List<Stamp> stamps;
  final VoidCallback onOrganize;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return DashedBorder(
      color: c.outlineVariant,
      radius: PmRadius.md,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: c.surfaceLow, borderRadius: BorderRadius.circular(PmRadius.md)),
        child: Row(spacing: 12, children: [
          SizedBox(
            width: 48,
            height: 44,
            child: Stack(clipBehavior: Clip.none, children: [
              for (var i = min(stamps.length, 2) - 1; i >= 0; i--)
                PositionedDirectional(
                  start: i == 0 ? 14 : 0,
                  top: i == 0 ? 0 : 4,
                  child: MiniPrint(
                    width: 32,
                    height: 36,
                    degrees: i == 0 ? 6 : -6,
                    child: StampView.photoOnly(design: stamps[i].design),
                  ),
                ),
            ]),
          ),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(spacing: 6, children: [
                Flexible(
                  child: Text(
                    l.unsorted,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.titleMd.copyWith(color: c.onSurface),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: c.surfaceHigh,
                    borderRadius: BorderRadius.circular(PmRadius.full),
                  ),
                  child: Text('${stamps.length}', style: PmText.labelSm.copyWith(color: c.onSurface)),
                ),
              ]),
              Text(
                l.unsortedBody,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
              ),
            ]),
          ),
          PmPressable(
            onTap: onOrganize,
            scale: .95,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: c.surface,
                border: Border.all(color: c.outlineVariant),
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Text(l.organize, style: PmText.labelSm.copyWith(color: c.onSurface)),
            ),
          ),
        ]),
      ),
    );
  }
}
