import 'package:flutter/widgets.dart';

/// The weekday labels to the left of the grid, one per row.
class DayLabelColumn extends StatelessWidget {
  const DayLabelColumn({
    super.key,
    required this.labels,
    required this.topOffset,
    required this.cellSize,
    required this.cellSpacing,
    required this.style,
  });

  /// Already in row order (top to bottom).
  final List<String> labels;

  /// Space reserved for the month label row.
  final double topOffset;
  final double cellSize;
  final double cellSpacing;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(height: topOffset),
          for (final label in labels)
            Padding(
              padding: EdgeInsets.only(bottom: cellSpacing, right: 6),
              child: SizedBox(
                height: cellSize,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(label, style: style),
                ),
              ),
            ),
        ],
      ),
    );
  }
}