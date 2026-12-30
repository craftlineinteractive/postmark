import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_design.dart';
import '../create/stamp_draft.dart';
import 'editor_controller.dart';
import 'editor_palette.dart';

Future<void> showLayersSheet(BuildContext context, EditorPalette palette) => showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      barrierColor: context.pm.onSurface.withValues(alpha: .5),
      builder: (_) => EditorColors(palette: palette, child: const _LayersSheet()),
    );

class _LayersSheet extends ConsumerWidget {
  const _LayersSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = EditorPalette.of(context);
    final l = context.l10n;
    final design = ref.watch(stampDraftProvider).design;
    final below = MediaQuery.viewPaddingOf(context).bottom;

    Widget row(String name, {bool? visible, VoidCallback? onTap, bool last = false}) {
      final content = Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: e.border))),
        child: Row(children: [
          Expanded(child: Text(name, style: PmText.labelSm.copyWith(color: e.text))),
          Icon(
            switch (visible) { null => Symbols.lock, true => Symbols.visibility, false => Symbols.visibility_off },
            size: 17,
            color: e.textMuted,
          ),
        ]),
      );
      if (visible == null) return content;
      return PmPressable(
        onTap: onTap,
        scale: 1,
        expandTarget: false,
        label: visible ? l.hideLayer(name) : l.showLayer(name),
        child: ExcludeSemantics(child: content),
      );
    }

    Widget layer(StampLayer layer, String name) => row(
          name,
          visible: design.shows(layer) && (layer != StampLayer.postmark || design.showPostmark),
          onTap: () => ref.read(editorControllerProvider.notifier).edit((d) => d.toggled(layer)),
        );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: e.header,
        border: Border(top: BorderSide(color: e.border)),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(PmRadius.lg)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, below > 24 ? below : 24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(l.stampLayers, style: PmText.headlineMd.copyWith(color: e.text)),
              ),
            ),
            PmIconButton(
              icon: Symbols.close,
              label: l.close,
              size: 32,
              color: e.textMuted,
              onTap: () => Navigator.pop(context),
            ),
          ]),
          const SizedBox(height: 12),
          layer(StampLayer.postmark, l.layerPostmark),
          layer(StampLayer.title, l.layerTitle),
          layer(StampLayer.frame, l.layerFrame),
          layer(StampLayer.photo, l.layerPhoto),
          row(l.layerPaper, last: true),
        ]),
      ),
    );
  }
}
