import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/draft_store.dart';
import '../../l10n/l10n.dart';
import '../../premium/premium_controller.dart';
import '../../premium/premium_gate.dart';
import '../../stamp/stamp_date.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';
import '../create/pick_photo.dart';
import '../create/stamp_draft.dart';
import 'editor_canvas.dart';
import 'editor_controller.dart';
import 'editor_palette.dart';
import 'layers_sheet.dart';
import 'photo_panel.dart';
import 'style_panels.dart';

enum _Tool { photo, frame, border, background, text, elements, effects, layout }

enum _More { guides, layers, reset, save }

class EditorScreen extends ConsumerStatefulWidget {
  const EditorScreen({super.key});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  _Tool _tool = _Tool.photo;
  CanvasLayer _selected = CanvasLayer.photo;
  int _zoom = 100;
  bool _guides = false;
  bool _closing = false;
  late final StampDraft _opened;

  @override
  void initState() {
    super.initState();
    _opened = ref.read(stampDraftProvider);
    _draft.at(CreateStep.editor);
  }

  /// Whether it worked.
  Future<bool> _saveDraft() async {
    final l = context.l10n;
    var saved = true;
    try {
      await _draft.save();
    } catch (_) {
      saved = false;
    }
    if (mounted) _toast(saved ? l.draftSaved : l.draftNotSaved);
    return saved;
  }

  /// Asks first if changes made here would be lost.
  Future<void> _close() async {
    if (_closing) return;
    _closing = true;
    try {
      _edits.settle();
      final now = ref.read(stampDraftProvider);
      if ((now.design != _opened.design || now.form != _opened.form) && !await _draft.kept()) {
        if (!mounted) return;
        final save = await _askToSave();
        if (save == null || !mounted) return;
        if (!save) {
          _draft.restore(_opened, form: true);
        } else if (!await _saveDraft()) {
          return;
        }
      }
      if (!mounted) return;
      context.canPop() ? context.pop() : context.go('/create/format');
    } finally {
      _closing = false;
    }
  }

  /// Null to stay.
  Future<bool?> _askToSave() {
    final l = context.l10n;
    return showPmDialog<bool>(
      context,
      builder: (context) => PmDialogCard(title: l.saveChangesTitle, children: [
        Text(l.saveChangesBody, style: PmText.bodyMd.copyWith(color: context.pm.onSurfaceVariant)),
        PmButtonPair(
          cancel: l.discard,
          confirm: l.saveDraft,
          onCancel: () => Navigator.pop(context, false),
          onConfirm: () => Navigator.pop(context, true),
        ),
      ]),
    );
  }

  StampDraftController get _draft => ref.read(stampDraftProvider.notifier);
  EditorController get _edits => ref.read(editorControllerProvider.notifier);
  EditorPalette get _palette => ref.read(editorDarkProvider) ? EditorPalette.dark : EditorPalette.light;

  void _toast(String message) => showPmToast(context, message, bottom: 80, color: context.pm.primary);

  void _choose(_Tool tool) => setState(() {
        _tool = tool;
        if (tool == _Tool.photo) _selected = CanvasLayer.photo;
        if (tool == _Tool.text) _selected = CanvasLayer.caption;
      });

  Future<void> _editCaption() async {
    _choose(_Tool.text);
    final text = await showPmTextDialog(
      context,
      title: context.l10n.editCaption,
      initial: ref.read(stampDraftProvider).design.caption,
      maxLength: 40,
    );
    if (text != null && mounted) _edits.edit((d) => d.copyWith(caption: text.trim()));
  }

  Future<void> _replace() async {
    final photo = await pickAndImport(context, ref);
    if (photo != null && mounted) _edits.replacePhoto(photo: photo.photo, takenAt: photo.takenAt);
  }

  void _restore() {
    _edits.restorePhoto();
    _toast(context.l10n.photoRestored);
  }

  void _layers() => showLayersSheet(context, _palette);

