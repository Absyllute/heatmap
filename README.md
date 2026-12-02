# Heatmap

A GitHub-style contribution heatmap widget for Flutter. Give it a map of dates to numbers, and it draws a calendar grid with month labels, weekday labels, and colours you control.

![A full-year heatmap](docs/heatmap_full_year.png)

## Features

- Calendar grid with one column per week and one row per weekday
- Choose any date range, or default to the current year
- Start the week on any day (Monday to Sunday)
- Month labels above the grid and weekday labels beside it, both fully customisable (great for other languages)
- Map values to colours with a simple lookup table, with separate colours for unmapped values and for days with no data
- Adjustable cell size, spacing, and corner radius
- Scrolls horizontally when the range is wider than the available space
- Pure Flutter widgets only. No Material dependency and no native code
## Getting started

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

A minimal example showing the current year:
![A heatmap with the week starting on Sunday](docs/heatmap_sunday_start.png)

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
  defaultColor: Colors.orange,
  emptyColor: Colors.grey.shade200,
  monthLabelStyle: const TextStyle(fontSize: 11),
  dayLabelStyle: const TextStyle(fontSize: 11),
)
```

A custom range that starts the week on Sunday, with larger cells:

```dart
Heatmap(
  startDate: DateTime(2026, 6, 1),
  endDate: DateTime(2026, 11, 30),
  weekStart: 6, // 0 = Monday, 6 = Sunday
  cellSize: 18,
  cellSpacing: 4,
  cellRadius: 5,
  data: data,
  colorSets: colorSets,
  defaultColor: Colors.orange,
  emptyColor: Colors.grey.shade200,
  monthLabelStyle: labelStyle,
  dayLabelStyle: labelStyle,
)
```

A full runnable demo is in the [`example`](example) folder.

## Parameters

| Parameter         | Type                 | Default                         | Description                                                     |
|-------------------|----------------------|---------------------------------|-----------------------------------------------------------------|
| `data`            | `Map<DateTime, int>` | required                        | The values to display, keyed by date. Times of day are ignored. |
| `colorSets`       | `Map<int, Color>`    | required                        | Maps a value to a colour. Matching is exact.                    |
| `defaultColor`    | `Color`              | required                        | Used when a value has no entry in `colorSets`.                  |
| `emptyColor`      | `Color`              | required                        | Used for dates that have no entry in `data`.                    |
| `monthLabelStyle` | `TextStyle`          | required                        | Style of the month labels.                                      |
| `dayLabelStyle`   | `TextStyle`          | required                        | Style of the weekday labels.                                    |
| `startDate`       | `DateTime?`          | 1 Jan of the current year       | First date shown (inclusive).                                   |
| `endDate`         | `DateTime?`          | 31 Dec of the current year      | Last date shown (inclusive).                                    |
| `cellSize`        | `double`             | `14`                            | Width and height of each cell.                                  |
| `cellSpacing`     | `double`             | `3`                             | Gap between cells.                                              |
| `cellRadius`      | `double`             | `3`                             | Corner radius of each cell.                                     |
| `dayLabels`       | `List<String>`       | `MON, '', '', THU, '', '', SUN` | Seven labels, Monday first. Use `''` to hide one.               |
| `monthLabels`     | `List<String>`       | `JAN` to `DEC`                  | Twelve labels, January first. Use `''` to hide one.             |
| `weekStart`       | `int`                | `0`                             | First row of the grid. `0` = Monday, `6` = Sunday.              |

## Good to know

- **Colour matching is exact.** A value of `7` with colours defined only for `1` to `4` is drawn with `defaultColor`. If your data has a wide range of values, bucket it into levels before passing it in.
- **`dayLabels` is always Monday-first**, whatever `weekStart` is. The labels rotate automatically to follow the rows.
- **Layout width.** The widget expands to the width it is given and scrolls horizontally inside it. Place it in a normal screen or a `SizedBox` with a width, not inside another horizontal scroller.
- **Partial first month.** If `startDate` falls mid-month, that month gets no label, because no column contains its 1st.
- **Asserts.** In debug builds, `dayLabels` must have 7 entries, `monthLabels` must have 12, `weekStart` must be 0 to 6, and `endDate` must not be before `startDate`.
## Additional information

- **Issues and feature requests:** open an issue on the [repository](https://github.com/absyllute/heatmap).
- **Contributing:** pull requests are welcome. Please run `dart format .`, `flutter analyze`, and `flutter test` before submitting.
- **Licence:** see [LICENCE](LICENSE).
