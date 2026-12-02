/// Strips the time portion so 14:30 and 00:00 on the same day match.
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Normalises data keys to date-only.
Map<DateTime, int> normaliseData(Map<DateTime, int> data) => {
  for (final e in data.entries) dateOnly(e.key): e.value,
};

/// The calendar layout of a heatmap: which date sits in which cell.
class HeatmapGrid {
  const HeatmapGrid._(this.start, this.end, this.gridStart, this.weeks);

  /// [weekStart]: 0 = Monday, 6 = Sunday.
  factory HeatmapGrid({
    required DateTime startDate,
    required DateTime endDate,
    required int weekStart,
  }) {
    final start = dateOnly(startDate);
    final end = dateOnly(endDate);

    // Step back from startDate to the first day of that week.
    final offset = (start.weekday - 1 - weekStart) % 7;
    final gridStart = DateTime(start.year, start.month, start.day - offset);

    // UTC avoids daylight saving making a "day" 23 or 25 hours.
    final totalDays = DateTime.utc(end.year, end.month, end.day)
        .difference(
      DateTime.utc(gridStart.year, gridStart.month, gridStart.day),
    )
        .inDays +
        1;

    return HeatmapGrid._(start, end, gridStart, (totalDays / 7).ceil());
  }

  static const int rows = 7;

  /// First date in range.
  final DateTime start;

  /// Last date in range.
  final DateTime end;

  /// First day of the first column (on or before [start]).
  final DateTime gridStart;

  /// Number of columns.
  final int weeks;

  DateTime dateAt(int week, int row) => DateTime(
    gridStart.year,
    gridStart.month,
    gridStart.day + week * rows + row,
  );

  bool inRange(DateTime d) => !d.isBefore(start) && !d.isAfter(end);

  /// The month (1..12) whose 1st falls in [week], or null if none does.
  int? monthStartingIn(int week) {
    for (var r = 0; r < rows; r++) {
      final d = dateAt(week, r);
      if (inRange(d) && d.day == 1) return d.month;
    }
    return null;
  }
}