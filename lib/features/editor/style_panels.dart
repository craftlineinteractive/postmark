import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';
import 'editor_palette.dart';
import 'panel_parts.dart';

class FramePanel extends ToolPanel {
  const FramePanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    Widget sample(FrameStyle frame) {
      const size = SizedBox(width: 28, height: 32);
      if (frame == FrameStyle.ornate) {
        return const ColoredBox(
          color: Colors.white,
          child: DashedBorder(color: Color(0xFFE98270), width: 2, radius: 0, child: size),
        );
      }
      final (color, width) = switch (frame) {
        FrameStyle.classic => (const Color(0xFFF5C3A8), 1.0),
        FrameStyle.minimal => (const Color(0xFFECE9E3), 1.0),
        _ => (const Color(0xFF282522), 2.0),
      };
      return Container(
        width: 28,
        height: 32,
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: color, width: width)),
      );
    }

    return PanelLayout(
      title: l.stampFrame,
      note: l.styleCount(FrameStyle.values.length),
      children: [
        PanelRow(children: [
          for (final (frame, label) in [
            (FrameStyle.classic, l.frameClassic),
            (FrameStyle.minimal, l.frameMinimal),
            (FrameStyle.double, l.frameDouble),
            (FrameStyle.ornate, l.frameOrnate),
          ])
            PmPressable(
              onTap: () => apply(design.copyWith(frame: frame), locked: frame == FrameStyle.ornate),
              selected: frame == design.frame,
              child: Container(
                constraints: const BoxConstraints(minWidth: 64),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: frame == design.frame ? e.selected : e.panel,
                  border: Border.all(color: frame == design.frame ? e.accent : e.border),
                  borderRadius: BorderRadius.circular(PmRadius.md),
                ),
                child: Column(spacing: 4, children: [
                  sample(frame),
                  Row(mainAxisSize: MainAxisSize.min, spacing: 2, children: [
                    if (frame == FrameStyle.ornate) Icon(Symbols.workspace_premium, size: 10, color: e.accent),
                    Text(
                      label,
                      style: PmText.labelTiny.copyWith(
                        letterSpacing: 0,
                        color: frame == design.frame ? e.accent : e.text,
                      ),
                    ),
                  ]),
                ]),
              ),
            ),
        ]),
      ],
    );
  }
}

class BorderPanel extends ToolPanel {
  const BorderPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PanelLayout(title: l.perforatedBorder, note: l.edgeStyle, children: [
      PanelRow(children: [
        for (final (edge, label) in [
          (EdgeStyle.classicPerf, l.edgeClassic),
          (EdgeStyle.finePerf, l.edgeFine),
          (EdgeStyle.scalloped, l.edgeScalloped),
          (EdgeStyle.straight, l.edgeStraight),
        ])
          PanelOption(
            label: label,
            selected: edge == design.edge,
            locked: edge == EdgeStyle.scalloped,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            onTap: () => apply(design.copyWith(edge: edge), locked: edge == EdgeStyle.scalloped),
          ),
      ]),
    ]);
  }
}

class BackgroundPanel extends ToolPanel {
  const BackgroundPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    return PanelLayout(title: l.stampPaperColour, note: l.artworkOnly, children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: PanelRow(gap: 10, children: [
          for (final (color, label) in [
            (const Color(0xFFFFFFFF), l.paperWhite),
            (const Color(0xFFFCFBF8), l.paperIvory),
            (const Color(0xFFFFF0EB), l.paperBlush),
            (const Color(0xFFF5C3A8), l.paperPeach),
            (const Color(0xFFA8B99D), l.paperSage),
            (const Color(0xFFF0D995), l.paperButter),
          ])
            PmPressable(
              onTap: () => apply(design.copyWith(paper: color)),
              label: label,
              selected: color == design.paper,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: color == design.paper
                      ? Border.all(color: e.accent, width: 2)
                      : Border.all(color: e.border),
                ),
              ),
            ),
        ]),
      ),
    ]);
  }
}

