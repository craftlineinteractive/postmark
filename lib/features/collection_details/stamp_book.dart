import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../data/models.dart';
import '../../l10n/l10n.dart';
import '../collections/album_book.dart';
import 'stamp_tile.dart';

/// One side of an opening: [start] is the left page, or the right one when
/// reading from right to left.
typedef _Page = ({int opening, bool start});

/// An open book. Its first opening is a title page and two stamps; each later
/// one holds four. Pages turn with a swipe or the buttons below.
class StampBook extends StatefulWidget {
  const StampBook({
    super.key,
    required this.title,
    required this.description,
    required this.tint,
    required this.stamps,
    required this.room,
    required this.onOpen,
    required this.onOptions,
  });

  final String title, description;
  final int tint;

  /// At least one.
  final List<Stamp> stamps;

  /// The height left for the book and its buttons.
  final double room;
  final ValueChanged<Stamp> onOpen, onOptions;

  @override
  State<StampBook> createState() => _StampBookState();
}

class _StampBookState extends State<StampBook> with SingleTickerProviderStateMixin {
  static const _border = 3.0, _controls = 40.0, _gap = 12.0;
  static const _turn = Duration(milliseconds: 520);

  /// A flick this fast turns the page, in pixels a second.
  static const _flick = 500;

  /// Where the book is open: 1.5 is half way from the second opening to the
  /// third.
  late final _place = AnimationController.unbounded(vsync: this)..addListener(_moved);

  /// While pages turn they are pictures of themselves: drawing the stamps'
  /// soft shadows anew for every frame is too slow.
  final _pictures = SnapshotController();

  void _moved() => _pictures.allowSnapshotting = _place.value != _place.value.roundToDouble();

  /// The opening shown, or being turned to.
  int _opening = 0;

  double _dragged = 0, _dragFrom = 0;

  int get _last => (max(0, widget.stamps.length - 2) / 4).ceil();

  @override
  void didUpdateWidget(StampBook old) {
    super.didUpdateWidget(old);
    _pictures.clear();
    if (_opening <= _last) return;
    _opening = _last;
    _place.value = _last.toDouble();
  }

  @override
  void dispose() {
    _place.dispose();
    _pictures.dispose();
    super.dispose();
  }

  void _go(int opening, {Curve curve = Curves.easeInOut}) {
    setState(() => _opening = opening.clamp(0, _last));
    if (MediaQuery.disableAnimationsOf(context)) {
      _place.value = _opening.toDouble();
      return;
    }
    final way = (_opening - _place.value).abs();
    // Never slower for being further, and a short way back is quick.
    _place.animateTo(_opening.toDouble(), duration: _turn * way.clamp(.35, 1), curve: curve);
  }

  void _dragStart(DragStartDetails _) {
    _place.stop();
    _dragged = 0;
    _dragFrom = _place.value;
  }

  /// [share] of the book's width, forwards.
  void _drag(double share) {
    _dragged += share;
    if (MediaQuery.disableAnimationsOf(context)) return;
    _place.value = (_dragFrom + _dragged).clamp(max(0.0, _opening - 1.0), min(_last, _opening + 1).toDouble());
  }

