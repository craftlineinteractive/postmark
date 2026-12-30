import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/widgets/left_to_right.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/template_catalog.dart';
import 'template_words.dart';

/// `gallery` is Explore's grid, `suggestion` the preview's "You might also
/// like", `fresh` the "Freshly added" strip.
enum TemplateArtStyle { gallery, suggestion, fresh }

/// A template drawn as a small card, at least 4:5 and as wide as its parent.
class TemplateArt extends StatelessWidget {
  const TemplateArt(this.template, {super.key, this.style = TemplateArtStyle.gallery});

  final StampTemplate template;
  final TemplateArtStyle style;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final art = template.card;
    final gallery = style == TemplateArtStyle.gallery;
    final fresh = style == TemplateArtStyle.fresh;
    final fontSize = gallery ? 9.0 : 8.0;

    Widget label(String text, Color color, {bool caption = false}) => Text(
          text,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: caption && art.serifCaption
              ? TextStyle(
                  fontFamily: PmText.serif,
                  fontSize: gallery ? 13 : 11,
                  height: 1,
                  fontStyle: art.italicCaption ? FontStyle.italic : FontStyle.normal,
                  color: c.onSurface,
                )
              : PmText.labelSm.copyWith(fontSize: fontSize, height: 1.5, letterSpacing: fontSize * .05, color: color),
        );
    Widget line(Widget left, Widget? right) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Flexible(child: left), ?right],
        );
    final dot = art.dot == null
        ? null
        : Container(
            width: gallery ? art.dotSize : 6,
            height: gallery ? art.dotSize : 6,
            decoration: BoxDecoration(color: art.dot, shape: BoxShape.circle),
          );

    Widget? top, bottom;
    if (fresh) {
      bottom = line(
        label(l.upper(l.newLabel), c.primary),
        template.premium
            ? Icon(Symbols.workspace_premium, size: 11, color: c.primary, semanticLabel: l.premium)
            : label(l.upper(l.free), c.onSurfaceVariant),
      );
    } else {
      // The dot takes the first right-hand corner without text.
      final dotOnTop = art.topLeft != null && art.topRight == null;
      if (art.topLeft case final text?) {
        top = line(
          label(text, art.leftColor, caption: true),
          art.topRight == null ? dot : label(art.topRight!, art.rightColor),
        );
      }
      if (art.bottomLeft case final text?) {
        bottom = line(
          label(text, art.topLeft == null ? art.leftColor : art.rightColor, caption: art.topLeft == null),
          art.bottomRight == null ? (dotOnTop ? null : dot) : label(art.bottomRight!, art.rightColor),
        );
      }
    }

    final padding = gallery ? art.padding : 8.0;
    // Only the gallery shows the mat between a photo and its border.
    final inset = gallery ? art.photoPadding : 0.0;
    final edge = art.photoBorder == null ? 0.0 : (gallery ? art.photoBorderWidth : 1.0);
    final landscape = art.photoAspect > 1 && art.topLeft != null;
    final gap = landscape ? 8.0 : (gallery ? 6.0 : 4.0);
    Widget photo = Image.asset(
      art.sampleAsset,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
    );
    photo = Container(
      padding: EdgeInsets.all(inset),
      decoration: BoxDecoration(
        color: art.photoMat,
        border: edge == 0 ? null : Border.all(color: art.photoBorder!, width: edge),
      ),
      // Positioned, so the photo's own size does not count towards the card's.
      child: Stack(children: [Positioned.fill(child: photo)]),
    );

    return LeftToRight(child: MediaQuery.withNoTextScaling(
      child: LayoutBuilder(builder: (context, box) {
        final inner = box.maxWidth - 2 * (padding + 1);
        final photoHeight = (inner - 2 * (inset + edge)) / art.photoAspect + 2 * (inset + edge);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: art.paper,
            border: art.dashed ? null : Border.all(color: art.border),
            boxShadow: [cssDropShadow(6, 12, .07), cssDropShadow(2, 4, .04)],
          ),
          child: DashedBorder(
            color: art.dashed ? art.border : null,
            child: Padding(
              padding: EdgeInsets.all(padding + 1),
              child: _Fill(
                minHeight: box.maxWidth * 1.25 - 2 * (padding + 1),
                photoHeight: photoHeight,
                stretch: !landscape,
                top: top == null ? null : Padding(padding: EdgeInsets.only(bottom: gap), child: top),
                photo: photo,
                bottom: bottom == null
                    ? null
                    : art.footerRule && gallery
                        ? Container(
                            padding: const EdgeInsets.only(top: 8),
                            decoration: BoxDecoration(
                              border: Border(top: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
                            ),
                            child: bottom,
                          )
                        : Padding(padding: EdgeInsets.only(top: gap), child: bottom),
              ),
            ),
          ),
        );
      }),
    ));
  }
}

/// Stacks the card's parts in at least [minHeight]. Spare room goes to the
/// photo when [stretch] is set, otherwise the parts are centred.
class _Fill extends StatelessWidget {
  const _Fill({
    required this.minHeight,
    required this.photoHeight,
    required this.stretch,
    required this.top,
    required this.photo,
    required this.bottom,
  });

  final double minHeight, photoHeight;
  final bool stretch;
  final Widget? top, bottom;
  final Widget photo;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: IntrinsicHeight(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ?top,
              if (stretch)
                Expanded(child: ConstrainedBox(constraints: BoxConstraints(minHeight: photoHeight), child: photo))
              else
                SizedBox(height: photoHeight, child: photo),
              ?bottom,
            ],
          ),
        ),
      );
}

/// Explore's gallery card: the art, then name, category and Free or Premium.
class TemplateGalleryCard extends StatelessWidget {
  const TemplateGalleryCard(this.template, {super.key, required this.onTap});

  final StampTemplate template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final ink = PmText.labelSm.copyWith(color: c.onSurface);
    return PmPressable(
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TemplateArt(template),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(template.name, style: ink),
            const SizedBox(height: 2),
            Row(children: [
              Expanded(
                child: Text(
                  templateWord(context.l10n, template.category),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ink.copyWith(color: c.onSurfaceVariant),
                ),
              ),
              if (template.premium) ...[
                Icon(Symbols.workspace_premium, size: 13, color: c.primary),
                const SizedBox(width: 2),
              ],
              Text(template.premium ? l.premium : l.free, style: ink),
            ]),
          ]),
        ),
      ]),
    );
  }
}