  Future<void> _more() async {
    final choice = await showGeneralDialog<_More>(
      context: context,
      barrierDismissible: true,
      barrierLabel: context.l10n.close,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 120),
      transitionBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
      pageBuilder: (_, _, _) => EditorColors(palette: _palette, child: _MoreMenu(guides: _guides)),
    );
    if (!mounted) return;
    switch (choice) {
      case _More.guides:
        setState(() => _guides = !_guides);
      case _More.layers:
        _layers();
      case _More.reset:
        _edits.resetDesign();
      case _More.save:
        await _saveDraft();
      case null:
    }
  }

  void _setDark(bool dark) => ref.read(editorDarkProvider.notifier).set(dark);

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(stampDraftProvider);
    final design = draft.design;
    final history = ref.watch(editorControllerProvider);
    final premium = ref.watch(isPremiumProvider);
    final dark = ref.watch(editorDarkProvider);
    final e = dark ? EditorPalette.dark : EditorPalette.light;
    Future<bool> locked() => ensurePremium(context, ref);
    final panel = switch (_tool) {
      _Tool.photo => PhotoPanel(
          design,
          _edits.commit,
          locked,
          premium: premium,
          onPreview: _edits.preview,
          onSettled: _edits.settle,
          onReplace: _replace,
          onRestore: _restore,
        ),
      _Tool.frame => FramePanel(design, _edits.commit, locked, premium: premium),
      _Tool.border => BorderPanel(design, _edits.commit, locked, premium: premium),
      _Tool.background => BackgroundPanel(design, _edits.commit, locked, premium: premium),
      _Tool.text => TextPanel(design, _edits.commit, locked, premium: premium, onCycle: _edits.cycleCaption),
      _Tool.elements => ElementsPanel(design, _edits.commit, locked, premium: premium),
      _Tool.effects => EffectsPanel(design, _edits.commit, locked, premium: premium),
      _Tool.layout => LayoutPanel(design, _edits.commit, locked, premium: premium),
    };
    final line = BorderSide(color: e.border);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _close();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent),
      child: EditorColors(
        palette: e,
        child: Scaffold(
          backgroundColor: e.workspace,
          resizeToAvoidBottomInset: false,
          body: Column(children: [
            _header(e, design, dark, history),
            Expanded(
              child: EditorCanvas(
                design: design.dated(draft.date, context.l10n),
                number: ref.watch(draftNumberProvider),
                zoom: _zoom,
                guides: _guides,
                selected: _selected,
                onAdjust: _edits.adjust,
                onAdjustEnd: _edits.settle,
                onPhoto: () => _choose(_Tool.photo),
                onCaption: _editCaption,
                onZoom: (zoom) => setState(() => _zoom = zoom),
                onLayers: _layers,
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: e.toolbar, border: Border(top: line)),
              child: _ToolBar(selected: _tool, onChanged: _choose),
            ),
            Container(
              padding: EdgeInsets.only(top: 12, bottom: _tool == _Tool.photo ? 4 : 12),
              decoration: BoxDecoration(color: e.toolbar, border: Border(top: line)),
              child: panel,
            ),
            Container(
              padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12 + MediaQuery.viewPaddingOf(context).bottom * .5),
              decoration: BoxDecoration(color: e.header, border: Border(top: line)),
              child: Row(spacing: 12, children: [
                PmPressable(
                  onTap: _saveDraft,
                  scale: .95,
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: e.panel,
                      border: Border.fromBorderSide(line),
                      borderRadius: BorderRadius.circular(PmRadius.full),
                    ),
                    child: Row(spacing: 6, children: [
                      Icon(Symbols.save, size: 17, color: e.text),
                      Text(
                        context.l10n.saveDraft,
                        style: PmText.labelSm.weight(FontWeight.w600).copyWith(color: e.text),
                      ),
                    ]),
                  ),
                ),
                Expanded(
                  child: PmPrimaryButton(
                    label: context.l10n.done,
                    icon: Symbols.check,
                    iconAfter: true,
                    height: 48,
                    radius: PmRadius.full,
                    onPressed: () => context.push('/create/save'),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    ),
    );
  }

  Widget _header(EditorPalette e, StampDesign design, bool dark, EditHistory edits) {
    final l = context.l10n;
    final template = templateById(design.templateId);
    Widget mode(IconData icon, String label, bool value) => PmPressable(
          onTap: () => _setDark(value),
          label: label,
          // The two sit side by side, so a wider target would cover the other.
          expandTarget: false,
          selected: dark == value,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(color: dark == value ? e.selected : null, shape: BoxShape.circle),
            child: Icon(icon, size: 14, color: dark == value ? e.accent : e.textMuted),
          ),
        );
    Widget history(IconData icon, String label, VoidCallback? onTap) => Opacity(
          opacity: onTap == null ? .4 : 1,
          child: PmIconButton(icon: icon, label: label, size: 32, iconSize: 18, color: e.textMuted, onTap: onTap),
        );
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(12, MediaQuery.viewPaddingOf(context).top, 12, 0),
      decoration: BoxDecoration(color: e.header, border: Border(bottom: BorderSide(color: e.border))),
      child: SizedBox(
        height: 47,
        child: Row(spacing: 8, children: [
          PmPressable(
            onTap: _close,
            label: l.closeEditor,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0, 6, 4, 6),
              child: ExcludeSemantics(
                child: Row(spacing: 4, children: [
                  Icon(Symbols.close, size: 20, color: e.text),
                  Text(l.editor, style: PmText.labelSm.copyWith(color: e.text)),
                ]),
              ),
            ),
          ),
          Expanded(
            child: Align(
              child: PmPressable(
                // The name is often cut short here.
                onTap: () => _toast(l.twoParts(template.name, template.premium ? l.premium : l.free)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(mainAxisSize: MainAxisSize.min, spacing: 2, children: [
                    Flexible(
                      child: Text(
                        template.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PmText.labelSm.copyWith(color: e.text),
                      ),
                    ),
                    Icon(Symbols.expand_more, size: 16, color: e.textMuted),
                  ]),
                ),
              ),
            ),
          ),
          Row(mainAxisSize: MainAxisSize.min, spacing: 2, children: [
            history(Symbols.undo, l.undo, edits.past.isEmpty ? null : _edits.undo),
            history(Symbols.redo, l.redo, edits.future.isEmpty ? null : _edits.redo),
            const SizedBox(),
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: e.panel,
                border: Border.all(color: e.border),
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Row(children: [
                mode(Symbols.light_mode, l.lightWorkspace, false),
                mode(Symbols.dark_mode, l.darkWorkspace, true),
              ]),
            ),
            PmIconButton(
              icon: Symbols.more_vert,
              label: l.moreEditorOptions,
              size: 32,
              iconSize: 18,
              color: e.text,
              onTap: _more,
            ),
          ]),
        ]),
      ),
    );
  }
}

