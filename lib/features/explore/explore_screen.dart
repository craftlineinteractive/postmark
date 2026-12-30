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
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/template_catalog.dart';
import 'template_card.dart';
import 'template_query.dart';
import 'template_words.dart';

const _categories = [
  'All', 'Vintage', 'Travel', 'Floral', 'Minimal', 'Artistic', 'Memories', 'Cute', 'Special Moments', 'Nature', //
];
const _side = EdgeInsets.symmetric(horizontal: 20);

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  late final _search = TextEditingController(text: ref.read(templateQueryProvider).text);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(TemplateQuery query) => ref.read(templateQueryProvider.notifier).set(query);

  /// Starts from the current query: two quick taps can share one build.
  void _change(TemplateQuery Function(TemplateQuery) change) => _set(change(ref.read(templateQueryProvider)));

  void _open(String id) => context.push('/templates/$id');

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final query = ref.watch(templateQueryProvider);
    // Home and "Clear search" change the query without going through the field.
    ref.listen(templateQueryProvider, (_, next) {
      if (next.text != _search.text) _search.text = next.text;
    });
    final found = query.apply(templateCatalog, word: (w) => templateWord(l, w));

    return Column(children: [
      PmBrandHeader(
        trailing: PmPill(label: l.premium, icon: Symbols.auto_awesome, onTap: () => context.push('/premium')),
      ),
      Expanded(
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.only(top: 14, bottom: MediaQuery.paddingOf(context).bottom + 24),
          children: [
            Padding(
              padding: _side,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.upper(l.stampLibrary), style: PmText.labelMd.copyWith(color: c.onSurfaceVariant)),
                const SizedBox(height: 2),
                Text(l.exploreTitle, style: PmText.headlineLg.copyWith(color: c.onSurface)),
                const SizedBox(height: 2),
                Text(l.exploreSubtitle, style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant)),
                const SizedBox(height: 16),
                PmTextField(
                  controller: _search,
                  height: 48,
                  icon: Symbols.search,
                  iconSize: 18,
                  iconLeft: 14,
                  hint: l.searchTemplatesHint,
                  label: l.searchTemplatesLabel,
                  fill: c.surfaceLow,
                  padding: const EdgeInsetsDirectional.fromSTEB(40, 13, 40, 13),
                  textInputAction: TextInputAction.search,
                  onChanged: (text) => _change((q) => q.copyWith(text: text)),
                  trailing: query.text.isEmpty
                      ? null
                      : PmIconButton(
                          icon: Symbols.close,
                          label: l.clearSearch,
                          size: 26,
                          iconSize: 18,
                          color: c.onSurfaceVariant,
                          onTap: () => _change((q) => q.copyWith(text: '')),
                        ),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: _side,
              child: Row(spacing: 8, children: [
                for (final name in _categories)
                  PmChip(
                    label: templateWord(l, name),
                    selected: query.category == name,
                    onTap: () => _change((q) => q.copyWith(category: name)),
                  ),
              ]),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: _side,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  PmSegmented<String>(
                    style: PmSegmentedStyle.box,
                    options: [('All', l.filterAll), ('Free', l.free), ('Premium', l.premium)],
                    value: query.access,
                    onChanged: (access) => _change((q) => q.copyWith(access: access)),
                  ),
                  _SmallButton(
                    label: l.filter,
                    icon: Symbols.tune,
                    onTap: () => showPmSheet<void>(
                      context,
                      title: l.filterAndSort,
                      handle: false,
                      gap: 16,
                      builder: (_) => _FilterSheet(initial: query, onApply: _set),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: _side,
              child: _EditorsPick(
                onExplore: () => _set(const TemplateQuery(category: 'Travel')),
                onOpen: _open,
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: _side,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(l.exploreDesigns, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                  ),
                  Text(l.designCount(found.length), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (found.isEmpty)
              Padding(
                padding: _side,
                child: _NoResults(onClear: () => _set(TemplateQuery(sort: query.sort))),
              ),
            for (var i = 0; i < found.length; i += 2)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, i + 2 < found.length ? 12 : 0),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (var j = i; j < i + 2; j++) ...[
                    if (j > i) const SizedBox(width: 12),
                    Expanded(
                      child: j < found.length
                          ? TemplateGalleryCard(found[j], onTap: () => _open(found[j].id))
                          : const SizedBox(),
                    ),
                  ],
                ]),
              ),
            const SizedBox(height: 20),
            Padding(
              padding: _side,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.freshlyAdded, style: PmText.headlineMd.copyWith(color: c.onSurface)),
                const SizedBox(height: 2),
                Text(l.freshlyAddedBody, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
                for (final t in templateCatalog.where((t) => t.fresh))
                  PmPressable(
                    onTap: () => _open(t.id),
                    scale: .95,
                    child: SizedBox(
                      width: 112,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        TemplateArt(t, style: TemplateArtStyle.fresh),
                        const SizedBox(height: 6),
                        Text(t.name, style: PmText.labelSm.copyWith(color: c.onSurface)),
                      ]),
                    ),
                  ),
              ]),
            ),
          ],
        ),
      ),
    ]);
  }
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.label,
    required this.onTap,
    this.icon,
    this.radius = PmRadius.md,
    this.color,
    this.lineHeight,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final double radius;
  final double? lineHeight;

  /// For the text and the border; null is the plain grey outline.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: color == null ? 12 : 16, vertical: 6),
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: color ?? c.outlineVariant),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 16, color: c.onSurface), const SizedBox(width: 6)],
          Flexible(child: Text(label, style: PmText.labelSm.copyWith(color: color ?? c.onSurface, height: lineHeight))),
        ]),
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Column(children: [
        Text(l.noStampsFound, style: PmText.titleMd.copyWith(color: c.onSurface)),
        const SizedBox(height: 8),
        Text(
          l.noStampsFoundBody,
          textAlign: TextAlign.center,
          style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        _SmallButton(label: l.clearSearch, onTap: onClear, radius: PmRadius.sm, color: c.primary, lineHeight: 2),
      ]),
    );
  }
}

