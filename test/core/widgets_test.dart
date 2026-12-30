import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:postmark/core/widgets/pm_buttons.dart';
import 'package:postmark/core/widgets/pm_controls.dart';
import 'package:postmark/core/widgets/pm_nav_bar.dart';
import 'package:postmark/core/widgets/pm_overlays.dart';
import 'package:postmark/core/widgets/pm_pressable.dart';
import 'package:postmark/core/widgets/perforated_paper.dart';

import '../support/harness.dart';

void main() {
  testWidgets('a second message in the same moment takes the place of the first', (t) async {
    await pumpScreen(t, Builder(
      builder: (context) => TextButton(
        onPressed: () {
          showPmToast(context, 'First');
          showPmToast(context, 'Second');
        },
        child: const Text('Tell'),
      ),
    ));
    await t.tap(find.text('Tell'));
    await t.pump();
    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
    await t.pump(const Duration(seconds: 3));
    await t.pump();
    expect(find.text('Second'), findsNothing);
  });

  testWidgets('busy or disabled button ignores taps', (t) async {
    var taps = 0;
    await pumpScreen(t, PmPrimaryButton(label: 'Go', busy: true, onPressed: () => taps++));
    await t.tap(find.byType(PmPrimaryButton), warnIfMissed: false);
    await pumpScreen(t, const PmPrimaryButton(label: 'Go'));
    await t.tap(find.byType(PmPrimaryButton), warnIfMissed: false);
    expect(taps, 0);
    await pumpScreen(t, PmPrimaryButton(label: 'Go', onPressed: () => taps++));
    await t.tap(find.byType(PmPrimaryButton));
    expect(taps, 1);
  });

  testWidgets('text dialog returns null on cancel and trims on save', (t) async {
    final results = <String?>[];
    await pumpScreen(t, _Opener((c) async {
      results.add(await showPmTextDialog(c, title: 'Rename stamp', initial: 'Goa', maxLength: 10));
    }));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    expect(find.text('Goa'), findsOneWidget);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), '  Amalfi  ');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(results, [null, 'Amalfi']);
  });

  testWidgets('confirm returns true only from the confirm button', (t) async {
    final results = <bool>[];
    await pumpScreen(t, _Opener((c) async {
      results.add(await showPmConfirm(c, title: 'Delete stamp?', body: 'Gone.', confirm: 'Delete'));
    }));
    for (final button in ['Cancel', 'Delete']) {
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await t.tap(find.text(button));
      await t.pumpAndSettle();
    }
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tapAt(const Offset(5, 5)); // outside the dialog
    await t.pumpAndSettle();
    expect(results, [false, true, false]);
  });

  testWidgets('a second toast replaces the first', (t) async {
    late BuildContext context;
    await pumpScreen(t, Builder(builder: (c) {
      context = c;
      return const SizedBox();
    }));
    showPmToast(context, 'A');
    await t.pump();
    expect(find.text('A'), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    showPmToast(context, 'B');
    await t.pump();
    expect(find.text('A'), findsNothing);
    expect(find.text('B'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 2100));
    expect(find.text('B'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 100));
    expect(find.text('B'), findsNothing);
  });

  testWidgets('sheet closes from its close button and returns a value', (t) async {
    final results = <int?>[];
    await pumpScreen(t, _Opener((c) async {
      results.add(await showPmSheet<int>(
        c,
        title: 'Pick',
        builder: (c) => TextButton(onPressed: () => Navigator.pop(c, 7), child: const Text('seven')),
      ));
    }));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Close'));
    await t.pumpAndSettle();
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.text('seven'));
    await t.pumpAndSettle();
    expect(results, [null, 7]);
  });

  testWidgets('nav bar fits 360 wide at text scale 1.3', (t) async {
    for (final tab in [null, ...PmTab.values]) {
      await pumpScreen(
        t,
        Align(
          alignment: Alignment.bottomCenter,
          child: PmNavBar(current: tab, onTab: (_) {}, onCreate: () {}),
        ),
        size: const Size(360, 640),
        textScale: 1.3,
      );
      expect(t.takeException(), isNull);
    }
  });

  testWidgets('nav bar reports the tapped tab and Create', (t) async {
    final taps = <Object>[];
    await pumpScreen(
      t,
      Align(
        alignment: Alignment.bottomCenter,
        child: PmNavBar(current: PmTab.home, onTab: taps.add, onCreate: () => taps.add('create')),
      ),
    );
    await t.tap(find.text('Explore'));
    await t.tap(find.byIcon(Symbols.add));
    await t.tap(find.text('Settings'));
    expect(taps, [PmTab.explore, 'create', PmTab.settings]);
  });

  testWidgets('a small control still has a 48 dp target', (t) async {
    var taps = 0;
    await pumpScreen(
      t,
      Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Stack(alignment: Alignment.center, children: [
            PmPressable(onTap: () => taps++, child: const SizedBox(width: 24, height: 24)),
          ]),
        ),
      ),
    );
    final centre = t.getCenter(find.byType(PmPressable));
    expect(t.getSize(find.byType(PmPressable)), const Size(24, 24));
    await t.tapAt(centre + const Offset(0, 22));
    expect(taps, 1);
    await t.tapAt(centre + const Offset(0, 27));
    expect(taps, 1);
  });

  testWidgets('segmented control and switch report changes', (t) async {
    final changes = <Object>[];
    await pumpScreen(
      t,
      Column(children: [
        PmSegmented<int>(options: const [(1, 'One'), (2, 'Two')], value: 1, onChanged: changes.add),
        PmSwitch(value: false, label: 'Haptics', onChanged: changes.add),
      ]),
    );
    await t.tap(find.text('Two'));
    await t.tap(find.byType(PmSwitch));
    expect(changes, [2, true]);
  });

  test('perforations are centred on each edge and evenly spaced', () {
    final points = perforationsAlong(const Offset(0, 0), const Offset(104, 0), 10);
    expect(points, hasLength(10));
    expect(points.first.dx, closeTo(5.2, .001));
    expect(points.last.dx, closeTo(98.8, .001));
  });
}

class _Opener extends StatelessWidget {
  const _Opener(this.open);

  final void Function(BuildContext) open;

  @override
  Widget build(BuildContext context) =>
      Center(child: TextButton(onPressed: () => open(context), child: const Text('open')));
}