  void _dragEnd(double speed) {
    final still = MediaQuery.disableAnimationsOf(context);
    final int to;
    if (speed.abs() > _flick) {
      to = _opening + speed.sign.toInt();
    } else if (still) {
      to = _opening + (_dragged.abs() > .25 ? _dragged.sign.toInt() : 0);
    } else {
      to = _place.value.round();
    }
    _go(to, curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final c = context.pm;
        final width = (box.maxWidth - 2 * _border) / 2;
        final free = widget.room - _controls - _gap;
        // Too low a screen scrolls, with pages of a good shape.
        // Larger text, two lines a stamp, makes them taller.
        final text = 2 * (MediaQuery.textScalerOf(context).scale(31) - 31);
        final fits = free >= width * 2.2 + text;
        final height = (fits ? min(free, width * 2.6 + text) : width * 2.4 + text) - 2 * _border;
        final page = Size(width, height);
        final forwards = Directionality.of(context) == TextDirection.rtl ? 1.0 : -1.0;

        // This opening and its neighbours, and all that a turn passes.
        final from = max(0, min(_place.value.floor(), _opening - 1));
        final to = min(_last, max(_place.value.ceil(), _opening + 1));
        final pages = <_Page, Widget>{
          for (var i = from; i <= to; i++)
            for (final start in [true, false]) (opening: i, start: start): _content(context, (opening: i, start: start)),
        };

        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: _gap, children: [
          GestureDetector(
            onHorizontalDragStart: _dragStart,
            onHorizontalDragUpdate: (d) => _drag(d.delta.dx * forwards / box.maxWidth),
            onHorizontalDragEnd: (d) => _dragEnd(d.velocity.pixelsPerSecond.dx * forwards),
            onHorizontalDragCancel: () => _go(_place.value.round()),
            child: Container(
              key: const Key('book'),
              padding: const EdgeInsets.all(_border),
              decoration: BoxDecoration(
                color: bookSpine(c, widget.tint),
                borderRadius: BorderRadius.circular(6),
                boxShadow: PmShadows.md,
              ),
              height: height + 2 * _border,
              child: AnimatedBuilder(animation: _place, builder: (_, _) => _spread(context, pages, page)),
            ),
          ),
          _buttons(context, centred: fits),
        ]);
      });

  Widget _spread(BuildContext context, Map<_Page, Widget> pages, Size size) {
    final rightToLeft = Directionality.of(context) == TextDirection.rtl;
    final opening = _place.value.floor();
    final turned = _place.value - opening;
    final still = turned < .001;

    /// How far a page is lifted (.5 stands upright) and how dark it is, or
    /// null for a page that is not seen.
    ({double lift, double shade})? look(_Page page) => switch (page) {
          (opening: final o, start: true) when o == opening => (lift: 0, shade: still ? 0 : .14 * turned),
          (opening: final o, start: false) when o == opening && still => (lift: 0, shade: 0),
          (opening: final o, start: false) when o == opening && turned <= .5 => (lift: turned, shade: .16 * turned),
          (opening: final o, start: true) when o == opening + 1 && turned > .5 =>
            (lift: 1 - turned, shade: .16 * (1 - turned)),
          (opening: final o, start: false) when o == opening + 1 && !still => (lift: 0, shade: .14 * (1 - turned)),
          _ => null,
        };

    // The lifted page last, on top.
    final order = pages.keys.toList()..sort((a, b) => (look(a)?.lift ?? 0).compareTo(look(b)?.lift ?? 0));
    return Stack(clipBehavior: Clip.none, children: [
      for (final page in order)
        () {
          final seen = look(page);
          final onRight = page.start == rightToLeft;
          return Positioned(
            key: ValueKey(page),
            left: onRight ? size.width : 0,
            top: 0,
            width: size.width,
            height: size.height,
            child: Offstage(
              offstage: seen == null,
              child: Transform(
                alignment: onRight ? Alignment.centerLeft : Alignment.centerRight,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, .0009)
                  ..rotateY((onRight ? pi : -pi) * (seen?.lift ?? 0)),
                child: Stack(fit: StackFit.expand, children: [
                  SnapshotWidget(
                    controller: _pictures,
                    mode: SnapshotMode.permissive,
                    child: _Paper(foldOnLeft: onRight, child: pages[page]!),
                  ),
                  if (seen != null && seen.shade > 0)
                    IgnorePointer(child: ColoredBox(color: context.pm.onSurface.withValues(alpha: seen.shade))),
                ]),
              ),
            ),
          );
        }(),
    ]);
  }

  Widget _content(BuildContext context, _Page page) {
    final l = context.l10n;
    if (page == (opening: 0, start: true)) {
      return Semantics(
        container: true,
        explicitChildNodes: true,
        label: l.titlePage,
        child: _TitlePage(title: widget.title, description: widget.description, stamps: widget.stamps),
      );
    }
    final first = page.opening == 0 ? 0 : 4 * page.opening - (page.start ? 2 : 0);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l.bookPage('${2 * page.opening + (page.start ? 1 : 2)}'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 10, children: [
          for (final i in [first, first + 1])
            Expanded(
              child: i < widget.stamps.length
                  ? StampTile(
                      widget.stamps[i],
                      small: true,
                      onOpen: () => widget.onOpen(widget.stamps[i]),
                      onOptions: () => widget.onOptions(widget.stamps[i]),
                    )
                  : const SizedBox.expand(),
            ),
        ]),
      ),
    );
  }

  /// In the middle, or at the start where Add Stamp would cover them.
  Widget _buttons(BuildContext context, {required bool centred}) {
    final c = context.pm;
    final l = context.l10n;
    final rightToLeft = Directionality.of(context) == TextDirection.rtl;
    Widget button(IconData icon, String label, int to) {
      final possible = to >= 0 && to <= _last;
      return Opacity(
        opacity: possible ? 1 : .4,
        child: PmIconButton(
          icon: icon,
          label: label,
          size: 36,
          color: c.onSurface,
          background: c.surfaceLow,
          border: c.outlineVariant,
          onTap: possible ? () => _go(to) : null,
        ),
      );
    }

    return SizedBox(
      height: _controls,
      child: Row(
        mainAxisAlignment: centred ? MainAxisAlignment.center : MainAxisAlignment.start,
        spacing: 8,
        children: [
          button(rightToLeft ? Symbols.chevron_right : Symbols.chevron_left, l.previousPage, _opening - 1),
          Semantics(
            liveRegion: true,
            label: l.openingLabel('${_opening + 1}', '${_last + 1}'),
            excludeSemantics: true,
            child: Text(
              l.openingOf('${_opening + 1}', '${_last + 1}'),
              style: PmText.labelSm.copyWith(
                color: c.onSurfaceVariant,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          button(rightToLeft ? Symbols.chevron_left : Symbols.chevron_right, l.nextPage, _opening + 1),
        ],
      ),
    );
  }
}

/// A page with the shadow of the fold.
class _Paper extends StatelessWidget {
  const _Paper({required this.foldOnLeft, required this.child});

  final bool foldOnLeft;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ink = context.pm.onSurface;
    final fold = foldOnLeft ? Alignment.centerLeft : Alignment.centerRight;
    const outer = Radius.circular(3);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: bookPaper,
        borderRadius: foldOnLeft
            ? const BorderRadius.horizontal(right: outer)
            : const BorderRadius.horizontal(left: outer),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: fold,
            end: -fold,
            colors: [ink.withValues(alpha: .16), ink.withValues(alpha: .04), ink.withValues(alpha: 0)],
            stops: const [0, .08, .2],
          ),
        ),
        child: child,
      ),
    );
  }
}

