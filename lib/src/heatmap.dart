import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

import 'heatmap_logic.dart';
import 'widgets/day_label_column.dart';
import 'widgets/heatmap_cell.dart';
import 'widgets/month_label_row.dart';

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

    this.monthLabelStyle = const TextStyle(fontSize: 11, color: Color(0xFF757575)),
    this.dayLabelStyle = const TextStyle(fontSize: 11, color: Color(0xFF757575)),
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

  /// Maps a day's value to a colour using ranges. Each key is the minimum
  /// value for that colour, so `{1: a, 30: b, 60: c}` means 1-29 → a,
  /// 30-59 → b, and 60+ → c. Values below the lowest key use [defaultColor].
  /// Its recommended to use opacities rather than different hex codes
  final Map<int, Color> colorSets;

  /// [defaultColor] is used when a day has data but its value is below every
  /// threshold in [colorSets] (for example 0).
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
    assert(dayLabels.length == 7, 'dayLabels must have 7 entries');
    assert(monthLabels.length == 12, 'monthLabels must have 12 entries');
    assert(weekStart >= 0 && weekStart <= 6, 'weekStart must be 0..6');

    // Defaults come from the docs: 1 Jan and 31 Dec of the current year.
    final now = DateTime.now();
    final grid = HeatmapGrid(
      startDate: startDate ?? DateTime(now.year, 1, 1),
      endDate: endDate ?? DateTime(now.year, 12, 31),
      weekStart: weekStart,
    );
    assert(!grid.end.isBefore(grid.start), 'endDate must not be before startDate');

    final values = normaliseData(data);

    // Highest threshold first, so the first match is the correct range.
    final thresholds = colorSets.keys.toList()..sort((a, b) => b.compareTo(a));

    final monthTexts = [
      for (var w = 0; w < grid.weeks; w++)
        switch (grid.monthStartingIn(w)) {
          final m? => monthLabels[m - 1],
          null => '',
        },
    ];

    // dayLabels is Monday-indexed; rows are rotated by weekStart.
    final rowLabels = [
      for (var r = 0; r < HeatmapGrid.rows; r++)
        dayLabels[(weekStart + r) % 7],
    ];

    return Row(
      mainAxisSize: .min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DayLabelColumn(
          labels: rowLabels,
          topOffset: MonthLabelRow.heightFor(monthLabelStyle),
          cellSize: cellSize,
          cellSpacing: cellSpacing,
          style: dayLabelStyle,
        ),
        Column(
          mainAxisSize: .min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MonthLabelRow(
              labels: monthTexts,
              columnWidth: cellSize + cellSpacing,
              style: monthLabelStyle,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var w = 0; w < grid.weeks; w++)
                  Column(
                    children: [
                      for (var r = 0; r < HeatmapGrid.rows; r++)
                        HeatmapCell(
                          color: _colorFor(
                            grid.dateAt(w, r),
                            grid,
                            values,
                            thresholds,
                          ),
                          size: cellSize,
                          spacing: cellSpacing,
                          radius: cellRadius,
                        ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// Null for dates outside the range, which draws a blank placeholder.
  /// [thresholds] must be sorted descending.
  Color? _colorFor(
      DateTime date,
      HeatmapGrid grid,
      Map<DateTime, int> values,
      List<int> thresholds,
      ) {
    if (!grid.inRange(date)) return null;

    final value = values[date];
    if (value == null) return emptyColor;

    for (final threshold in thresholds) {
      if (value >= threshold) return colorSets[threshold]!;
    }
    return defaultColor; // has data, but below the lowest threshold
  }
}