class _EditorsPick extends StatelessWidget {
  const _EditorsPick({required this.onExplore, required this.onOpen});

  final VoidCallback onExplore;
  final void Function(String id) onOpen;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final ink = c.onSurfaceVariant.withValues(alpha: .2);

    Widget stamp({
      required String id,
      required double width,
      required double turns,
      required String photo,
      required String place,
      required Color border,
      required Color color,
      required Color dot,
      required double dotSize,
      required double gap,
      required List<BoxShadow> shadows,
    }) => Transform.rotate(
          angle: turns * 3.14159265 / 180,
          child: PmPressable(
            onTap: () => onOpen(id),
            child: Container(
              width: width,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: c.surface, border: Border.all(color: border), boxShadow: shadows),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AspectRatio(aspectRatio: 4 / 3, child: SamplePhoto(photo)),
                SizedBox(height: gap),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(
                    place,
                    textScaler: TextScaler.noScaling,
                    style: PmText.labelSm.copyWith(fontSize: 7, height: 1.5, letterSpacing: .35, color: color),
                  ),
                  Container(
                    width: dotSize,
                    height: dotSize,
                    decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                  ),
                ]),
              ]),
            ),
          ),
        );

    return Container(
      padding: const EdgeInsets.all(14),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.lg),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.upper(l.editorsPick), style: PmText.labelMd.copyWith(color: c.primary)),
            const SizedBox(height: 6),
            BalancedText(l.editorsPickTitle, style: PmText.headlineMd.copyWith(color: c.onSurface)),
            const SizedBox(height: 6),
            Text(l.editorsPickBody, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
            const SizedBox(height: 10),
            _SmallButton(label: l.exploreCollection, onTap: onExplore, radius: PmRadius.sm, lineHeight: 2),
          ]),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 124,
          height: 128,
          child: LeftToRight(child: Stack(clipBehavior: Clip.none, children: [
            PositionedDirectional(
              end: -8,
              top: -8,
              child: CustomPaint(
                size: const Size.square(64),
                painter: InkPainter(
                  progress: kAlwaysCompleteAnimation,
                  viewBox: 64,
                  paintLines: (_, pen) => pen
                    ..circle(const Offset(32, 32), 24, ink, 1, dash: 3, gap: 2.5)
                    ..circle(const Offset(32, 32), 16, ink, .75),
                ),
              ),
            ),
            PositionedDirectional(
              start: 0,
              top: 8,
              child: stamp(
                id: 'somewhere-beautiful',
                width: 124,
                turns: -6,
                photo: 'mountain_lake',
                place: 'BANFF',
                border: c.accentSage,
                color: c.onSurface,
                dot: c.accentSage,
                dotSize: 4,
                gap: 2,
                shadows: [cssDropShadow(6, 12, .07), cssDropShadow(2, 4, .04)],
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 24, top: 16),
                child: stamp(
                  id: 'coastal-post',
                  width: 80,
                  turns: 3,
                  photo: 'amalfi_steps',
                  place: 'AMALFI',
                  border: c.accentPeach,
                  color: c.primary,
                  dot: c.accent,
                  dotSize: 6,
                  gap: 4,
                  shadows: [cssDropShadow(12, 20, .10), cssDropShadow(2, 6, .05)],
                ),
              ),
            ),
          ])),
        ),
      ]),
    );
  }
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.initial, required this.onApply});

  final TemplateQuery initial;
  final ValueChanged<TemplateQuery> onApply;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late var _draft = widget.initial;

  void _finish(TemplateQuery query) {
    widget.onApply(query);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget group(String title, List<String> options, String value, TemplateQuery Function(String) pick) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.l10n.upper(title), style: PmText.labelMd.copyWith(color: c.onSurfaceVariant)),
            const SizedBox(height: 6),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final option in options)
                PmChip(
                  label: templateWord(l, option),
                  selected: option == value,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  onTap: () => setState(() => _draft = pick(option)),
                ),
            ]),
          ]),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      group(l.format, const ['All', 'Portrait', 'Landscape', 'Square', 'Circle'], _draft.format,
          (v) => _draft.copyWith(format: v)),
      group(l.style, const ['Vintage', 'Modern', 'Artistic', 'Minimal', 'Decorative'], _draft.style,
          (v) => _draft.copyWith(style: v == _draft.style ? 'All' : v)),
      group(l.sortBy, const ['Popular', 'Newest', 'Recently Added'], _draft.sort, (v) => _draft.copyWith(sort: v)),
      Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(spacing: 12, children: [
          Expanded(
            child: PmOutlineButton(
              label: l.clearAll,
              onPressed: () => _finish(widget.initial.copyWith(format: 'All', style: 'All', sort: 'Popular')),
            ),
          ),
          Expanded(child: PmPrimaryButton(label: l.apply, height: 48, onPressed: () => _finish(_draft))),
        ]),
      ),
    ]);
  }
}
