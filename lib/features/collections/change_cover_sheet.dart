import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../l10n/l10n.dart';

enum CoverChange { gallery, builtIn }

Future<CoverChange?> showChangeCoverSheet(BuildContext context) => showPmSheet<CoverChange>(
      context,
      title: context.l10n.changeCoverTitle,
      gap: 8,
      builder: (context) => Column(spacing: 4, children: [
        PmSheetRow(
          icon: Symbols.photo_library,
          iconColor: context.pm.primary,
          label: context.l10n.coverFromGallery,
          onTap: () => Navigator.pop(context, CoverChange.gallery),
        ),
        PmSheetRow(
          icon: Symbols.auto_awesome,
          label: context.l10n.coverCycle,
          onTap: () => Navigator.pop(context, CoverChange.builtIn),
        ),
      ]),
    );
