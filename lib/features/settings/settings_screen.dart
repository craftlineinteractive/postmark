import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/format.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../core/widgets/pm_section.dart';
import '../../data/settings_store.dart';
import '../../data/storage_usage.dart';
import '../../l10n/l10n.dart';
import '../links/links.dart';

/// Each language in its own words, so nobody has to read another to find it.
const _languages = {
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
  'de': 'Deutsch',
  'it': 'Italiano',
  'pt': 'Português (Brasil)',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'ru': 'Русский',
  'tr': 'Türkçe',
  'ar': 'العربية',
  'hi': 'हिन्दी',
  'bn': 'বাংলা',
  'id': 'Bahasa Indonesia',
  'vi': 'Tiếng Việt',
  'th': 'ไทย',
  'zh': '简体中文',
  'zh_Hant': '繁體中文',
  'ja': '日本語',
  'ko': '한국어',
};

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _chooseLanguage(BuildContext context, SettingsStore settings, String current) async {
    final l = context.l10n;
    final code = await showPmSheet<String>(
      context,
      title: l.appLanguage,
      builder: (context) {
        final c = context.pm;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
          for (final MapEntry(key: code, value: name) in _languages.entries)
            PmPressable(
              onTap: () => Navigator.pop(context, code),
              scale: 1,
              selected: code == current,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(children: [
                  Expanded(child: Text(name, style: PmText.bodyMd.copyWith(color: c.onSurface))),
                  if (code == current) Icon(Symbols.check, size: 18, color: c.primary),
                ]),
              ),
            ),
        ]);
      },
    );
    if (code == null) return;
    settings.localeCode = code;
    // Said in the language just chosen: the screen itself changes with the next frame.
    final spoken = switch (code.split('_')) {
      [final language, final script] => Locale.fromSubtags(languageCode: language, scriptCode: script),
      _ => Locale(code),
    };
    if (context.mounted) showPmToast(context, lookupAppLocalizations(spoken).languageSet(_languages[code]!));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final settings = ref.watch(settingsProvider);
    final storage = ref.watch(storageUsageProvider);
    final version = ref.watch(appVersionProvider).value;
    final links = ref.watch(appLinksProvider);
    final shown = Localizations.localeOf(context).toString();
    final language = settings.localeCode ?? (_languages.containsKey(shown) ? shown : 'en');
    void toast(String message) => showPmToast(context, message);

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBrandHeader(
          trailing: PmIconButton(
            icon: Symbols.workspace_premium,
            label: l.postmarkPremium,
            color: c.primary,
            background: c.accentBlush,
            border: c.outlineVariant,
            onTap: () => context.push('/premium'),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(20, 16, 20, MediaQuery.paddingOf(context).bottom + 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 20, children: [
              Semantics(
                header: true,
                child: Text(l.settingsTitle, style: PmText.displayLgMobile.copyWith(color: c.onSurface)),
              ),
              PmSection(title: l.appearance, child: _Appearance(settings, onToast: toast)),
              PmSection(
                title: l.storageAndBackup,
                child: PmCard.list(children: [
                  _Row(
                    icon: Symbols.cloud_upload,
                    label: l.backupAndRestore,
                    value: switch (settings.lastBackup) {
                      null => l.googleDrive,
                      final time => DateFormat.yMMMd(l.localeName).format(time),
                    },
                    onTap: () => context.push('/backup'),
                  ),
                  _Row(
                    icon: Symbols.smartphone,
                    label: l.localStorage,
                    value: switch (storage.value) {
                      null => l.calculating,
                      final bytes => l.storageUsed(formatBytes(l, bytes)),
                    },
                    chevron: false,
                    onTap: () {
                      ref.invalidate(storageUsageProvider);
                      toast(l.storageRefreshed);
                    },
                  ),
                ]),
              ),
              PmSection(
                title: l.preferences,
                child: PmCard.list(children: [
                  _Row(
                    icon: Symbols.vibration,
                    label: l.hapticFeedback,
                    control: PmSwitch(
                      label: l.hapticFeedback,
                      value: settings.haptics,
                      onChanged: (on) {
                        settings.haptics = on;
                        toast(on ? l.hapticsOn : l.hapticsOff);
                      },
                    ),
                  ),
                  _Row(
                    icon: Symbols.image,
                    label: l.exportFormat,
                    padding: 10,
                    control: PmSegmented<ExportFormat>(
                      options: [for (final f in ExportFormat.values) (f, f.name.toUpperCase())],
                      value: settings.exportFormat,
                      onChanged: (format) {
                        settings.exportFormat = format;
                        toast(l.exportFormatSet(format.name.toUpperCase()));
                      },
                    ),
                  ),
                  _Row(
                    icon: Symbols.save,
                    label: l.autoSaveDrafts,
                    control: PmSwitch(
                      label: l.autoSaveDrafts,
                      value: settings.autoSaveDrafts,
                      onChanged: (on) {
                        settings.autoSaveDrafts = on;
                        toast(on ? l.autoSaveOn : l.autoSaveOff);
                      },
                    ),
                  ),
                  _Row(
                    icon: Symbols.language,
                    label: l.appLanguage,
                    value: _languages[language],
                    onTap: () => _chooseLanguage(context, settings, language),
                  ),
                ]),
              ),
              PmSection(
                title: l.premium,
                child: PmCard(
                  low: true,
                  child: _Row(
                    icon: Symbols.workspace_premium,
                    badge: true,
                    label: l.postmarkPremium,
                    value: l.managePremium,
                    onTap: () => context.push('/premium'),
                  ),
                ),
              ),
              PmSection(
                title: l.aboutAndSupport,
                child: PmCard.list(children: [
                  for (final (icon, label, onTap) in [
                    (Symbols.policy, l.privacyPolicy, () => openPage(context, ref, links.privacy)),
                    (Symbols.description, l.termsOfService, () => openPage(context, ref, links.terms)),
                    (Symbols.mail, l.contactSupport, () => contactSupport(context, ref)),
                    (Symbols.star, l.ratePostmark, () => rateApp(context, ref)),
                  ])
                    _Row(icon: icon, label: label, onTap: onTap),
                  _Row(
                    icon: Symbols.info,
                    label: l.appVersionLabel,
                    value: version == null ? null : l.versionValue(version),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

/// A line in a settings card: with a [control], or tappable as a whole.
class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    this.value,
    this.control,
    this.onTap,
    this.chevron = true,
    this.badge = false,
    this.padding = 12,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? control;
  final VoidCallback? onTap;

  /// Shown only when the row can be tapped.
  final bool chevron;

  /// Puts the icon on a round tint.
  final bool badge;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final row = Padding(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: padding),
      child: Row(children: [
        if (badge)
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: c.accentBlush, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: c.primary),
          )
        else
          Icon(icon, size: 20, color: c.onSurfaceVariant),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: PmText.bodyMd.copyWith(color: c.onSurface))),
        // The Premium row has room for no more in the mockup.
        SizedBox(width: badge ? 0 : 12),
        if (value != null) Text(value!, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
        ?control,
        if (onTap != null && chevron) ...[
          const SizedBox(width: 4),
          Icon(Symbols.chevron_right, size: 18, color: c.onSurfaceVariant),
        ],
      ]),
    );
    return onTap == null ? row : PmPressable(onTap: onTap, scale: 1, child: row);
  }
}

class _Appearance extends StatelessWidget {
  const _Appearance(this.settings, {required this.onToast});

  final SettingsStore settings;
  final ValueChanged<String> onToast;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    String name(PmAccent accent) => switch (accent) {
          PmAccent.coral => l.accentCoral,
          PmAccent.lavender => l.accentLavender,
          PmAccent.sage => l.accentSage,
          PmAccent.butter => l.accentButter,
          PmAccent.rose => l.accentRose,
          PmAccent.teal => l.accentTeal,
        };
    final label = PmText.bodyMd.copyWith(color: c.onSurface);
    return PmCard(
      low: true,
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
        Column(spacing: 12, children: [
          Row(spacing: 8, children: [
            Expanded(child: Text(l.accentColour, style: label)),
            ExcludeSemantics(
              child: Text(name(settings.accent), style: PmText.labelSm.copyWith(color: c.primary)),
            ),
          ]),
          Row(spacing: 10, children: [
            for (final accent in PmAccent.values)
              Expanded(
                child: Center(
                  child: _Swatch(
                    accent,
                    name: name(accent),
                    selected: accent == settings.accent,
                    onTap: () {
                      settings.accent = accent;
                      onToast(l.themeApplied(name(accent)));
                    },
                  ),
                ),
              ),
          ]),
        ]),
        const PmLine(),
        Row(spacing: 12, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.editorAppearance, style: label),
              Text(l.editorAppearanceNote, style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
            ]),
          ),
          PmSegmented<bool>(
            options: [(false, l.lightMode), (true, l.darkMode)],
            icons: const {false: Symbols.light_mode, true: Symbols.dark_mode},
            value: settings.editorDark,
            onChanged: (dark) {
              settings.editorDark = dark;
              onToast(dark ? l.editorSetDark : l.editorSetLight);
            },
          ),
        ]),
      ]),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.accent, {required this.name, required this.selected, required this.onTap});

  final PmAccent accent;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      label: name,
      selected: selected,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: accent.accent,
          shape: BoxShape.circle,
          border: selected ? null : Border.all(color: c.outlineVariant.withValues(alpha: .8)),
          // A ring 2 px away from the colour.
          boxShadow: selected
              ? [BoxShadow(color: c.onSurface, spreadRadius: 4), BoxShadow(color: c.surface, spreadRadius: 2)]
              : const [],
        ),
        child: selected
            ? Icon(Symbols.check, size: 16, color: accent == PmAccent.butter ? c.onSurface : c.onPrimary)
            : null,
      ),
    );
  }
}
