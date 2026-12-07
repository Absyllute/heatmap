# Heatmap

A GitHub-style heatmap widget for Flutter ( With extras **;)** ). Give it a map of dates to numbers, and it
draws a calendar grid with month labels, weekday labels, and colours that you control.

![A full-year heatmap](docs/heatmap_full_year.png)

## Features
---
- Calendar grid with one column per week and one row per weekday
- Customisable date range. (Defaults to the current year)
- Start the week on any day (Monday to Sunday)
- Month labels above the grid and weekday labels beside it by default, both fully customisable
- Map values to colours with range thresholds (each key is the minimum value for its colour), plus a
  bright fallback colour that flags missing data
- Adjustable cell size, spacing, and corner radius
- A separate `HeatmapLegend` widget for showing examples of the colours
- Pure Flutter widgets only. No Material dependency and no native code :)

## Getting started
---
Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  heatmap: ^0.0.1 # TODO: use the real version once published
```

Then import it:

```dart
import 'package:heatmap/heatmap.dart';
```

## Usage
---

### A minimal example showing the current year:

```dart
Heatmap(
  data: {
    DateTime(2026, 1, 1): 1,
    DateTime(2026, 1, 2): 3,
    DateTime(2026, 1, 5): 4,
  },
  colorSets: {
    1: Colors.green.withValues(alpha: 0.25),
    2: Colors.green.withValues(alpha: 0.5),
    3: Colors.green.withValues(alpha: 0.75),
    4: Colors.green,
  },
)
```

![A full-year heatmap](docs/heatmap_full_year.png)

### A custom range that starts the week on Sunday, with larger cells:

```dart
Heatmap(
  startDate: DateTime(now.year, now.month - 6, now.day),
  endDate: DateTime.now(),
  
  // 0 = Monday, 6 = Sunday
  weekStart: _sundayStart ? 6 : 0,

  cellSize: 18,
  cellSpacing: 4,
  cellRadius: 5,
  data: _data,
  colorSets: <int, Color>{
    1: Colors.green.shade700.withValues(alpha: 0.25),
    2: Colors.green.shade700.withValues(alpha: 0.5),
    3: Colors.green.shade700.withValues(alpha: 0.75),
    4: Colors.green.shade700,
  },
  nullColor: Colors.grey.shade200,

  dayLabels: _sundayStart
    ? ['', '', 'WED', '', '', 'SAT', 'SUN']
    : ['MON', '', '', 'THU', '', '', 'SUN'],
),
```
![A heatmap with the week starting on Sunday](docs/heatmap_sunday_start.png)



A full runnable demo is in the [`example`](example) folder.

## Parameters
---
| Parameter         | Type                 | Default                         | Description                                                              |
|-------------------|----------------------|---------------------------------|--------------------------------------------------------------------------|
| `data`            | `Map<DateTime, int>` | required                        | The values to display, keyed by date. Times of day are ignored.          |
| `colorSets`       | `Map<int, Color>`    | required                        | Maps a value to a colour. Each key is the minimum value for that colour. |
| `nullColor`       | `Color`              | `Colors.pinkAccent`             | Used for dates with no entry in `data`, or values below every key.       |
| `monthLabelStyle` | `TextStyle`          | 11px grey                       | Style of the month labels.                                               |
| `dayLabelStyle`   | `TextStyle`          | 11px grey                       | Style of the weekday labels.                                             |
| `startDate`       | `DateTime?`          | 1 Jan of the current year       | First date shown (inclusive).                                            |
| `endDate`         | `DateTime?`          | 31 Dec of the current year      | Last date shown (inclusive).                                             |
| `cellSize`        | `double`             | `14`                            | Width and height of each cell.                                           |
| `cellSpacing`     | `double`             | `3`                             | Gap between cells.                                                       |
| `cellRadius`      | `double`             | `3`                             | Corner radius of each cell.                                              |
| `dayLabels`       | `List<String>`       | `MON, '', '', THU, '', '', SUN` | Seven labels, Monday first. Use `''` to hide one.                        |
| `monthLabels`     | `List<String>`       | `JAN` to `DEC`                  | Twelve labels, January first. Use `''` to hide one.                      |
| `weekStart`       | `int`                | `0`                             | First row of the grid. `0` = Monday, `6` = Sunday.                       |

## Extra widgets
---
`Heatmap` comes with an extra widget for showing the colours:

```dart
HeatmapLegend(
  cellRadius: 3,
  colorSets: <int, Color>{
    1: Colors.green.shade700.withValues(alpha: 0.25),
    2: Colors.green.shade700.withValues(alpha: 0.5),
    3: Colors.green.shade700.withValues(alpha: 0.75),
    4: Colors.green.shade700,
  },
  cellSize: 14,
  cellSpacing: 3,
  labelStyle: TextStyle(fontSize: 11, color: Color(0xFF757575)),
),
```

![An example of the heatmap legend](docs/heatmap_legend.png)

## Good to know
---

- **Colours are range-based.** Each `colorSets` key is the minimum value for its colour, so
  `{0: a, 1: b, 30: c}` draws 0 as `a`, 1-29 as `b`, and 30+ as `c`. Always include a `0` key. Dates
  missing from `data`, and values below the lowest key, use `nullColor`, which is bright pink on
  purpose so mistakes are obvious.
- **`dayLabels` is always Monday-first**, whatever `weekStart` is. The labels rotate automatically
  to follow the rows.
- **Partial first month.** If `startDate` falls mid-month, that month gets no label, because no
  column contains its 1st.
- **Asserts.** In debug builds, `dayLabels` must have 7 entries, `monthLabels` must have 12,
  `weekStart` must be 0 to 6, and `endDate` must not be before `startDate`.

## Additional information
---

- **Issues and feature requests:** open an issue on
  the [repo](https://github.com/absyllute/heatmap).
- **Contributing:** pull requests are welcome. Please run `dart format .`, `flutter analyze`, and
  `flutter test` before submitting.
- **Licence:** see [LICENCE](LICENSE).