class TextPanel extends ToolPanel {
  const TextPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  void _cycle() {
    final template = templateById(design.templateId);
    final captions = {
      template.design.caption,
      ?template.alternateCaption,
      template.name.toUpperCase(),
    }.where((c) => c.isNotEmpty).toList();
    // A caption the user typed is not in the list, so the first one follows.
    final next = captions[(captions.indexOf(design.caption) + 1) % captions.length];
    apply(design.copyWith(caption: next));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final serif = PmText.headlineMd.copyWith(fontSize: 14, height: 1.5, letterSpacing: 0);
    return PanelLayout(
      title: l.typographyCaptions,
      action: PanelLink(l.cycleCaption, onTap: _cycle),
      children: [
        PanelRow(children: [
          for (final (font, label, style) in [
            (CaptionFont.serif, l.fontSerif, serif),
            (CaptionFont.sans, l.fontSans, PmText.bodyTiny),
            (CaptionFont.italic, l.fontItalic, serif.copyWith(fontStyle: FontStyle.italic)),
          ])
            PanelOption(
              label: label,
              style: style,
              selected: font == design.captionFont,
              onTap: () => apply(design.copyWith(captionFont: font)),
            ),
        ]),
      ],
    );
  }
}

class ElementsPanel extends ToolPanel {
  const ElementsPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sealed = design.showPostmark && design.shows(StampLayer.postmark);
    return PanelLayout(title: l.postalDetails, note: l.tapToToggle, children: [
      PanelRow(children: [
        PanelOption(
          label: l.postmarkSeal,
          selected: sealed,
          onTap: () => apply(design.withPostmark(!sealed)),
        ),
        PanelOption(
          label: l.destinationBadge,
          selected: design.showBadge,
          onTap: () => apply(design.copyWith(
            showBadge: !design.showBadge,
            badgeText: design.badgeText.isEmpty ? design.caption.trim().split(RegExp(r'\s+')).first : null,
          )),
        ),
        PanelOption(
          label: l.botanicalPack,
          selected: design.showBotanical,
          locked: true,
          // Taking it off is always allowed.
          onTap: () => apply(
            design.copyWith(showBotanical: !design.showBotanical),
            locked: !design.showBotanical,
          ),
        ),
      ]),
    ]);
  }
}

class EffectsPanel extends ToolPanel {
  const EffectsPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PanelLayout(title: l.photoEffects, note: l.photoOnly, children: [
      PanelRow(children: [
        for (final (effect, label) in [
          (PhotoEffect.natural, l.effectNatural),
          (PhotoEffect.warm, l.effectWarm),
          (PhotoEffect.vintage, l.effectVintage),
          (PhotoEffect.matte, l.effectMatte),
          (PhotoEffect.bw, l.effectBw),
        ])
          PanelOption(
            label: label,
            selected: effect.adjustments == design.adjustments,
            locked: effect == PhotoEffect.bw,
            onTap: () => apply(
              design.copyWith(adjustments: effect.adjustments),
              locked: effect == PhotoEffect.bw,
            ),
          ),
      ]),
    ]);
  }
}

class LayoutPanel extends ToolPanel {
  const LayoutPanel(super.design, super.onChanged, super.onLocked, {super.key, required super.premium});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PanelLayout(title: l.compositionLayout, note: l.preservesPhoto, children: [
      PanelRow(children: [
        for (final (layout, label) in [
          (StampLayout.classic, l.layoutClassic),
          (StampLayout.full, l.layoutFull),
          (StampLayout.editorial, l.layoutEditorial),
        ])
          PanelOption(
            label: label,
            selected: layout == design.layout,
            locked: layout == StampLayout.editorial,
            onTap: () => apply(design.copyWith(layout: layout), locked: layout == StampLayout.editorial),
          ),
      ]),
    ]);
  }
}
