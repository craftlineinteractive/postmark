import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/draft_store.dart';
import '../../data/photo_import.dart';
import '../../data/photo_library.dart';
import '../../l10n/l10n.dart';
import '../create/stamp_draft.dart';
import '../explore/template_query.dart';
import 'camera_gateway.dart';

const _black = Color(0xFF0A0A0A);
const _white = Colors.white;

/// Width ÷ height of the viewfinder; null fills the space there is.
enum _Ratio {
  original(null, ''),
  square(1, '1:1'),
  standard(3 / 4, '4:3'),
  wide(9 / 16, '16:9');

  const _Ratio(this.aspect, this.label);

  final double? aspect;
  final String label;
}

/// Shared by the bar and the settings sheet, so the two always agree.
typedef _Settings = ({CameraFlash flash, bool grid, int timer, _Ratio ratio});

class CameraScreen extends ConsumerStatefulWidget {
  const CameraScreen({super.key, this.retake = false});

  /// Whether the photo is for the stamp already in the making.
  final bool retake;

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> {
  late final CameraGateway _camera = ref.read(cameraGatewayProvider);
  final _settings = ValueNotifier<_Settings>(
    (flash: CameraFlash.auto, grid: false, timer: 0, ratio: _Ratio.original),
  );
  double _zoom = 1;
  bool _portrait = false;

  /// Null while the camera is starting.
  bool? _allowed;
  bool _capturing = false;

  /// True once there is a stamp in the making. A photo then only takes the
  /// place of its old one.
  late bool _started = widget.retake;
  int? _countdown;
  Timer? _timer;
  Offset? _focus;
  int _focusCount = 0, _flashCount = 0;

  @override
  void initState() {
    super.initState();
    _lifecycle;
    _camera.lens.addListener(_lensChanged);
    _open();
    _loadNewest();
  }

  late final _lifecycle = AppLifecycleListener(onHide: _pause, onShow: _resume);

  /// Lets go of the camera a moment after the next screen covers this one.
  Timer? _release;

  /// True while another screen is on top.
  bool _covered = false;
  ImageProvider? _newest;

  void _pause() {
    _timer?.cancel();
    if (_countdown != null) {
      _capturing = false;
      setState(() => _countdown = null);
    }
    if (!_covered) unawaited(_camera.close());
  }

  void _resume() {
    if (!_covered) _open(ask: false);
  }

  void _lensChanged() {
    if (_zoom != 1) _setZoom(_zoom);
    if (mounted) setState(() {});
  }

  /// For the gallery button. Does not ask for access to the photos.
  Future<void> _loadNewest() async {
    final library = ref.read(photoLibraryProvider);
    try {
      if (await library.currentAccess() == LibraryAccess.denied) return;
      final photos = await library.photos(albumId: libraryAlbums.first, page: 0);
      if (mounted) setState(() => _newest = photos.firstOrNull?.thumbnail);
    } catch (_) {
      // The icon stays.
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _release?.cancel();
    _lifecycle.dispose();
    _camera.lens.removeListener(_lensChanged);
    _settings.dispose();
    unawaited(_camera.close());
    super.dispose();
  }

  /// Reopens with the flash and zoom that were chosen.
  Future<void> _open({bool ask = true}) async {
    final again = _allowed == true;
    bool allowed;
    try {
      allowed = await _camera.open(ask: ask);
      if (allowed && again && mounted) {
        unawaited(_camera.setFlash(_settings.value.flash));
        _setZoom(_zoom);
      }
    } catch (_) {
      allowed = false;
    }
    if (mounted) setState(() => _allowed = allowed);
  }

  void _setFlash(CameraFlash flash) {
    final s = _settings.value;
    _settings.value = (flash: flash, grid: s.grid, timer: s.timer, ratio: s.ratio);
    _camera.setFlash(flash);
  }

  void _setGrid(bool grid) {
    final s = _settings.value;
    _settings.value = (flash: s.flash, grid: grid, timer: s.timer, ratio: s.ratio);
  }

  void _setTimer(int timer) {
    final s = _settings.value;
    _settings.value = (flash: s.flash, grid: s.grid, timer: timer, ratio: s.ratio);
  }

  void _setRatio(_Ratio ratio) {
    final s = _settings.value;
    _settings.value = (flash: s.flash, grid: s.grid, timer: s.timer, ratio: ratio);
  }

  void _setZoom(double zoom) {
    setState(() => _zoom = zoom);
    _camera.setZoom(min(zoom, _camera.lens.value.maxZoom));
  }

  void _setPortrait(bool portrait) {
    if (portrait == _portrait) return;
    _portrait = portrait;
    _setZoom(portrait ? 1.4 : 1);
  }

  void _shutter() {
    if (_capturing || _allowed != true) return;
    _capturing = true;
    final seconds = _settings.value.timer;
    if (seconds == 0) {
      _capture();
      return;
    }
    setState(() => _countdown = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final left = _countdown! - 1;
      setState(() => _countdown = left == 0 ? null : left);
      if (left == 0) {
        timer.cancel();
        _capture();
      }
    });
  }

  Future<void> _capture() async {
    setState(() => _flashCount++);
    try {
      // The white flash is seen in full, even if the camera is faster.
      final aspect = _settings.value.ratio.aspect;
      final [photo as String, _] = await Future.wait<Object?>([
        _camera.takePicture().then((path) => ref.read(importCaptureProvider)(path, aspect)),
        Future<void>.delayed(const Duration(milliseconds: 280)),
      ]);
      if (!mounted) return;
      final draft = ref.read(stampDraftProvider.notifier);
      final now = DateTime.now();
      if (_started) {
        draft.replacePhoto(photo: photo, takenAt: now);
      } else {
        draft.start(
          photo: photo,
          takenAt: now,
          templateId: ref.read(nextTemplateProvider),
          step: CreateStep.review,
        );
      }
      _started = true;
      unawaited(_review());
    } catch (e) {
      if (mounted) {
        final l = context.l10n;
        showPmToast(context, e is FileSystemException ? l.noRoomForPhoto : l.cameraFailed, bottom: 160);
      }
    } finally {
      _capturing = false;
    }
  }

  Future<void> _review() async {
    _covered = true;
    _release = Timer(const Duration(milliseconds: 500), () => unawaited(_camera.close()));
    await context.push('/create/review');
    _covered = false;
    if (!mounted) return;
    final released = !_release!.isActive;
    _release!.cancel();
    if (released) await _open(ask: false);
  }

  void _leave() => context.canPop() ? context.pop() : context.go('/create/photo');

  void _openSettings() => showPmSheet<void>(
        context,
        title: context.l10n.cameraSettings,
        gap: 16,
        builder: (_) => ValueListenableBuilder(
          valueListenable: _settings,
          builder: (_, s, _) => _SettingsSheet(
            settings: s,
            hasFlash: _camera.lens.value.hasFlash,
            onFlash: _setFlash,
            onGrid: _setGrid,
            onTimer: _setTimer,
            onRatio: _setRatio,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: _black,
        body: ValueListenableBuilder(
          valueListenable: _settings,
          builder: (context, s, _) => Column(children: [
            Expanded(
              child: Stack(fit: StackFit.expand, children: [
                if (_allowed == true) _viewfinder(s),
                PositionedDirectional(top: 0, start: 0, end: 0, child: _topBar(s)),
                PositionedDirectional(
                  start: 0,
                  end: 0,
                  bottom: 12,
                  child: Center(child: _ZoomPill(value: _zoom, onChanged: _setZoom)),
                ),
                if (_allowed == false) _NoAccess(onRetry: _open, onGallery: _leave),
              ]),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24, 16, 24, 24 + MediaQuery.viewPaddingOf(context).bottom * .5),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  PmPressable(
                    onTap: _leave,
                    scale: .95,
                    label: l.openPhotoSelection,
                    child: Container(
                      width: 48,
                      height: 48,
                      clipBehavior: Clip.antiAlias,
                      foregroundDecoration: BoxDecoration(
                        border: Border.all(color: _white.withValues(alpha: .85), width: 2),
                        borderRadius: BorderRadius.circular(PmRadius.md),
                      ),
                      decoration: BoxDecoration(
                        color: c.onSurface,
                        borderRadius: BorderRadius.circular(PmRadius.md),
                      ),
                      child: switch (_newest) {
                        final photo? => Image(image: photo, fit: BoxFit.cover),
                        null => const Icon(Symbols.photo_library, size: 22, color: _white),
                      },
                    ),
                  ),
                  PmPressable(
                    onTap: _shutter,
                    scale: .95,
                    label: l.capturePhoto,
                    child: Container(
                      width: 72,
                      height: 72,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        border: Border.all(color: _white, width: 4),
                        shape: BoxShape.circle,
                      ),
                      child: const DecoratedBox(decoration: BoxDecoration(color: _white, shape: BoxShape.circle)),
                    ),
                  ),
                  PmPressable(
                    onTap: () => _camera.switchCamera(),
                    scale: .95,
                    label: l.switchCamera,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(color: c.onSurface, shape: BoxShape.circle),
                      child: const Icon(Symbols.flip_camera_ios, size: 24, color: _white),
                    ),
                  ),
                ]),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 24, children: [
                  for (final (portrait, label) in [(false, l.photoMode), (true, l.portraitMode)])
                    PmPressable(
                      onTap: () => _setPortrait(portrait),
                      scale: 1,
                      selected: portrait == _portrait,
                      child: Text(
                        context.l10n.upper(label),
                        style: PmText.labelSm.copyWith(
                          color: portrait == _portrait ? c.accent : _white.withValues(alpha: .75),
                        ),
                      ),
                    ),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _viewfinder(_Settings s) => LayoutBuilder(builder: (context, box) {
        final aspect = s.ratio.aspect;
        final height = aspect == null ? box.maxHeight : min(box.maxWidth / aspect, box.maxHeight);
        final size = Size(box.maxWidth, height);
        final focus = _focus;
        return Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: size.width,
            height: size.height,
            clipBehavior: Clip.hardEdge,
            decoration: const BoxDecoration(),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              // Where to focus is chosen by sight.
              excludeFromSemantics: true,
              onTapUp: (tap) {
                final p = Offset(tap.localPosition.dx / size.width, tap.localPosition.dy / size.height);
                setState(() {
                  _focus = p;
                  _focusCount++;
                });
                _camera.focusAt(p);
              },
              child: Stack(fit: StackFit.expand, children: [
                _camera.preview(),
                if (s.grid) CustomPaint(painter: _ThirdsPainter()),
                if (focus != null)
                  Align(
                    alignment: FractionalOffset(focus.dx, focus.dy),
                    child: FractionalTranslation(
                      // Align keeps the ring inside; this centres it on the tap.
                      translation: Offset(focus.dx - .5, focus.dy - .5),
                      child: _FocusRing(key: ValueKey(_focusCount)),
                    ),
                  ),
                if (_countdown case final n?)
                  Container(
                    color: _black.withValues(alpha: .25),
                    alignment: Alignment.center,
                    child: Semantics(
                      liveRegion: true,
                      child: Text('$n', style: PmText.displayLg.copyWith(color: _white, shadows: PmShadows.lg)),
                    ),
                  ),
                if (_flashCount > 0)
                  IgnorePointer(
                    child: TweenAnimationBuilder(
                      key: ValueKey(_flashCount),
                      tween: Tween(begin: .85, end: 0.0),
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOut,
                      builder: (_, opacity, _) => ColoredBox(color: _white.withValues(alpha: opacity)),
                    ),
                  ),
              ]),
            ),
          ),
        );
      });

  Widget _topBar(_Settings s) {
    final c = context.pm;
    final l = context.l10n;
    Widget button(IconData icon, String label, VoidCallback onTap, {bool? selected}) => PmPressable(
          onTap: onTap,
          scale: .95,
          label: label,
          selected: selected,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: c.onSurface.withValues(alpha: .7), shape: BoxShape.circle),
            child: Icon(icon, size: 20, color: _white),
          ),
        );
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16 + MediaQuery.viewPaddingOf(context).top, 16, 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_black.withValues(alpha: .6), _black.withValues(alpha: 0)],
        ),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        button(Symbols.close, l.closeCamera, _leave),
        if (_camera.lens.value.hasFlash) button(
          switch (s.flash) {
            CameraFlash.auto => Symbols.flash_auto,
            CameraFlash.on => Symbols.flash_on,
            CameraFlash.off => Symbols.flash_off,
          },
          l.labelValue(l.flash, _flashName(l, s.flash)),
          () => _setFlash(CameraFlash.values[(s.flash.index + 1) % 3]),
        ),
        button(s.grid ? Symbols.grid_on : Symbols.grid_off, l.toggleGrid, () => _setGrid(!s.grid), selected: s.grid),
        button(
          switch (s.timer) { 0 => Symbols.timer_off, 3 => Symbols.timer_3, _ => Symbols.timer_10 },
          l.labelValue(l.timer, s.timer == 0 ? l.off : l.timerSeconds(s.timer)),
          () => _setTimer(switch (s.timer) { 0 => 3, 3 => 10, _ => 0 }),
        ),
        button(Symbols.tune, l.moreCameraOptions, _openSettings),
      ]),
    );
  }
}

