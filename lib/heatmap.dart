import 'package:flutter/widgets.dart';

class Heatmap extends StatelessWidget {
  const Heatmap({
    super.key,
    this.startDate,
    this.endDate,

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
  final DateTime? startDate;

  /// [endDate] defines where the last cell in the Heatmap is.
  /// The default is 31 December of the current year
  final DateTime? endDate;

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

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context) {
    assert(dayLabels.length == 7, 'dayLabels must have 7 entries');
    assert(monthLabels.length == 12, 'monthLabels must have 12 entries');
    assert(weekStart >= 0 && weekStart <= 6, 'weekStart must be 0..6');

    // Defaults come from the docs: 1 Jan and 31 Dec of the current year.
    final now = DateTime.now();
    final start = _dateOnly(startDate ?? DateTime(now.year, 1, 1));
    final end = _dateOnly(endDate ?? DateTime(now.year, 12, 31));
    assert(!end.isBefore(start), 'endDate must not be before startDate');

    // Normalise keys so 14:30 and 00:00 on the same day match.
    final values = <DateTime, int>{
      for (final e in data.entries) _dateOnly(e.key): e.value,
    };

    // 0 = Monday, so step back from startDate to the first day of that week.
    final offset = (start.weekday - 1 - weekStart) % 7;
    final gridStart = DateTime(start.year, start.month, start.day - offset);

    // UTC avoids daylight saving making a "day" 23 or 25 hours.
    final totalDays = DateTime.utc(end.year, end.month, end.day)
        .difference(
      DateTime.utc(gridStart.year, gridStart.month, gridStart.day),
    )
        .inDays +
        1;
    final weeks = (totalDays / 7).ceil();

    DateTime dateAt(int week, int row) => DateTime(
      gridStart.year,
      gridStart.month,
      gridStart.day + week * 7 + row,
    );

    bool inRange(DateTime d) => !d.isBefore(start) && !d.isAfter(end);

    final step = cellSize + cellSpacing;
    final monthRowHeight =
        (monthLabelStyle.fontSize ?? 12) * (monthLabelStyle.height ?? 1.3) + 4;

    Widget monthRow() {
      return SizedBox(
        height: monthRowHeight,
        child: Row(
          children: [
            for (var w = 0; w < weeks; w++)
              SizedBox(
                width: step,
                child: OverflowBox(
                  maxWidth: double.infinity, // let "SEP" spill past one column
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _monthLabelFor(w, dateAt, inRange),
                    style: monthLabelStyle,
                    softWrap: false,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    Widget grid() {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var w = 0; w < weeks; w++)
            Column(
              children: [
                for (var r = 0; r < 7; r++) _cell(dateAt(w, r), inRange, values),
              ],
            ),
        ],
      );
    }

    Widget dayColumn() {
      return IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: monthRowHeight),
            for (var r = 0; r < 7; r++)
              Padding(
                padding: EdgeInsets.only(bottom: cellSpacing, right: 6),
                child: SizedBox(
                  height: cellSize,
                  child: Align(
                    alignment: Alignment.centerRight,
                    // dayLabels is Monday-indexed; rows are rotated by weekStart
                    child: Text(
                      dayLabels[(weekStart + r) % 7],
                      style: dayLabelStyle,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        dayColumn(),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [monthRow(), grid()],
            ),
          ),
        ),
      ],
    );
  }

  String _monthLabelFor(
      int week,
      DateTime Function(int, int) dateAt,
      bool Function(DateTime) inRange,
      ) {
    for (var r = 0; r < 7; r++) {
      final d = dateAt(week, r);
      if (inRange(d) && d.day == 1) return monthLabels[d.month - 1];
    }
    return '';
  }

  Widget _cell(
      DateTime date,
      bool Function(DateTime) inRange,
      Map<DateTime, int> values,
      ) {
    // Blank placeholder for days outside [startDate, endDate]
    if (!inRange(date)) {
      return SizedBox(width: cellSize + cellSpacing, height: cellSize + cellSpacing);
    }

    final value = values[date];
    final color = value == null ? emptyColor : (colorSets[value] ?? defaultColor);

    return Padding(
      padding: EdgeInsets.only(right: cellSpacing, bottom: cellSpacing),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(cellRadius),
        ),
        child: SizedBox(width: cellSize, height: cellSize),
      ),
    );
  }
}