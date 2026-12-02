import 'package:material_ui/material_ui.dart';

class Heatmap extends StatelessWidget {
  const Heatmap({
    super.key,
    required this.startDate,
    required this.endDate,

    required this.colorSets,

    required this.defaultColor,
    required this.emptyColor,

    required this.data,

    this.cellSize = 14,
    this.cellSpacing = 3,
    this.cellRadius = 3,

    required this.monthLabelStyle,
    required this.dayLabelStyle,
    this.visibleDayLabels = const ['MON', '', '', 'THU', '', '', 'SUN'],
    this.visibleMonthLabels = const [
      'JAN', 'FEB', 'MAR',
      'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP',
      'OCT', 'NOV', 'DEC',
    ],

    this.weekStart = 0,
  });

  /// [startDate] amd [endDate] are inclusive
  final DateTime startDate;
  final DateTime endDate;

  final Map<int, Color> colorSets;

  /// [defaultColor] is used when there is no colour data defined in [colorSets]
  final Color defaultColor;

  /// [emptyColor] is used when there is no data in a given date...
  /// Basically for null data
  final Color emptyColor;

  final Map<DateTime, int> data;

  final double cellSize;
  final double cellSpacing;
  final double cellRadius;

  final TextStyle monthLabelStyle;
  final TextStyle dayLabelStyle;
  final List<String> visibleDayLabels;
  final List<String> visibleMonthLabels;

  /// 0 = Monday, 6 = Sunday
  final int weekStart;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
