import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/widgets/left_to_right.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/balanced_text.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_view.dart';
import '../../stamp/template_catalog.dart';
import '../explore/template_query.dart';

const _degree = 3.14159265 / 180;
final _subShadow = [cssDropShadow(8, 16, .08), cssDropShadow(2, 5, .04)];

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    void explore([String category = 'All']) {
      ref.read(templateQueryProvider.notifier).set(TemplateQuery(category: category));
      context.go('/explore');
    }

    // The tab stays alive, so this plays once each time the app starts.
    return PmTimeline(
      length: 860,
      child: Column(children: [
        PmReveal(
          start: 0,
          length: 320,
          curve: Curves.easeOut,
          child: PmBrandHeader(
            trailing: PmPill(
              label: l.premium,
              icon: Symbols.auto_awesome,
              onTap: () => context.push('/premium'),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.only(top: 14, bottom: MediaQuery.paddingOf(context).bottom + 16),
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: PmReveal(start: 80, length: 420, dy: 12, child: _Greeting()),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _Hero(onExplore: explore),
              ),
              const SizedBox(height: 20),
              PmReveal(start: 420, length: 400, curve: Curves.easeOut, child: _Styles(onOpen: explore)),
              const SizedBox(height: 20),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: _YourCollection()),
            ],
          ),
        ),
      ]),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(l.yourMemoryStudio.toUpperCase(), style: PmText.labelMd.copyWith(color: c.onSurfaceVariant)),
      const SizedBox(height: 4),
      BalancedText(l.homeTitle, style: PmText.headlineLg.copyWith(color: c.onSurface)),
      const SizedBox(height: 4),
      Text(l.homeSubtitle, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
    ]);
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.lg),
      ),
      child: Row(children: [
        const SizedBox(width: 136, height: 164, child: LeftToRight(child: _HeroArt())),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            BalancedText(l.nextMemoryAwaits, style: PmText.headlineMd.copyWith(color: c.onSurface)),
            const SizedBox(height: 12),
            PmPrimaryButton(
              label: l.createStamp,
              icon: Symbols.add,
              height: 48,
              gap: 6,
              shadow: PmShadows.sm,
              onPressed: () => context.push('/create/photo'),
            ),
            const SizedBox(height: 8),
            PmTextLink(l.exploreTemplates, onTap: onExplore, color: c.onSurfaceVariant, underlined: true),
          ]),
        ),
      ]),
    );
  }
}

class _HeroArt extends StatelessWidget {
  const _HeroArt();

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final ink = c.onSurfaceVariant.withValues(alpha: .2);
    Text print(String text, double size) =>
        Text(text, style: TextStyle(fontSize: size, height: 1.5, letterSpacing: size * .05));
    Widget dot(double size, Color color) =>
        Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));

    return Stack(clipBehavior: Clip.none, children: [
      PositionedDirectional(
        start: -8,
        top: -8,
        child: CustomPaint(
          size: const Size.square(96),
          painter: InkPainter(
            progress: PmTimeline.of(context, 340, 520),
            viewBox: 96,
            paintLines: (_, pen) => pen
              ..circle(const Offset(42, 42), 30, ink, 1, dash: 3, gap: 2.5)
              ..circle(const Offset(42, 42), 21, ink, .75),
          ),
        ),
      ),
      Center(
        child: PmReveal(
          start: 160,
          length: 480,
          dy: 12,
          child: Transform.translate(
            offset: const Offset(-8, 0),
            child: Transform.rotate(
              angle: -2 * _degree,
              child: PaperStamp(
                width: 104,
                padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 10),
                pitch: 10,
                notchRadius: 2.6,
                frameColor: c.accentPeach,
                mat: c.surfaceLow,
                shadows: [cssDropShadow(14, 24, .11), cssDropShadow(3, 8, .06)],
                photo: const SamplePhoto('coastal_terrace'),
                footerGap: 4,
                footer: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [print('AUG 19', 8), dot(6, c.accent)],
                ),
              ),
            ),
          ),
        ),
      ),
      PositionedDirectional(
        end: 0,
        bottom: 8,
        child: PmReveal(
          start: 260,
          length: 440,
          dy: 12,
          child: Transform.rotate(
            angle: 6 * _degree,
            child: PaperStamp(
              width: 76,
              padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 6, 8),
              pitch: 10,
              notchRadius: 2.2,
              photoAspect: 4 / 3,
              frameColor: c.accentButter,
              framePadding: 2,
              mat: c.surfaceLow,
              shadows: _subShadow,
              photo: const SamplePhoto('pastel_street'),
              footerGap: 2,
              footer: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [print('07', 7), dot(4, c.accentButter)],
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.action, required this.onAction});

  final String title, action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
      Expanded(child: Text(title, style: PmText.headlineMd.copyWith(color: c.onSurface))),
      PmTextLink(action, onTap: onAction),
    ]);
  }
}

class _Styles extends StatelessWidget {
  const _Styles({required this.onOpen});

