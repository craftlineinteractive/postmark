import 'package:flutter/material.dart';

/// CSS `text-wrap: balance`: lines of similar length, without adding a line.
class BalancedText extends StatelessWidget {
  const BalancedText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: box.maxWidth);
        final height = painter.height;
        var low = 0.0, high = box.maxWidth;
        if (height > painter.preferredLineHeight * 1.5) {
          while (high - low > 1) {
            final middle = (low + high) / 2;
            painter.layout(maxWidth: middle);
            painter.height > height || painter.minIntrinsicWidth > middle ? low = middle : high = middle;
          }
        }
        painter.dispose();
        return Align(
          alignment: AlignmentDirectional.centerStart,
          heightFactor: 1,
          child: SizedBox(width: high, child: Text(text, style: style)),
        );
      });
}