class _TitlePage extends StatelessWidget {
  const _TitlePage({required this.title, required this.description, required this.stamps});

  final String title, description;
  final List<Stamp> stamps;

  String _years(BuildContext context) {
    final years = stamps.map((s) => s.date.year);
    final format = DateFormat.y(Localizations.localeOf(context).toString());
    String year(int y) => format.format(DateTime(y));
    final (first, last) = (years.reduce(min), years.reduce(max));
    return first == last ? year(first) : context.l10n.yearRange(year(first), year(last));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final body = PmText.bodyMd.copyWith(color: c.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          title,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: PmText.headlineMd.copyWith(color: c.onSurface),
        ),
        Container(
          width: 28,
          height: 2,
          margin: const EdgeInsets.symmetric(vertical: 12),
          color: c.accent,
        ),
        Expanded(
          // Whole lines only.
          child: LayoutBuilder(builder: (context, box) {
            final line = MediaQuery.textScalerOf(context).scale(body.fontSize!) * body.height!;
            final lines = box.maxHeight ~/ line;
            if (description.isEmpty || lines == 0) return const SizedBox.shrink();
            return Text(description, maxLines: lines, overflow: TextOverflow.ellipsis, style: body);
          }),
        ),
        const SizedBox(height: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            l.bookImprint(l.stampCount(stamps.length).toUpperCase(), _years(context)),
            style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
          ),
        ),
      ]),
    );
  }
}
