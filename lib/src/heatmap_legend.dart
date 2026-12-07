import 'package:heatmap/heatmap.dart';
import 'package:material_ui/material_ui.dart';

class HeatmapLegend extends StatelessWidget {
  const HeatmapLegend({
    super.key,
    this.cellSize = 14,
    this.cellSpacing = 3,
    this.cellRadius = 3,
    this.labelStyle = const TextStyle(fontSize: 11, color: Color(0xFF757575)),
    required this.colorSets,
  });

  /// Remember to copy the same [colorSets] from your [Heatmap] widget.
  /// If you have a large number of entries in [colorSets], you may want to
  /// consider adding less entries to the legend.
  final Map<int, Color> colorSets;

  /// The size of the cells in the legend.
  final double cellSize;

  /// The radius of the cells in the legend.
  final double cellRadius;

  /// The spacing between the cells in the legend.
  final double cellSpacing;

  /// The style of the labels in the legend.
  final TextStyle labelStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Less', style: labelStyle),

        for (final entry in colorSets.entries) ...[
          SizedBox(width: cellSpacing),
          Container(
            width: cellSize,
            height: cellSize,
            decoration: BoxDecoration(
              color: entry.value,
              borderRadius: BorderRadius.circular(cellRadius),
            ),
          ),
        ],

        SizedBox(width: cellSpacing),

        Text('More', style: labelStyle)
      ]
    );
  }
}
