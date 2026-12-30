import 'package:flutter/material.dart';

/// Plays a mockup's CSS animation timeline once. [PmReveal]s below it take
/// their start and length from it.
class PmTimeline extends StatefulWidget {
  const PmTimeline({super.key, required this.length, this.reducedLength, this.onEnd, required this.child});

  /// Milliseconds.
  final int length;

  /// Used instead of [length] when the system asks for less motion.
  final int? reducedLength;
  final VoidCallback? onEnd;
  final Widget child;

  static const ease = Cubic(.22, 1, .36, 1);

  /// 0 to 1 between [start] and [start] + [length] milliseconds.
  static Animation<double> of(BuildContext context, int start, int length, {Curve curve = ease}) {
    final scope = context.dependOnInheritedWidgetOfExactType<_TimelineScope>()!;
    // Reduced motion: everything fades in together.
    final (from, to) = scope.reduced ? (0, 400) : (start, start + length);
    return scope.controller.drive(CurveTween(
      curve: Interval(from / scope.length, (to / scope.length).clamp(0, 1), curve: curve),
    ));
  }

  static bool reducedOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_TimelineScope>()!.reduced;

  @override
  State<PmTimeline> createState() => _PmTimelineState();
}

class _PmTimelineState extends State<PmTimeline> with SingleTickerProviderStateMixin {
  // `preserve`: reduced motion is handled here, not by speeding the clock up.
  late final _controller = AnimationController(vsync: this, animationBehavior: AnimationBehavior.preserve);
  var _reduced = false;

  int get _length => _reduced ? widget.reducedLength ?? 400 : widget.length;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.duration != null) return;
    _reduced = MediaQuery.disableAnimationsOf(context);
    _controller
      ..duration = Duration(milliseconds: _length)
      ..forward().whenComplete(() {
        if (mounted) widget.onEnd?.call();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _TimelineScope(controller: _controller, length: _length, reduced: _reduced, child: widget.child);
}

class _TimelineScope extends InheritedWidget {
  const _TimelineScope({required this.controller, required this.length, required this.reduced, required super.child});

  final AnimationController controller;
  final int length;
  final bool reduced;

  @override
  bool updateShouldNotify(_TimelineScope old) => false;
}

enum PmWipe { down, right }

/// Brings [child] in: a fade from [opacity], with an optional slide, scale,
/// turn (in degrees) or wipe that ends at rest.
class PmReveal extends StatelessWidget {
  const PmReveal({
    super.key,
    required this.start,
    required this.length,
    this.dy = 0,
    this.scale = 1,
    this.turn = 0,
    this.opacity = 0,
    this.wipe,
    this.curve = PmTimeline.ease,
    required this.child,
  });

  final int start, length;
  final double dy, scale, turn, opacity;
  final PmWipe? wipe;
  final Curve curve;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final progress = PmTimeline.of(context, start, length, curve: curve);
    final still = PmTimeline.reducedOf(context);
    return AnimatedBuilder(
      animation: progress,
      child: child,
      builder: (context, child) {
        final t = progress.value, rest = still ? 0.0 : 1 - t;
        var result = child!;
        if (wipe != null) {
          result = ClipRect(
            clipper: _WipeClipper(wipe!, still ? 1 : t),
            clipBehavior: rest == 0 ? Clip.none : Clip.hardEdge,
            child: result,
          );
        }
        if (dy != 0 || scale != 1 || turn != 0) {
          result = Transform(
            alignment: Alignment.center,
            transform: Matrix4.translationValues(0, dy * rest, 0)
              ..rotateZ(turn * rest * 3.14159265 / 180)
              ..scaleByDouble(1 + (scale - 1) * rest, 1 + (scale - 1) * rest, 1, 1),
            child: result,
          );
        }
        return Opacity(opacity: opacity + (1 - opacity) * t, child: result);
      },
    );
  }
}

class _WipeClipper extends CustomClipper<Rect> {
  _WipeClipper(this.wipe, this.t);

  final PmWipe wipe;
  final double t;

  // Shadows reach outside the child, so only the moving side is cut.
  @override
  Rect getClip(Size size) => wipe == PmWipe.right
      ? Rect.fromLTWH(0, 0, size.width * t, size.height)
      : Rect.fromLTRB(-60, -60, size.width + 60, size.height * t + (t == 1 ? 60 : 0));

  @override
  bool shouldReclip(_WipeClipper old) => old.t != t || old.wipe != wipe;
}
