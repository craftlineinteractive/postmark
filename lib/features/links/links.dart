import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show MaterialLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config.dart' as config;
import '../../core/widgets/pm_overlays.dart';
import '../../l10n/l10n.dart';

/// The version of the installed app, like 1.0.0.
final appVersionProvider = FutureProvider<String>((_) async => (await PackageInfo.fromPlatform()).version);

/// Opens things outside the app. False if the phone could not.
abstract interface class LinkOpener {
  Future<bool> open(Uri link);
  Future<bool> rate();
}

class DeviceLinkOpener implements LinkOpener {
  const DeviceLinkOpener();

  @override
  Future<bool> open(Uri link) => _try(() => launchUrl(link, mode: LaunchMode.externalApplication));

  @override
  Future<bool> rate() => _try(() async {
        await InAppReview.instance.openStoreListing();
        return true;
      });

  static Future<bool> _try(Future<bool> Function() action) async {
    try {
      return await action();
    } on PlatformException {
      return false;
    }
  }
}

final linkOpenerProvider = Provider<LinkOpener>((_) => const DeviceLinkOpener());

/// Postmark's pages and address. One that is empty is not offered yet.
class AppLinks {
  const AppLinks({required this.privacy, required this.terms, required this.support});

  final String privacy, terms, support;
}

final appLinksProvider = Provider<AppLinks>(
  (_) => const AppLinks(privacy: config.privacyPolicyUrl, terms: config.termsUrl, support: config.supportEmail),
);

/// Opens a page of [AppLinks], or says why not.
Future<void> openPage(BuildContext context, WidgetRef ref, String page) async {
  final l = context.l10n;
  if (page.isEmpty) return showPmToast(context, l.linkUnavailable);
  final opened = await ref.read(linkOpenerProvider).open(Uri.parse(page));
  if (!opened && context.mounted) showPmToast(context, l.linkNotOpened);
}

Future<void> rateApp(BuildContext context, WidgetRef ref) async {
  final opened = await ref.read(linkOpenerProvider).rate();
  if (!opened && context.mounted) showPmToast(context, context.l10n.linkNotOpened);
}

/// Starts a mail to support. Without a mail app, shows the address to copy.
Future<void> contactSupport(BuildContext context, WidgetRef ref) async {
  final l = context.l10n;
  final address = ref.read(appLinksProvider).support;
  if (address.isEmpty) return showPmToast(context, l.linkUnavailable);
  final subject = Uri.encodeComponent('POSTMARK ${ref.read(appVersionProvider).value ?? ''}'.trim());
  if (await ref.read(linkOpenerProvider).open(Uri.parse('mailto:$address?subject=$subject'))) return;
  if (!context.mounted) return;
  final copy = await showPmConfirm(
    context,
    title: l.contactSupport,
    body: l.supportAddress(address),
    confirm: MaterialLocalizations.of(context).copyButtonLabel,
    danger: false,
  );
  if (copy) await Clipboard.setData(ClipboardData(text: address));
}