String _flashName(AppLocalizations l, CameraFlash flash) => switch (flash) {
      CameraFlash.auto => l.auto,
      CameraFlash.on => l.on,
      CameraFlash.off => l.off,
    };

class _ThirdsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _white.withValues(alpha: .3)
      ..strokeWidth = 1;
    for (final part in [1 / 3, 2 / 3]) {
      canvas
        ..drawLine(Offset(size.width * part, 0), Offset(size.width * part, size.height), paint)
        ..drawLine(Offset(0, size.height * part), Offset(size.width, size.height * part), paint);
    }
  }

  @override
  bool shouldRepaint(_ThirdsPainter old) => false;
}

/// Shrinks onto the point, then fades.
class _FocusRing extends StatelessWidget {
  const _FocusRing({super.key});

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: TweenAnimationBuilder(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1100),
          builder: (_, t, child) {
            final landing = Curves.easeOut.transform((t / .4).clamp(0, 1));
            final fading = Curves.easeOut.transform(((t - .4) / .6).clamp(0, 1));
            return Opacity(
              opacity: (.4 + .6 * landing) * (1 - fading),
              child: Transform.scale(scale: 1.25 - .25 * landing, child: child),
            );
          },
          child: Container(
            width: 64,
            height: 64,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: context.pm.accent, width: 2),
              shape: BoxShape.circle,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: _white.withValues(alpha: .7)),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      );
}