  final void Function(String category) onOpen;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Text print(String text, {Color? color, double tracking = .05}) => Text(
          text,
          maxLines: 1,
          style: PmText.labelSm.copyWith(
            fontSize: 8,
            height: 1.5,
            letterSpacing: 8 * tracking,
            color: color ?? c.onSurfaceVariant,
          ),
        );
    Widget dot(double size, Color color, {double? width}) => Container(
          width: width ?? size,
          height: size,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(PmRadius.full)),
        );

    return Column(children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: _SectionTitle(title: l.findYourStyle, action: l.seeAll, onAction: () => onOpen('All')),
      ),
      const SizedBox(height: 10),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
          _StyleTile(
            name: l.styleVintage,
            onTap: () => onOpen('Vintage'),
            paper: c.surfaceLow,
            photo: 'cafe_table',
            photoBorder: c.accentButter,
            photoPadding: 2,
            footer: [print('1924'), dot(4, c.accentButter)],
          ),
          _StyleTile(
            name: l.styleTravel,
            onTap: () => onOpen('Travel'),
            photo: 'mountain_lake',
            photoAspect: 3 / 4,
            photoBorder: c.outlineVariant,
            header: [print('POST', color: c.primary, tracking: .1), dot(2, c.accentPeach, width: 10)],
          ),
          _StyleTile(
            name: l.styleFloral,
            premium: true,
            onTap: () => context.push('/templates/little-blooms'),
            paper: c.surfaceLow,
            dashed: c.accentSage,
            photo: 'floral_bouquet',
            photoAspect: 3 / 4,
            footer: [print('FLORA'), dot(6, c.accentSage)],
          ),
          _StyleTile(
            name: l.styleMinimal,
            onTap: () => onOpen('Minimal'),
            padding: 8,
            photo: 'pastel_street',
            footerRule: true,
            footer: [print('NO. 04', color: c.onSurface, tracking: 0)],
          ),
        ]),
      ),
    ]);
  }
}

class _StyleTile extends StatelessWidget {
  const _StyleTile({
    required this.name,
    required this.onTap,
    required this.photo,
    this.photoAspect,
    this.photoBorder,
    this.photoPadding = 0,
    this.paper,
    this.dashed,
    this.padding = 6,
    this.header,
    this.footer,
    this.footerRule = false,
    this.premium = false,
  });

  final String name, photo;
  final VoidCallback onTap;

  /// Null fills the 4:5 tile; otherwise the photo makes the tile taller.
  final double? photoAspect;
  final Color? photoBorder, paper, dashed;
  final double photoPadding, padding;
  final List<Widget>? header, footer;
  final bool footerRule, premium;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    Widget line(List<Widget> children) =>
        LeftToRight(child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: children));

    Widget image = SamplePhoto(photo);
    if (photoAspect != null) image = AspectRatio(aspectRatio: photoAspect!, child: image);
    image = Container(
      padding: EdgeInsets.all(photoPadding),
      decoration: BoxDecoration(
        color: c.surface,
        border: photoBorder == null ? null : Border.all(color: photoBorder!),
      ),
      child: image,
    );
    if (photoAspect == null) image = Expanded(child: image);

    final paperColor = paper ?? c.surface;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: SizedBox(
        width: 92,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: paperColor,
              border: dashed == null ? Border.all(color: c.outlineVariant) : null,
              boxShadow: _subShadow,
            ),
            child: DashedBorder(
              color: dashed,
              child: Padding(
                padding: EdgeInsets.all(padding + 1),
                child: SizedBox(
                  height: photoAspect == null ? 115 - 2 * (padding + 1) : null,
                  child: MediaQuery.withNoTextScaling(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      if (header != null) Padding(padding: const EdgeInsets.only(bottom: 2), child: line(header!)),
                      image,
                      if (footer != null)
                        Container(
                          padding: const EdgeInsets.only(top: 4),
                          decoration: footerRule
                              ? BoxDecoration(
                                  border: Border(top: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
                                )
                              : null,
                          child: line(footer!),
                        ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: Text(name, style: PmText.labelSm.copyWith(color: c.onSurface))),
            if (premium) Icon(Symbols.workspace_premium, size: 13, color: c.primary, semanticLabel: context.l10n.premium),
          ]),
        ]),
      ),
    );
  }
}

class _YourCollection extends ConsumerWidget {
  const _YourCollection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final albums = ref.watch(recentAlbumsProvider).value ?? const <CollectionSummary>[];
    final unsorted = ref.watch(unsortedProvider).value ?? const <Stamp>[];
    final latest = [for (final a in albums) ...a.latest.take(1), ...unsorted.take(1)].firstOrNull;
    final stamps = albums.fold(0, (sum, a) => sum + a.stampCount);
    void openAll() => context.go('/collections');

    return Column(children: [
      _SectionTitle(title: l.yourCollection, action: l.viewAll, onAction: openAll),
      const SizedBox(height: 10),
      PmPressable(
        onTap: openAll,
        scale: 1,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: c.surfaceLow,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.md),
          ),
          child: Row(children: [
            _OpenAlbum(
              photo: latest == null
                  ? const SamplePhoto('friends_pier')
                  : Image(image: ref.watch(imageProviderFor)(latest.design), fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  switch ((albums.length, unsorted.length)) {
                    (0, 0) => l.memoriesWillLiveHere,
                    (0, final n) => l.unsortedStampCount(n),
                    (final n, _) => l.albumsAndStamps(l.albumCount(n), l.stampCount(stamps)),
                  },
                  style: PmText.bodyMd.copyWith(color: c.onSurface),
                ),
                const SizedBox(height: 4),
                PmTextLink(l.createCollection, onTap: () => context.push('/collections/new')),
              ]),
            ),
          ]),
        ),
      ),
    ]);
  }
}

class _OpenAlbum extends StatelessWidget {
  const _OpenAlbum({required this.photo});

  final Widget photo;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      width: 80,
      height: 56,
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.xs),
      ),
      child: Row(children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: DashedBorder(color: c.outlineVariant, radius: PmRadius.xs, child: const SizedBox.expand()),
          ),
        ),
        Container(width: 1, color: c.outlineVariant),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(border: Border.all(color: c.accentPeach.withValues(alpha: .7))),
                  child: AspectRatio(aspectRatio: 4 / 3, child: photo),
                ),
                Container(height: 2, width: 24, color: c.outlineVariant),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
