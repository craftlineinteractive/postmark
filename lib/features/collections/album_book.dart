import 'package:flutter/material.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';

/// An album's colour as a book cover: the strong form of its card tint, by
/// [Collection.tint].
Color bookCover(PmColors c, int tint) => switch (tint) {
      1 => Color.lerp(c.surfaceHighest, c.onSurfaceVariant, .3)!,
      2 => c.accentSage,
      3 => c.accentButter,
      4 => c.accentPeach,
      5 => c.surfaceHighest,
      _ => Color.lerp(c.accentBlush, c.accent, .6)!,
    };

/// The same, darker.
Color bookSpine(PmColors c, int tint) => Color.lerp(bookCover(c, tint), c.onSurface, .3)!;

/// The paper inside a book.
const bookPaper = Color(0xFFFFFEFA);

/// A closed book as large as its parent, with [child] on its cover.
class AlbumBook extends StatelessWidget {
  const AlbumBook({super.key, required this.tint, required this.child});

  final int tint;
  final Widget child;

  static const spine = 15.0;

  /// How far the pages stick out at the end and the bottom.
  static const pages = 9.0;
  static const _step = pages / 3;

  static const _corners = BorderRadiusDirectional.horizontal(start: Radius.circular(3), end: Radius.circular(9));

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Stack(children: [
      for (var i = 3; i > 0; i--)
        PositionedDirectional(
          start: 3,
          top: _step * i,
          end: pages - _step * i,
          bottom: pages - _step * i,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: bookPaper,
              border: Border.all(color: c.surfaceHighest),
              borderRadius: _corners,
              boxShadow: i == 3 ? PmShadows.sm : null,
            ),
          ),
        ),
      PositionedDirectional(
        start: 0,
        top: 0,
        end: pages,
        bottom: pages,
        child: Container(
          key: const Key('book-cover'),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: bookCover(c, tint), borderRadius: _corners),
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(
              key: const Key('book-spine'),
              width: spine,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [bookSpine(c, tint), Color.lerp(bookSpine(c, tint), bookCover(c, tint), .35)!],
                ),
              ),
            ),
            // The groove where the cover bends.
            Container(
              width: 7,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [c.onSurface.withValues(alpha: .2), c.onSurface.withValues(alpha: 0)],
                ),
              ),
            ),
            Expanded(child: child),
          ]),
        ),
      ),
    ]);
  }
}