class _ToolBar extends StatelessWidget {
  const _ToolBar({required this.selected, required this.onChanged});

  final _Tool selected;
  final ValueChanged<_Tool> onChanged;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(spacing: 4, children: [
        for (final (tool, icon, label) in [
          (_Tool.photo, Symbols.image, l.toolPhoto),
          (_Tool.frame, Symbols.filter_frames, l.toolFrame),
          (_Tool.border, Symbols.border_outer, l.toolBorder),
          (_Tool.background, Symbols.format_color_fill, l.toolBackground),
          (_Tool.text, Symbols.title, l.toolText),
          (_Tool.elements, Symbols.auto_awesome, l.toolElements),
          (_Tool.effects, Symbols.auto_fix_high, l.toolEffects),
          (_Tool.layout, Symbols.dashboard, l.toolLayout),
        ])
          PmPressable(
            onTap: () => onChanged(tool),
            selected: tool == selected,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: tool == selected ? e.selected : null,
                borderRadius: BorderRadius.circular(PmRadius.md),
              ),
              child: Column(spacing: 2, children: [
                Icon(icon, size: 18, color: tool == selected ? e.accent : e.textMuted),
                Text(label, style: PmText.labelSm.copyWith(color: tool == selected ? e.accent : e.textMuted)),
              ]),
            ),
          ),
      ]),
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.guides});

  final bool guides;

  @override
  Widget build(BuildContext context) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    Widget item(_More value, String label, IconData icon) => PmPressable(
          onTap: () => Navigator.pop(context, value),
          scale: 1,
          expandTarget: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(spacing: 8, children: [
              Expanded(child: Text(label, style: PmText.labelSm.copyWith(color: e.text))),
              Icon(icon, size: 16, color: e.textMuted),
            ]),
          ),
        );
    return Stack(children: [
      PositionedDirectional(
        top: 48 + MediaQuery.viewPaddingOf(context).top,
        end: 12,
        width: 208,
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: e.header,
              border: Border.all(color: e.border),
              borderRadius: BorderRadius.circular(PmRadius.md),
              boxShadow: [
                cssShadow(22, 44, .42, spread: -12, color: Colors.black),
                cssShadow(6, 16, .22, spread: -4, color: Colors.black),
              ],
            ),
            child: Column(children: [
              item(_More.guides, guides ? l.hideGuides : l.showGuides, guides ? Symbols.grid_off : Symbols.grid_on),
              item(_More.layers, l.layers, Symbols.layers),
              item(_More.reset, l.resetDesign, Symbols.restart_alt),
              item(_More.save, l.saveDraftMenu, Symbols.save),
            ]),
          ),
        ),
      ),
    ]);
  }
}
