import 'dart:math';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';
import 'editor_palette.dart';

/// The two parts of the stamp that can be tapped.
enum CanvasLayer { photo, caption }

/// The stamp, its selection frame, the guides, and the zoom strip.
class EditorCanvas extends StatelessWidget {
  const EditorCanvas({
    super.key,
    required this.design,
    required this.number,
    required this.zoom,
    required this.guides,
    required this.selected,
    required this.onAdjust,
    required this.onAdjustEnd,
    required this.onPhoto,
    required this.onCaption,
    required this.onZoom,
    required this.onLayers,
  });

  final StampDesign design;
  final int number;

  /// Percent. Only changes what is on screen.
  final int zoom;
  final bool guides;
  final CanvasLayer selected;
  final void Function(StampDesign Function(StampDesign design) change) onAdjust;
  final VoidCallback onAdjustEnd, onPhoto, onCaption, onLayers;
  final ValueChanged<int> onZoom;

  static final _shadows = [
    cssShadow(22, 44, .42, spread: -12, color: Colors.black),
    cssShadow(6, 16, .22, spread: -4, color: Colors.black),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final c = context.pm;
        final l = context.l10n;
        final geometry = StampGeometry.of(design);
        final strip = 26.5 + MediaQuery.textScalerOf(context).scale(16.5) - 16.5;
        const gap = 12.0;
        // One stamp unit is one pixel, unless the stage is too small for that.
        final room = Size(box.maxWidth - 40, box.maxHeight - 32 - gap - strip);
        final fit = min(1.0, min(room.width / geometry.size.width, room.height / geometry.size.height));
        final height = geometry.size.height * fit;
        final centre = Offset(box.maxWidth / 2, (box.maxHeight - gap - strip) / 2);
        final k = fit * zoom / 100;
        final stamp = Rect.fromCenter(
          center: centre,
          width: geometry.size.width * k,
          height: geometry.size.height * k,
        );
        Rect onStage(Rect r) => Rect.fromLTRB(r.left * k, r.top * k, r.right * k, r.bottom * k).shift(stamp.topLeft);

        final guide = c.accent.withValues(alpha: .25);
        return ClipRect(
          child: Stack(children: [
            if (guides) ...[
              Positioned(left: box.maxWidth / 2 - .5, top: 0, bottom: 0, width: 1, child: ColoredBox(color: guide)),
              Positioned(top: box.maxHeight / 2 - .5, left: 0, right: 0, height: 1, child: ColoredBox(color: guide)),
            ],
            Positioned.fromRect(
              rect: stamp,
              child: StampView(
                design: design,
                number: number,
                width: stamp.width,
                shadows: _shadows,
                adjustFirst: false,
                onAdjust: design.shows(StampLayer.photo) ? onAdjust : null,
                onAdjustEnd: onAdjustEnd,
              ),
            ),
            if (design.shows(StampLayer.photo))
              _Target(
                rect: onStage(geometry.photo),
                label: l.selectPhotoLayer,
                onTap: onPhoto,
                frame: selected == CanvasLayer.photo ? _PhotoFrame(c.accent, round: geometry.round) : null,
              ),
            if (design.shows(StampLayer.title))
              _Target(
                rect: onStage(geometry.caption),
                label: l.selectCaptionLayer,
                onTap: onCaption,
                frame: selected == CanvasLayer.caption && !geometry.round ? _Outline(c.primary) : null,
              ),
            Positioned(
              top: centre.dy + height / 2 + gap,
              left: 0,
              right: 0,
              child: Center(child: _ZoomStrip(zoom: zoom, onZoom: onZoom, onLayers: onLayers)),
            ),
          ]),
        );
      });
}

/// Takes taps but lets drags through to the stamp below.
class _Target extends StatelessWidget {
  const _Target({required this.rect, required this.label, required this.onTap, required this.frame});

  final Rect rect;
  final String label;
  final VoidCallback onTap;
  final Widget? frame;

  @override
  Widget build(BuildContext context) => Positioned.fromRect(
        rect: rect,
        child: Semantics(
          button: true,
          selected: frame != null,
          label: label,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: onTap,
            child: IgnorePointer(child: frame ?? const SizedBox.expand()),
          ),
        ),
      );
}

class _Outline extends StatelessWidget {
  const _Outline(this.color, {this.round = false});

  final Color color;
  final bool round;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(
          shape: round ? BoxShape.circle : BoxShape.rectangle,
          border: Border.all(color: color, width: 2, strokeAlign: BorderSide.strokeAlignOutside),
        ),
        child: const SizedBox.expand(),
      );
}

class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame(this.color, {required this.round});

  final Color color;
  final bool round;

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        _Outline(color, round: round),
        if (!round)
          for (final corner in const [
            Alignment.topLeft,
            Alignment.topRight,
            Alignment.bottomLeft,
            Alignment.bottomRight,
          ])
            Align(
              alignment: corner,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: Colors.white, border: Border.all(color: color)),
              ),
            ),
      ]);
}

class _ZoomStrip extends StatelessWidget {
  const _ZoomStrip({required this.zoom, required this.onZoom, required this.onLayers});

  final int zoom;
  final ValueChanged<int> onZoom;
  final VoidCallback onLayers;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    final muted = PmText.bodyTiny.copyWith(color: e.textMuted);
    Widget step(IconData icon, String label, int by) => PmPressable(
          onTap: () => onZoom((zoom + by).clamp(75, 130)),
          label: label,
          child: Icon(icon, size: 16, color: e.textMuted),
        );
    final divider = SizedBox(width: 1, height: 12, child: ColoredBox(color: e.border));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: e.header,
        border: Border.all(color: e.border),
        borderRadius: BorderRadius.circular(PmRadius.full),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, spacing: 8, children: [
        step(Symbols.remove, l.zoomOut, -10),
        SizedBox(
          width: MediaQuery.textScalerOf(context).scale(36),
          child: Text(
            l.percentValue(zoom),
            maxLines: 1,
            textAlign: TextAlign.center,
            style: muted.copyWith(color: e.text),
          ),
        ),
        step(Symbols.add, l.zoomIn, 10),
        divider,
        PmPressable(onTap: () => onZoom(100), child: Text(l.fit, style: muted)),
        divider,
        PmPressable(
          onTap: onLayers,
          child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
            Icon(Symbols.layers, size: 14, color: e.textMuted),
            Text(l.layers, style: muted),
          ]),
        ),
      ]),
    );
  }
}
