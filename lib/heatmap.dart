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
    this.dayLabels = const ['MON', '', '', 'THU', '', '', 'SUN'],
    this.monthLabels = const [
      'JAN', 'FEB', 'MAR',
      'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP',
      'OCT', 'NOV', 'DEC',
    ],

    this.weekStart = 0,
  });

  /// [startDate] amd [endDate] are inclusive
  /// [startDate] defines where the first cell in the Heatmap is.
  /// The default is 1 January of the current year
  final DateTime startDate;

  /// [endDate] defines where the last cell in the Heatmap is.
  /// The default is 31 December of the current year
  final DateTime endDate;

  /// `colorSets` is used to map data from `data` to a colour.
  /// Its recommended to use opacities rather than different hex codes
  final Map<int, Color> colorSets;

  /// [defaultColor] is used when there is no colour data defined in [colorSets]
  final Color defaultColor;

  /// [emptyColor] is used when there is no data in a given date...
  /// Basically for null data
  final Color emptyColor;

  /// `data` is the actual data the widget uses to generate the heatmap
  /// THe first element in the Map should be the same as [startDate] or
  /// 1 January of the current year.
  final Map<DateTime, int> data;

  /// Defines the width and height of the cells in the Heatmap
  final double cellSize;

  /// Defines how big the gaps are between cells are
  final double cellSpacing;

  /// Defines the border radius of each cell
  final double cellRadius;

  /// Defines the styling of the month labels
  final TextStyle monthLabelStyle;

  /// Defines the styling of the day labels
  final TextStyle dayLabelStyle;

  /// Defines the labels shown on the days of the week
  /// Set to and empty string to hide a label
  final List<String> dayLabels;

  /// Defines the labels shown on the months of the year in the Heatmap
  /// Set to an empty string to hide a label
  final List<String> monthLabels;

  /// 0 = Monday, 6 = Sunday
  final int weekStart;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
