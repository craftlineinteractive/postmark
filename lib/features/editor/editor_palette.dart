import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/settings_store.dart';

/// The editor's own colours. They surround the stamp and never change it.
@immutable
class EditorPalette {
  const EditorPalette._({
    required this.workspace,
    required this.header,
    required this.toolbar,
    required this.panel,
    required this.text,
    required this.textMuted,
    required this.border,
    required this.selected,
    required this.accent,
    required this.disabled,
  });

  static const dark = EditorPalette._(
    workspace: Color(0xFF191919),
    header: Color(0xFF222222),
    toolbar: Color(0xFF252525),
    panel: Color(0xFF2D2D2D),
    text: Color(0xFFFFFFFF),
    textMuted: Color(0xFFB7B7B7),
    border: Color(0xFF3A3A3A),
    selected: Color(0xFF42302D),
    accent: Color(0xFFE98270),
    disabled: Color(0xFF777777),
  );

  static const light = EditorPalette._(
    workspace: Color(0xFFF7F7F5),
    header: Color(0xFFFFFFFF),
    toolbar: Color(0xFFFFFFFF),
    panel: Color(0xFFF0F0ED),
    text: Color(0xFF282522),
    textMuted: Color(0xFF77736E),
    border: Color(0xFFE6E4E0),
    selected: Color(0xFFFFF0EB),
    accent: Color(0xFFC2503D),
    disabled: Color(0xFFA8A39D),
  );

  final Color workspace, header, toolbar, panel, text, textMuted, border, selected, accent, disabled;

  static EditorPalette of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<EditorColors>()!.palette;
}

class EditorColors extends InheritedWidget {
  const EditorColors({super.key, required this.palette, required super.child});

  final EditorPalette palette;

  @override
  bool updateShouldNotify(EditorColors old) => old.palette != palette;
}

/// Shared with Settings, which has the same switch.
class EditorDark extends Notifier<bool> {
  @override
  bool build() => ref.watch(settingsProvider.select((s) => s.editorDark));

  void set(bool dark) => ref.read(settingsProvider).editorDark = dark;
}

final editorDarkProvider = NotifierProvider<EditorDark, bool>(EditorDark.new);
