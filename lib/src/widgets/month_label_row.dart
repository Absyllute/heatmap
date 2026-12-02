import 'package:flutter/widgets.dart';

/// The row of month labels above the grid, one slot per week column.
class MonthLabelRow extends StatelessWidget {
  const MonthLabelRow({
    super.key,
    required this.labels,
    required this.columnWidth,
    required this.style,
  });

  /// One entry per week column. Empty string = no label.
  final List<String> labels;
  final double columnWidth;
  final TextStyle style;

  /// Height of the row, also used to offset the day label column.
  static double heightFor(TextStyle style) =>
      (style.fontSize ?? 12) * (style.height ?? 1.3) + 4;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightFor(style),
      child: Row(
        children: [
          for (final label in labels)
            SizedBox(
              width: columnWidth,
              child: OverflowBox(
                maxWidth: double.infinity, // let "SEP" spill past one column
                alignment: Alignment.centerLeft,
                child: Text(label, style: style, softWrap: false),
              ),
            ),
        ],
      ),
    );
  }
}