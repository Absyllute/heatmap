import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:heatmap/heatmap.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Heatmap example',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  bool _sundayStart = false;

  late final Map<DateTime, int> _data = _generateData(DateTime.now().year);

  /// Random activity for every day of [year]. Days that are skipped have no
  /// entry, so they render with `emptyColor`.
  static Map<DateTime, int> _generateData(int year) {
    final random = Random(42); // fixed seed = same heatmap every run
    final data = <DateTime, int>{};
    var date = DateTime(year, 1, 1);
    while (date.year == year) {
      if (random.nextDouble() < 0.55) {
        data[date] = 1 + random.nextInt(4); // levels 1..4
      }
      date = DateTime(date.year, date.month, date.day + 1);
    }
    return data;
  }

  @override
  Widget build(BuildContext context) {
    final green = Colors.green.shade700;

    // Opacities of one colour, as the docs recommend.
    final colorSets = <int, Color>{
      1: green.withValues(alpha: 0.25),
      2: green.withValues(alpha: 0.5),
      3: green.withValues(alpha: 0.75),
      4: green,
    };

    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Heatmap example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Default range (this year)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Heatmap(
            data: _data,
            colorSets: colorSets,
            nullColor: Colors.grey.shade200,
          ),
          const SizedBox(height: 32),
          Text(
            'Custom range, last 6 months',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Week starts on Sunday'),
            value: _sundayStart,
            onChanged: (v) => setState(() => _sundayStart = v),
          ),
          const SizedBox(height: 8),
          Heatmap(
            startDate: DateTime(now.year, now.month - 6, now.day),
            endDate: now,
            weekStart: _sundayStart ? 6 : 0,
            // 0 = Monday, 6 = Sunday
            cellSize: 18,
            cellSpacing: 4,
            cellRadius: 5,
            data: _data,
            colorSets: colorSets,
            nullColor: Colors.grey.shade200,

            dayLabels: _sundayStart
                ? ['', '', 'WED', '', '', 'SAT', 'SUN']
                : ['MON', '', '', 'THU', '', '', 'SUN'],
          ),

          const SizedBox(height: 12),

          Text('Custom legend', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          HeatmapLegend(colorSets: colorSets),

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
        ],
      ),
    );
  }
}