class _ZoomPill extends StatelessWidget {
  const _ZoomPill({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.onSurface.withValues(alpha: .7),
        borderRadius: BorderRadius.circular(PmRadius.full),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
        for (final (zoom, label) in const [(1.0, '1×'), (1.4, '1.4×'), (2.0, '2×')])
          PmPressable(
            onTap: () => onChanged(zoom),
            scale: 1,
            selected: zoom == value,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: zoom == value ? _white : null,
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Text(label, style: PmText.labelSm.copyWith(color: zoom == value ? c.onSurface : _white)),
            ),
          ),
      ]),
    );
  }
}

class _NoAccess extends StatelessWidget {
  const _NoAccess({required this.onRetry, required this.onGallery});

  final VoidCallback onRetry, onGallery;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget button(String label, Color color, VoidCallback onTap) => PmPressable(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(PmRadius.full)),
            child: Text(label, style: PmText.labelMd.copyWith(color: _white)),
          ),
        );
    return Container(
      color: _black.withValues(alpha: .95),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Symbols.no_photography, size: 30, color: c.accent),
          const SizedBox(height: 12),
          Text(l.cameraAccessNeeded, style: PmText.headlineMd.copyWith(color: _white)),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              l.cameraAccessNeededBody,
              textAlign: TextAlign.center,
              style: PmText.bodyMd.copyWith(color: _white.withValues(alpha: .8)),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: [
            button(l.tryAgain, c.primary, onRetry),
            button(l.useGallery, c.onSurface, onGallery),
          ]),
        ]),
      ),
    );
  }
}

