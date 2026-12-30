import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../l10n/l10n.dart';
import '../theme/pm_colors.dart';
import '../theme/pm_text.dart';
import 'pm_buttons.dart';
import 'pm_logo.dart';
import 'pm_pressable.dart';

class _HeaderBar extends StatelessWidget {
  const _HeaderBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(bottom: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
      ),
      child: SafeArea(bottom: false, child: child),
    );
  }
}

/// Logo and name, with one optional control on the right. Used by the tabs.
class PmBrandHeader extends StatelessWidget {
  const PmBrandHeader({super.key, this.trailing});

  final Widget? trailing;

  @override
  Widget build(BuildContext context) => _HeaderBar(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 10),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            PmPressable(
              scale: 1,
              onTap: () => GoRouter.maybeOf(context)?.go('/home'),
              child: Row(children: [
                const PmLogo(),
                const SizedBox(width: 8),
                Text(
                  context.l10n.brandName,
                  style: PmText.labelMd.copyWith(color: context.pm.onSurface),
                ),
              ]),
            ),
            ?trailing,
          ]),
        ),
      );
}

/// Back arrow, title and actions, 48 dp high. Used by every pushed screen.
class PmBackHeader extends StatelessWidget {
  const PmBackHeader({super.key, this.title, this.small = false, this.inset = 16, this.actions = const [], this.onBack});

  final String? title;

  /// Shows [title] as small text beside the arrow.
  final bool small;

  /// Space beside the arrow and the actions when [small].
  final double inset;
  final List<Widget> actions;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => _HeaderBar(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 47),
          child: Padding(
            padding: EdgeInsetsDirectional.only(start: small ? inset - 6 : 12, end: small ? inset : 12),
            child: Row(children: [
              PmIconButton(
                icon: Symbols.arrow_back,
                label: context.l10n.back,
                size: small ? 32 : 36,
                onTap: onBack ?? () => pmGoBack(context),
              ),
              SizedBox(width: small ? 0 : 8),
              Expanded(
                child: title == null
                    ? const SizedBox()
                    : Semantics(
                        header: true,
                        child: Text(
                          title!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: (small ? PmText.labelSm : PmText.headlineMd).copyWith(color: context.pm.onSurface),
                        ),
                      ),
              ),
              ...actions,
            ]),
          ),
        ),
      );
}

/// A close button, the name and one action, over a screen that is not part of
/// the way through the app.
class PmCloseHeader extends StatelessWidget {
  const PmCloseHeader({super.key, required this.closeLabel, required this.action});

  final String closeLabel;
  final Widget action;

  @override
  Widget build(BuildContext context) => _HeaderBar(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 47),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, end: 16),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              PmIconButton(icon: Symbols.close, label: closeLabel, onTap: () => pmGoBack(context)),
              Text(context.l10n.brandName, style: PmText.labelMd.copyWith(color: context.pm.onSurface)),
              action,
            ]),
          ),
        ),
      );
}

/// Leaves the screen, or opens Home when there is nothing to go back to.
void pmGoBack(BuildContext context) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.maybePop();
  } else {
    GoRouter.maybeOf(context)?.go('/home');
  }
}
