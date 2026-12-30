import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/left_to_right.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/widgets/paper_stamp.dart';
import '../../core/widgets/pm_timeline.dart';
import '../../l10n/l10n.dart';
import '../../stamp/photo_color_matrix.dart';
import '../../stamp/stamp_design.dart';
import '../onboarding/onboarding_screen.dart';

const _ink = Color(0xFF171717), _greyInk = Color(0xFF666666), _edge = Color(0xFFE8E8E8);

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    return Scaffold(
      body: PmTimeline(
        length: 2800,
        // The mockup's 400 ms fade, held long enough to be seen.
        reducedLength: 1200,
        onEnd: () => context.go(ref.read(onboardingDoneProvider) ? '/home' : '/onboarding'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
          child: Column(children: [
            const SizedBox(height: 32),
            const Expanded(
              child: PmReveal(
                start: 0,
                length: 300,
                child: Center(child: FittedBox(fit: BoxFit.scaleDown, child: LeftToRight(child: _Artwork()))),
              ),
            ),
            PmReveal(
              start: 1550,
              length: 450,
              dy: 8,
              child: Text(l.brandName, style: PmText.displayLgMobile.copyWith(color: c.onSurface)),
            ),
            const SizedBox(height: 4),
            PmReveal(
              start: 1750,
              length: 400,
              child: Text(l.tagline, style: PmText.headlineMd.copyWith(color: c.onSurfaceVariant)),
            ),
            const SizedBox(height: 32),
            PmReveal(
              start: 2150,
              length: 300,
              curve: Curves.easeOut,
              child: Column(children: [
                const _LoadingBar(),
                const SizedBox(height: 8),
                Text(l.preparingMemories, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(height: 4),
          ]),
        ),
      ),
    );
  }
}

class _LoadingBar extends StatelessWidget {
  const _LoadingBar();

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final fill = PmTimeline.of(context, 2150, 650, curve: const Cubic(.4, 0, .2, 1));
    return ClipRRect(
      borderRadius: BorderRadius.circular(1),
      child: Container(
        width: 96,
        height: 2,
        color: c.surfaceHigh,
        alignment: AlignmentDirectional.centerStart,
        child: AnimatedBuilder(
          animation: fill,
          builder: (_, _) => FractionallySizedBox(widthFactor: fill.value, child: ColoredBox(color: c.primary, child: const SizedBox.expand())),
        ),
      ),
    );
  }
}

class _Artwork extends StatelessWidget {
  const _Artwork();

  Widget _grey(String photo) => ColorFiltered(
        colorFilter: ColorFilter.matrix(photoColorMatrix(const PhotoAdjustments(saturation: 0))),
        child: SamplePhoto(photo),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final ink = PmTimeline.of(context, 1200, 550);
    return SizedBox(
      width: 320,
      height: 380,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          left: 12,
          top: 24,
          child: PmReveal(
            start: 900,
            length: 550,
            dy: 14,
            turn: 2.5,
            child: Transform.rotate(
              angle: -3 * 3.14159265 / 180,
              child: PaperStamp(
                width: 176,
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                pitch: 14,
                notchRadius: 4,
                paper: c.surfaceLow,
                frameColor: c.outlineVariant,
                edgeColor: _edge,
                shadows: [cssDropShadow(10, 20, .08, color: _ink), cssDropShadow(2, 6, .04, color: _ink)],
                photo: _grey('splash_back'),
                footerGap: 8,
                footer: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('NO. 011'), Text('2026')]),
                ),
              ),
            ),
          ),
        ),
        Center(
          child: Transform.translate(
            offset: const Offset(20, 12),
            child: PmReveal(
              start: 300,
              length: 550,
              wipe: PmWipe.down,
              child: PaperStamp(
                width: 238,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                pitch: 14,
                notchRadius: 4.5,
                frameColor: c.outlineVariant,
                framePadding: 6,
                edgeColor: _edge,
                ticks: true,
                shadows: [cssDropShadow(16, 28, .11, color: _ink), cssDropShadow(3, 8, .06, color: _ink)],
                photo: PmReveal(
                  start: 650,
                  length: 550,
                  opacity: .2,
                  wipe: PmWipe.right,
                  child: _grey('splash_front'),
                ),
                footerGap: 10,
                footer: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('OCT 14 • 2026'),
                    Text('NO. 018', style: TextStyle(color: c.onSurface)),
                  ]),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: -16,
          top: 40,
          child: CustomPaint(
            size: const Size.square(180),
            painter: InkPainter(progress: ink, viewBox: 180, paintLines: _paintPostmark),
          ),
        ),
      ]),
    );
  }

  static void _paintPostmark(Canvas canvas, InkPen pen) {
    const center = Offset(104, 76);
    pen
      ..circle(center, 52, _ink.withValues(alpha: .72), 1)
      ..circle(center, 38, _greyInk.withValues(alpha: .7), .75, dash: 3, gap: 3)
      ..draw(Path()..moveTo(68, 76)..lineTo(140, 76), _ink.withValues(alpha: .65), .85)
      ..wave(const Offset(4, 58), 68, _ink.withValues(alpha: .55), .9)
      ..wave(const Offset(0, 68), 68, _greyInk.withValues(alpha: .5), .8)
      ..wave(const Offset(4, 78), 68, _ink.withValues(alpha: .55), .9);
    for (final (text, size, spacing, baseline, weight, color) in [
      ('POSTMARK', 7.5, 1.6, 66.0, FontWeight.w600, _ink.withValues(alpha: .75 * pen.progress)),
      ('ARCHIVE', 6.5, 1.2, 90.0, FontWeight.w500, _greyInk.withValues(alpha: .8 * pen.progress)),
    ]) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(fontFamily: PmText.sans, fontSize: size, letterSpacing: spacing, color: color).weight(weight),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(
        canvas,
        Offset(center.dx - painter.width / 2, baseline - painter.computeDistanceToActualBaseline(TextBaseline.alphabetic)),
      );
    }
  }
}