class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet({
    required this.settings,
    required this.hasFlash,
    required this.onFlash,
    required this.onGrid,
    required this.onTimer,
    required this.onRatio,
  });

  final _Settings settings;
  final bool hasFlash;
  final ValueChanged<CameraFlash> onFlash;
  final ValueChanged<bool> onGrid;
  final ValueChanged<int> onTimer;
  final ValueChanged<_Ratio> onRatio;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    const wide = EdgeInsets.symmetric(horizontal: 12, vertical: 4);
    // Wraps, so large text moves a control under its label.
    Widget row(String label, Widget control) => Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Text(label, style: PmText.bodyMd.copyWith(color: context.pm.onSurface)),
            FittedBox(fit: BoxFit.scaleDown, child: control),
          ],
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
      if (hasFlash) row(
        l.flash,
        PmSegmented(
          options: [for (final f in CameraFlash.values) (f, _flashName(l, f))],
          value: settings.flash,
          onChanged: onFlash,
          itemPadding: wide,
        ),
      ),
      row(
        l.aspectRatio,
        PmSegmented(
          options: [for (final r in _Ratio.values) (r, r == _Ratio.original ? l.original : r.label)],
          value: settings.ratio,
          onChanged: onRatio,
        ),
      ),
      row(
        l.grid,
        PmSegmented(
          options: [(false, l.off), (true, l.on)],
          value: settings.grid,
          onChanged: onGrid,
          itemPadding: wide,
        ),
      ),
      row(
        l.timer,
        PmSegmented(
          options: [(0, l.off), (3, l.timerSeconds(3)), (10, l.timerSeconds(10))],
          value: settings.timer,
          onChanged: onTimer,
          itemPadding: wide,
        ),
      ),
    ]);
  }
}
