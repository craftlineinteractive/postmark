import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/settings_store.dart';

/// Whether taps give haptic feedback.
final hapticsProvider = Provider<bool>((ref) => ref.watch(settingsProvider.select((s) => s.haptics)));

/// The mockups' press effect: the control shrinks a little while held.
class PmPressable extends ConsumerStatefulWidget {
  const PmPressable({
    super.key,
    required this.onTap,
    this.scale = .97,
    this.label,
    this.selected,
    this.expandTarget = true,
    required this.child,
  });

  final VoidCallback? onTap;
  final double scale;

  /// Read by screen readers. Needed when [child] has no text.
  final String? label;
  final bool? selected;

  /// Accept taps up to 48×48 dp around a smaller child, without moving it.
  final bool expandTarget;
  final Widget child;

  @override
  ConsumerState<PmPressable> createState() => _PmPressableState();
}

class _PmPressableState extends ConsumerState<PmPressable> {
  bool _down = false;

  void _setDown(bool value) {
    if (_down != value) setState(() => _down = value);
  }

  void _tap() {
    if (ref.read(hapticsProvider)) HapticFeedback.selectionClick();
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return PmTapTarget(
      minSize: widget.expandTarget ? 48 : 0,
      child: Semantics(
        button: true,
        enabled: enabled,
        selected: widget.selected,
        label: widget.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? _tap : null,
          onTapDown: enabled ? (_) => _setDown(true) : null,
          onTapUp: enabled ? (_) => _setDown(false) : null,
          onTapCancel: enabled ? () => _setDown(false) : null,
          child: AnimatedScale(
            scale: _down && enabled ? widget.scale : 1,
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Takes taps within [minSize] around its centre but keeps the child's layout
/// size. The extra area reaches only as far as the parents do.
class PmTapTarget extends SingleChildRenderObjectWidget {
  const PmTapTarget({super.key, this.minSize = 48, super.child});

  final double minSize;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTapTarget(minSize);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) =>
      (renderObject as _RenderTapTarget).minSize = minSize;
}

class _RenderTapTarget extends RenderProxyBox {
  _RenderTapTarget(this._minSize);

  double _minSize;
  set minSize(double value) {
    if (value == _minSize) return;
    _minSize = value;
    markNeedsSemanticsUpdate();
  }

  Rect get _target => Rect.fromCenter(
        center: size.center(Offset.zero),
        width: size.width < _minSize ? _minSize : size.width,
        height: size.height < _minSize ? _minSize : size.height,
      );

  // Screen readers are told the area that takes taps, not the smaller drawing.
  @override
  Rect get semanticBounds => _target;

  @override
  void describeSemanticsConfiguration(SemanticsConfiguration config) {
    super.describeSemanticsConfiguration(config);
    config.isSemanticBoundary = true;
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (size.contains(position)) return super.hitTest(result, position: position);
    if (child == null || !_target.contains(position)) return false;
    final centre = size.center(Offset.zero);
    return result.addWithRawTransform(
      transform: MatrixUtils.forceToPoint(centre),
      position: centre,
      hitTest: (result, position) => child!.hitTest(result, position: centre),
    );
  }
}
