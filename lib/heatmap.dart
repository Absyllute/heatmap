import 'package:material_ui/material_ui.dart';

class Heatmap extends StatelessWidget {
  const Heatmap({
    super.key,
    required this.startDate,
    required this.endDate,

    required this.colorSets,
    required this.data,

    this.cellSize = 14,
    this.cellSpacing = 3,
    this.cellRadius = 3,
  });

  /// [startDate] amd [endDate] are inclusive
  final DateTime startDate;
  final DateTime endDate;

  final Map<int, Color> colorSets;
  final Map<DateTime, int> data;

  final double cellSize;
  final double cellSpacing;
  final double cellRadius;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
