import 'package:flutter/widgets.dart';

/// One square in the grid. A null [color] draws a blank placeholder for
/// days outside the heatmap's range.
class HeatmapCell extends StatelessWidget {
  const HeatmapCell({
    super.key,
    required this.color,
    required this.size,
    required this.spacing,
    required this.radius,
  });

  final Color? color;
  final double size;
  final double spacing;
  final double radius;

  @override
  Widget build(BuildContext context) {
    if (color == null) {
      return SizedBox(width: size + spacing, height: size + spacing);
    }

    return Padding(
      padding: EdgeInsets.only(right: spacing, bottom: spacing),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: SizedBox(width: size, height: size),
      ),
    );
  }
}